import 'dart:convert';

import 'package:uuid/uuid.dart';

import '../data/game_store.dart';
import '../domain/game_types.dart';
import '../domain/quest_generation.dart';
import 'quest_gateway_port.dart';

/// Whether the displayed encounter came from an accepted payload or the
/// player-safe local fallback.
enum QuestAvailability { available, unavailable }

enum QuestSelectionOutcome {
  selected,
  alreadySelected,
  invalidChoice,
  questUnavailable,
}

/// A display-ready choice that preserves every accepted payload field.
class QuestChoicePresentation {
  const QuestChoicePresentation({
    required this.id,
    required this.label,
    required this.objective,
    required this.reward,
  });

  final String id;
  final String label;
  final String objective;
  final int reward;
}

/// Immutable quest state for presentation. Widgets render this state without
/// reading raw gateway responses or local persistence records.
class QuestPresentation {
  QuestPresentation._({
    required this.availability,
    required this.title,
    required this.narrative,
    required Iterable<QuestChoicePresentation> choices,
    required this.rewardMultiplier,
    required this.contentVersion,
    required this.selectedChoiceId,
  }) : choices = List.unmodifiable(choices);

  factory QuestPresentation.fromCache(QuestCacheEntry entry) {
    final payload = entry.payload;
    if (payload == null) {
      return QuestPresentation.fallback();
    }
    return QuestPresentation._(
      availability: QuestAvailability.available,
      title: payload.title,
      narrative: payload.narrative,
      choices: payload.choices.map(
        (choice) => QuestChoicePresentation(
          id: choice.id,
          label: choice.label,
          objective: choice.objective,
          reward: payload.rewards[choice.id]!,
        ),
      ),
      rewardMultiplier: payload.rewardMultiplier,
      contentVersion: payload.contentVersion,
      selectedChoiceId: entry.selectedChoiceId,
    );
  }

  factory QuestPresentation.fallback() => QuestPresentation._(
        availability: QuestAvailability.unavailable,
        title: 'The shrine is quiet',
        narrative:
            'A new encounter is unavailable. Your journey and Scarabs remain safely stored on this device.',
        choices: const [],
        rewardMultiplier: null,
        contentVersion: null,
        selectedChoiceId: null,
      );

  final QuestAvailability availability;
  final String title;
  final String narrative;
  final List<QuestChoicePresentation> choices;
  final double? rewardMultiplier;
  final String? contentVersion;
  final String? selectedChoiceId;

  bool get isFallback => availability == QuestAvailability.unavailable;
}

class QuestSelectionResult {
  const QuestSelectionResult({
    required this.outcome,
    required this.presentation,
    this.rewardAmount,
  });

  final QuestSelectionOutcome outcome;
  final QuestPresentation presentation;
  final int? rewardAmount;

  bool get didSelect => outcome == QuestSelectionOutcome.selected;
}

/// Coordinates remote quest retrieval, local cache recovery, and the atomic
/// choice-selection/reward transition.
class QuestController {
  QuestController({
    required QuestGatewayPort gateway,
    required GameStore store,
    QuestPayloadValidator validator = const QuestPayloadValidator(),
    QuestRequestEncoder requestEncoder = const QuestRequestEncoder(),
    QuestRejectionLogger? rejectionLogger,
    DateTime Function()? now,
    String Function()? idGenerator,
    String Function()? transactionIdGenerator,
    this.requestDeadline = defaultRequestDeadline,
  })  : _gateway = gateway,
        _store = store,
        _validator = validator,
        _requestEncoder = requestEncoder,
        _rejectionLogger = rejectionLogger,
        _now = now ?? DateTime.now,
        _idGenerator = idGenerator ?? const Uuid().v4,
        _transactionIdGenerator = transactionIdGenerator ?? const Uuid().v4;

  static const defaultRequestDeadline = Duration(seconds: 15);
  static const _currentQuestCacheId = 'current-quest';

  final QuestGatewayPort _gateway;
  final GameStore _store;
  final QuestPayloadValidator _validator;
  final QuestRequestEncoder _requestEncoder;
  final QuestRejectionLogger? _rejectionLogger;
  final DateTime Function() _now;
  final String Function() _idGenerator;
  final String Function() _transactionIdGenerator;
  final Duration requestDeadline;

  /// Requests a new encounter when possible. Offline, timeout, and gateway
  /// errors persist one safe fallback plus one deduplicated retry request.
  Future<QuestPresentation> requestQuest(
    QuestContext context, {
    required bool networkAvailable,
  }) async {
    final requestBody = _requestEncoder.encode(context);
    if (!networkAvailable) {
      return _handleOfflineRequest(context, requestBody);
    }

    try {
      final candidate = await _gateway
          .generateQuest(context, timeout: requestDeadline)
          .timeout(requestDeadline);
      final validation = _validator.validateCandidate(candidate);
      final payload = validation.payload;
      if (payload == null) {
        _rejectionLogger?.log(_idGenerator(), validation);
        return _saveFallback(syncState: QuestCacheSyncState.synchronized);
      }
      final entry = QuestCacheEntry.accepted(
        id: _currentQuestCacheId,
        payload: payload,
      );
      await _store
          .writeTxn((transaction) => transaction.saveQuestCacheEntry(entry));
      return QuestPresentation.fromCache(entry);
    } on Object {
      return _handleRemoteFailure(context, requestBody);
    }
  }

  /// Restores the persisted choice state without applying its reward again.
  Future<QuestPresentation> restoreQuest() async {
    final entry = await _store.readQuestCacheEntry();
    return entry == null
        ? QuestPresentation.fallback()
        : QuestPresentation.fromCache(entry);
  }

  /// Persists a valid selected choice before creating its idempotent Scarab
  /// reward in the same local transaction. Unknown choices perform no write.
  Future<QuestSelectionResult> selectChoice(String choiceId) async {
    final cache = await _store.readQuestCacheEntry();
    final payload = cache?.payload;
    if (cache == null || payload == null) {
      return QuestSelectionResult(
        outcome: QuestSelectionOutcome.questUnavailable,
        presentation: cache == null
            ? QuestPresentation.fallback()
            : QuestPresentation.fromCache(cache),
      );
    }
    if (!payload.choices.any((choice) => choice.id == choiceId)) {
      return QuestSelectionResult(
        outcome: QuestSelectionOutcome.invalidChoice,
        presentation: QuestPresentation.fromCache(cache),
      );
    }

    final writeResult = await _store.writeTxn((transaction) async {
      final latest = await transaction.readQuestCacheEntry();
      final latestPayload = latest?.payload;
      if (latest == null || latestPayload == null) {
        return _QuestChoiceWriteResult.unavailable();
      }
      final selectedChoice = latestPayload.choices
          .where((choice) => choice.id == choiceId)
          .firstOrNull;
      if (selectedChoice == null) {
        return _QuestChoiceWriteResult.invalid(latest);
      }
      if (latest.selectedChoiceId != null) {
        return _QuestChoiceWriteResult.alreadySelected(latest);
      }

      final rewardApplicationId =
          'quest:${latest.id}:choice:${selectedChoice.id}';
      final selected = latest.select(
        choiceId: selectedChoice.id,
        rewardApplicationId: rewardApplicationId,
      );
      // This write intentionally precedes the reward append in transaction
      // order. A failed transaction commits neither record.
      await transaction.saveQuestCacheEntry(selected);

      final existing = await transaction.findScarabTransactionByIdempotencyKey(
        rewardApplicationId,
      );
      if (existing != null) {
        return _QuestChoiceWriteResult.alreadySelected(selected);
      }

      final reward = latestPayload.rewards[selectedChoice.id]!;
      final transactionRecord = ScarabTransaction(
        id: _transactionIdGenerator(),
        amount: reward,
        reason: 'Quest reward: ${latestPayload.title}',
        completedAt: _now().toUtc(),
        idempotencyKey: rewardApplicationId,
      );
      if (!await transaction.appendScarabTransactionIfNew(transactionRecord)) {
        throw StateError(
            'Quest reward idempotency changed during its transaction.');
      }
      return _QuestChoiceWriteResult.selected(selected, reward);
    });

    return QuestSelectionResult(
      outcome: writeResult.outcome,
      presentation: QuestPresentation.fromCache(writeResult.entry),
      rewardAmount: writeResult.rewardAmount,
    );
  }

  Future<QuestPresentation> _handleOfflineRequest(
    QuestContext context,
    Map<String, Object> requestBody,
  ) async {
    final entry = await _store.writeTxn((transaction) async {
      final cached = await transaction.readQuestCacheEntry();
      final resolved =
          cached ?? QuestCacheEntry.fallback(id: _currentQuestCacheId);
      if (cached == null) {
        await transaction.saveQuestCacheEntry(resolved);
      }
      await transaction.enqueuePendingSyncOnce(
        PendingSync(
          id: _idGenerator(),
          kind: PendingSyncKind.quest,
          deduplicationKey: jsonEncode(requestBody),
          requestBody: requestBody,
          createdAt: _now().toUtc(),
        ),
      );
      return resolved;
    });
    return QuestPresentation.fromCache(entry);
  }

  Future<QuestPresentation> _handleRemoteFailure(
    QuestContext context,
    Map<String, Object> requestBody,
  ) async {
    final fallback = QuestCacheEntry.fallback(id: _currentQuestCacheId);
    await _store.writeTxn((transaction) async {
      await transaction.saveQuestCacheEntry(fallback);
      await transaction.enqueuePendingSyncOnce(
        PendingSync(
          id: _idGenerator(),
          kind: PendingSyncKind.quest,
          deduplicationKey: jsonEncode(requestBody),
          requestBody: requestBody,
          createdAt: _now().toUtc(),
        ),
      );
    });
    return QuestPresentation.fromCache(fallback);
  }

  Future<QuestPresentation> _saveFallback({
    required QuestCacheSyncState syncState,
  }) async {
    final fallback = QuestCacheEntry.fallback(
      id: _currentQuestCacheId,
      syncState: syncState,
    );
    await _store
        .writeTxn((transaction) => transaction.saveQuestCacheEntry(fallback));
    return QuestPresentation.fromCache(fallback);
  }
}

class _QuestChoiceWriteResult {
  const _QuestChoiceWriteResult._(this.outcome, this.entry, this.rewardAmount);

  factory _QuestChoiceWriteResult.selected(
          QuestCacheEntry entry, int rewardAmount) =>
      _QuestChoiceWriteResult._(
          QuestSelectionOutcome.selected, entry, rewardAmount);

  factory _QuestChoiceWriteResult.alreadySelected(QuestCacheEntry entry) =>
      _QuestChoiceWriteResult._(
          QuestSelectionOutcome.alreadySelected, entry, null);

  factory _QuestChoiceWriteResult.invalid(QuestCacheEntry entry) =>
      _QuestChoiceWriteResult._(
          QuestSelectionOutcome.invalidChoice, entry, null);

  factory _QuestChoiceWriteResult.unavailable() => _QuestChoiceWriteResult._(
        QuestSelectionOutcome.questUnavailable,
        QuestCacheEntry.fallback(id: QuestController._currentQuestCacheId),
        null,
      );

  final QuestSelectionOutcome outcome;
  final QuestCacheEntry entry;
  final int? rewardAmount;
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
