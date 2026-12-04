import '../data/game_store.dart';
import '../domain/game_types.dart';
import '../domain/mystery_case.dart';
import '../domain/quest_generation.dart';

/// The remote boundary used only to finish a persisted request. Implementations
/// receive the exact request retained while offline and must not mutate local
/// game state.
abstract interface class PendingSyncRemotePort {
  Future<PendingSyncRemoteResult> complete(
    PendingSync pendingSync, {
    required Duration timeout,
  });
}

sealed class PendingSyncRemoteResult {
  const PendingSyncRemoteResult();
}

class PendingQuestSyncSuccess extends PendingSyncRemoteResult {
  const PendingQuestSyncSuccess(this.cacheEntry);

  final QuestCacheEntry cacheEntry;
}

class PendingCaseSyncSuccess extends PendingSyncRemoteResult {
  const PendingCaseSyncSuccess(this.offeredCaseEntry);

  final CaseGenerationCacheEntry offeredCaseEntry;
}

class PendingSyncRemoteFailure extends PendingSyncRemoteResult {
  const PendingSyncRemoteFailure();
}

enum RemoteFeature { quest, mysteryCase }

/// A presentation-safe service outcome. It deliberately has no exception,
/// endpoint, credential, or provider-response field.
class RemoteFailurePresentation {
  const RemoteFailurePresentation._({
    required this.feature,
    required this.title,
    required this.message,
  });

  factory RemoteFailurePresentation.forFeature(RemoteFeature feature) {
    switch (feature) {
      case RemoteFeature.quest:
        return const RemoteFailurePresentation._(
          feature: RemoteFeature.quest,
          title: 'New quest is unavailable',
          message:
              'The shrine is quiet for now. Your journey progress and Scarabs remain stored on this device.',
        );
      case RemoteFeature.mysteryCase:
        return const RemoteFailurePresentation._(
          feature: RemoteFeature.mysteryCase,
          title: 'New case is unavailable',
          message:
              'Anubis has no new case file yet. Your active investigation and Scarabs remain stored on this device.',
        );
    }
  }

  final RemoteFeature feature;
  final String title;
  final String message;
}

class PendingSyncAttempt {
  const PendingSyncAttempt._({
    required this.pendingSync,
    required this.completed,
    this.failure,
  });

  factory PendingSyncAttempt.completed(PendingSync pendingSync) =>
      PendingSyncAttempt._(pendingSync: pendingSync, completed: true);

  factory PendingSyncAttempt.failed(PendingSync pendingSync) =>
      PendingSyncAttempt._(
        pendingSync: pendingSync,
        completed: false,
        failure: RemoteFailurePresentation.forFeature(
          switch (pendingSync.kind) {
            PendingSyncKind.quest => RemoteFeature.quest,
            PendingSyncKind.mysteryCase => RemoteFeature.mysteryCase,
          },
        ),
      );

  final PendingSync pendingSync;
  final bool completed;
  final RemoteFailurePresentation? failure;
}

class SyncPassResult {
  SyncPassResult(Iterable<PendingSyncAttempt> attempts)
      : attempts = List.unmodifiable(attempts);

  final List<PendingSyncAttempt> attempts;

  int get completedCount =>
      attempts.where((attempt) => attempt.completed).length;
  int get retainedCount =>
      attempts.where((attempt) => !attempt.completed).length;
}

/// Retries retained remote work once for each connectivity-restored pass.
///
/// A cache promotion and corresponding pending-work removal are deliberately
/// made in one [GameStore.writeTxn]. Failed calls only release their claim, so
/// the identical stable request is retained for a future restoration pass.
class SyncCoordinator {
  SyncCoordinator({
    required GameStore store,
    required PendingSyncRemotePort remotePort,
    this.requestDeadline = const Duration(seconds: 15),
  })  : _store = store,
        _remotePort = remotePort;

  final GameStore _store;
  final PendingSyncRemotePort _remotePort;
  final Duration requestDeadline;
  Future<SyncPassResult>? _activeRestorationPass;

  Future<SyncPassResult> retryOnConnectivityRestored({
    required bool networkAvailable,
  }) {
    if (!networkAvailable) return Future.value(SyncPassResult(const []));
    final activePass = _activeRestorationPass;
    if (activePass != null) return activePass;

    final pass = _runRestorationPass();
    _activeRestorationPass = pass;
    pass.then<void>(
      (_) {
        if (identical(_activeRestorationPass, pass)) {
          _activeRestorationPass = null;
        }
      },
      onError: (Object _, StackTrace __) {
        if (identical(_activeRestorationPass, pass)) {
          _activeRestorationPass = null;
        }
      },
    );
    return pass;
  }

  Future<SyncPassResult> _runRestorationPass() async {
    final pending = await _store.writeTxn(
      (transaction) => transaction.claimPendingSyncForRetryPass(),
    );
    final attempts = <PendingSyncAttempt>[];
    for (final request in pending) {
      attempts.add(await _retryOne(request));
    }
    return SyncPassResult(attempts);
  }

  Future<PendingSyncAttempt> _retryOne(PendingSync pendingSync) async {
    try {
      final remoteResult = await _remotePort
          .complete(pendingSync, timeout: requestDeadline)
          .timeout(requestDeadline);
      final completed = await _promoteIfMatching(pendingSync, remoteResult);
      if (completed) return PendingSyncAttempt.completed(pendingSync);
    } on Object {
      // Local state stays untouched except for returning this request to the
      // retained pending state below.
    }

    await _store.writeTxn(
      (transaction) => transaction.releasePendingSyncClaim(pendingSync),
    );
    return PendingSyncAttempt.failed(pendingSync);
  }

  Future<bool> _promoteIfMatching(
    PendingSync pendingSync,
    PendingSyncRemoteResult remoteResult,
  ) {
    return _store.writeTxn((transaction) async {
      switch (remoteResult) {
        case PendingQuestSyncSuccess(:final cacheEntry)
            when pendingSync.kind == PendingSyncKind.quest:
          await transaction.saveQuestCacheEntry(_asSynchronized(cacheEntry));
          await transaction.completePendingSync(pendingSync);
          return true;
        case PendingCaseSyncSuccess(:final offeredCaseEntry)
            when pendingSync.kind == PendingSyncKind.mysteryCase:
          return transaction.promotePendingCaseOffer(
            pendingSync: pendingSync,
            offeredCaseEntry: offeredCaseEntry,
          );
        case PendingSyncRemoteFailure():
        case PendingQuestSyncSuccess():
        case PendingCaseSyncSuccess():
          return false;
      }
    });
  }

  QuestCacheEntry _asSynchronized(QuestCacheEntry entry) {
    final payload = entry.payload;
    if (payload == null) {
      return QuestCacheEntry.fallback(
        id: entry.id,
        syncState: QuestCacheSyncState.synchronized,
      );
    }
    return QuestCacheEntry.accepted(
      id: entry.id,
      payload: payload,
      selectedChoiceId: entry.selectedChoiceId,
      rewardApplicationId: entry.rewardApplicationId,
      syncState: QuestCacheSyncState.synchronized,
    );
  }
}
