import '../application/case_gateway_port.dart';
import '../application/quest_gateway_port.dart';
import '../application/sync_coordinator.dart';
import '../domain/game_types.dart';
import '../domain/mystery_case.dart';
import '../domain/quest_generation.dart';

/// Completes persisted quest and case work using the exact safe request body
/// that was stored while offline. This adapter never rebuilds a request from
/// current tracking data.
class ProductionPendingSyncRemotePort implements PendingSyncRemotePort {
  ProductionPendingSyncRemotePort({
    required QuestGatewayPort questGateway,
    required CaseGatewayPort caseGateway,
    QuestPayloadValidator validator = const QuestPayloadValidator(),
  })  : _questGateway = questGateway,
        _caseGateway = caseGateway,
        _validator = validator;

  final QuestGatewayPort _questGateway;
  final CaseGatewayPort _caseGateway;
  final QuestPayloadValidator _validator;

  @override
  Future<PendingSyncRemoteResult> complete(
    PendingSync pendingSync, {
    required Duration timeout,
  }) async {
    switch (pendingSync.kind) {
      case PendingSyncKind.quest:
        return _completeQuest(pendingSync, timeout);
      case PendingSyncKind.mysteryCase:
        return _completeCase(pendingSync, timeout);
    }
  }

  Future<PendingSyncRemoteResult> _completeQuest(
    PendingSync pendingSync,
    Duration timeout,
  ) async {
    final context = _questContext(pendingSync.requestBody);
    if (context == null) return const PendingSyncRemoteFailure();
    try {
      final candidate = await _questGateway
          .generateQuest(context, timeout: timeout)
          .timeout(timeout);
      final payload = _validator.validateCandidate(candidate).payload;
      if (payload == null) {
        return const PendingSyncRemoteFailure();
      }
      return PendingQuestSyncSuccess(QuestCacheEntry.accepted(
        id: 'current-quest',
        payload: payload,
        syncState: QuestCacheSyncState.synchronized,
      ));
    } on Object {
      return const PendingSyncRemoteFailure();
    }
  }

  Future<PendingSyncRemoteResult> _completeCase(
    PendingSync pendingSync,
    Duration timeout,
  ) async {
    final context = _caseContext(pendingSync.requestBody);
    if (context == null) return const PendingSyncRemoteFailure();
    try {
      final candidate = await _caseGateway
          .generateMysteryCase(context, timeout: timeout)
          .timeout(timeout);
      final caseFile = const CasePayloadValidator()
          .validateCandidate(candidate, caseId: pendingSync.id)
          .caseFile;
      if (caseFile == null) return const PendingSyncRemoteFailure();
      return PendingCaseSyncSuccess(CaseGenerationCacheEntry.offered(
        id: 'current-mystery-case-offer',
        offeredCase: caseFile,
        syncState: CaseCacheSyncState.synchronized,
      ));
    } on Object {
      return const PendingSyncRemoteFailure();
    }
  }

  QuestContext? _questContext(Map<String, Object?> body) {
    if (!_hasExactKeys(body, const {
      'generalizedLocationCell',
      'journeyStageId',
      'journeyProgress',
    })) return null;
    final cell = body['generalizedLocationCell'];
    final stage = body['journeyStageId'];
    final progress = body['journeyProgress'];
    if (cell is! String ||
        stage is! String ||
        stage.isEmpty ||
        stage.length > 128 ||
        progress is! int ||
        progress < 0) {
      return null;
    }
    try {
      return QuestContext(
        generalizedLocation: GeneralizedLocationContext.fromStoredCellId(cell),
        journeyStageId: stage,
        journeyProgress: progress,
      );
    } on Object {
      return null;
    }
  }

  CaseGenerationContext? _caseContext(Map<String, Object?> body) {
    if (!_hasExactKeys(body, const {
      'generalizedLocationCell',
      'journeyStageId',
      'journeyProgress',
      'personalization',
    })) return null;
    final personalization = _personalizationProfile(body['personalization']);
    if (personalization == null) return null;
    final quest = _questContext({
      'generalizedLocationCell': body['generalizedLocationCell'],
      'journeyStageId': body['journeyStageId'],
      'journeyProgress': body['journeyProgress'],
    });
    if (quest == null) return null;
    return CaseGenerationContext(
      questContext: quest,
      personalization: personalization,
    );
  }

  PersonalizationProfile? _personalizationProfile(Object? value) {
    final profile = _stringObjectMap(value);
    if (profile == null ||
        !_hasExactKeys(profile, const {
          'sourceCounts',
          'categoryCounts',
          'difficulty',
          'resolvedCount',
          'abandonedCount',
        })) {
      return null;
    }
    final sources = _stringObjectMap(profile['sourceCounts']);
    final categories = _stringObjectMap(profile['categoryCounts']);
    final difficulty = profile['difficulty'];
    final resolvedCount = profile['resolvedCount'];
    final abandonedCount = profile['abandonedCount'];
    if (sources == null ||
        categories == null ||
        difficulty is! int ||
        resolvedCount is! int ||
        abandonedCount is! int ||
        !_hasExactKeys(
            sources, CaseSource.values.map((source) => source.name).toSet()) ||
        sources.values.any((count) => count is! int) ||
        categories.values.any((count) => count is! int)) {
      return null;
    }
    try {
      return PersonalizationProfile(
        sourceCounts: {
          for (final source in CaseSource.values)
            source: sources[source.name]! as int,
        },
        categoryCounts: {
          for (final entry in categories.entries)
            CaseCategory(entry.key).value: entry.value as int,
        },
        difficulty: CaseDifficulty.validated(difficulty),
        resolvedCount: resolvedCount,
        abandonedCount: abandonedCount,
      );
    } on Object {
      return null;
    }
  }

  Map<String, Object?>? _stringObjectMap(Object? value) {
    if (value is! Map || value.keys.any((key) => key is! String)) return null;
    return Map<String, Object?>.from(value);
  }

  bool _hasExactKeys(Map<String, Object?> value, Set<String> keys) =>
      value.length == keys.length && value.keys.toSet().containsAll(keys);
}
