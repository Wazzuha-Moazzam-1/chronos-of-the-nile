import 'dart:async';

import 'package:chronos_of_the_nile/data/game_store.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';

/// In-memory transaction fake for controller and reducer tests.
class FakeGameStore implements CaseGameStore {
  FakeGameStore({
    GameSnapshot? initial,
    QuestCacheEntry? questCacheEntry,
    Iterable<ResolvedCaseFile> resolvedCaseFiles = const [],
    Iterable<SensitiveDataRecord> sensitiveData = const [],
  })  : _snapshot = initial ?? GameSnapshot(),
        _questCacheEntry = questCacheEntry,
        _resolvedCaseFiles = List.of(resolvedCaseFiles),
        _sensitiveData = Map.fromEntries(
          sensitiveData.map((record) => MapEntry(record.reference, record)),
        );

  GameSnapshot _snapshot;
  QuestCacheEntry? _questCacheEntry;
  List<ResolvedCaseFile> _resolvedCaseFiles;
  Map<SensitiveDataRecordReference, SensitiveDataRecord> _sensitiveData;
  final Set<String> _stepActivityIds = {};

  /// Causes the next successful transaction to abort before its staged writes
  /// commit, which lets controller tests verify all-or-nothing behavior.
  bool abortNextTransaction = false;
  final _trackingController =
      StreamController<TrackingStateSnapshot?>.broadcast();
  final _balanceController = StreamController<ScarabBalance>.broadcast();

  @override
  Future<GameSnapshot> readSnapshot() async => _snapshot;

  @override
  Future<QuestCacheEntry?> readQuestCacheEntry() async => _questCacheEntry;

  @override
  Future<ActiveCase?> readActiveCase() async => _snapshot.activeCase;

  @override
  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry() async =>
      _snapshot.caseGenerationCacheEntry;

  @override
  Future<List<ResolvedCaseFile>> readResolvedCaseFiles() async =>
      List.unmodifiable(_resolvedCaseFiles);

  @override
  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata() async =>
      List.unmodifiable(_snapshot.closedCaseMetadata);

  @override
  Future<List<SensitiveDataRecord>> readSensitiveData(
    Set<SensitiveDataCategory> categories,
  ) async =>
      List.unmodifiable(
        _sensitiveData.values.where(
          (record) => categories.contains(record.reference.category),
        ),
      );

  @override
  Future<List<PrivacyAuditRecord>> readPrivacyAuditRecords() async =>
      List.unmodifiable(_snapshot.privacyAuditRecords);

  @override
  Future<T> writeTxn<T>(
    Future<T> Function(GameStoreTransaction transaction) action,
  ) async {
    final transaction = _FakeTransaction(
      _snapshot,
      _questCacheEntry,
      _resolvedCaseFiles,
      _sensitiveData,
      _stepActivityIds,
    );
    final result = await action(transaction);
    if (abortNextTransaction) {
      abortNextTransaction = false;
      throw StateError('Fake transaction aborted before commit.');
    }
    _snapshot = transaction.commit();
    _questCacheEntry = transaction.questCacheEntry;
    _resolvedCaseFiles = transaction.resolvedCaseFiles;
    _sensitiveData = transaction.sensitiveData;
    _stepActivityIds
      ..clear()
      ..addAll(transaction.stepActivityIds);
    _trackingController.add(_snapshot.trackingState);
    _balanceController.add(_snapshot.scarabBalance);
    return result;
  }

  @override
  Stream<ScarabBalance> watchScarabBalance() async* {
    yield _snapshot.scarabBalance;
    yield* _balanceController.stream;
  }

  @override
  Stream<TrackingStateSnapshot?> watchTrackingState() async* {
    yield _snapshot.trackingState;
    yield* _trackingController.stream;
  }

  Future<void> dispose() async {
    await _trackingController.close();
    await _balanceController.close();
  }
}

class _FakeTransaction implements CaseGameStoreTransaction {
  _FakeTransaction(
    GameSnapshot initial,
    QuestCacheEntry? questCacheEntry,
    List<ResolvedCaseFile> resolvedCaseFiles,
    Map<SensitiveDataRecordReference, SensitiveDataRecord> sensitiveData,
    Set<String> stepActivityIds,
  )   : _questCacheEntry = questCacheEntry,
        _resolvedCaseFiles = List.of(resolvedCaseFiles),
        _transactions = [...initial.transactions],
        _privacyAudits = [...initial.privacyAuditRecords],
        _sensitiveData = Map.of(sensitiveData),
        _stepActivityIds = Set.of(stepActivityIds),
        _rewardOwnerships = [...initial.rewardOwnerships],
        _pending = {...initial.pendingSync},
        _sessions = [...initial.sessions],
        _heartWeights = [...initial.heartWeights],
        _judgments = [...initial.judgments],
        _closedCaseMetadata = [...initial.closedCaseMetadata],
        _activeCase = initial.activeCase,
        _caseGenerationCacheEntry = initial.caseGenerationCacheEntry,
        _consentRecord = initial.consentRecord,
        _trackingState = initial.trackingState;

  final List<ScarabTransaction> _transactions;
  QuestCacheEntry? _questCacheEntry;
  final List<ResolvedCaseFile> _resolvedCaseFiles;
  final List<PrivacyAuditRecord> _privacyAudits;
  final Map<SensitiveDataRecordReference, SensitiveDataRecord> _sensitiveData;
  final List<RewardCatalogItemOwnership> _rewardOwnerships;
  final Map<String, PendingSync> _pending;
  final List<ExplorationSession> _sessions;
  final List<HeartWeight> _heartWeights;
  final List<AnubisJudgment> _judgments;
  final List<ClosedCaseMetadata> _closedCaseMetadata;
  ActiveCase? _activeCase;
  CaseGenerationCacheEntry? _caseGenerationCacheEntry;
  ConsentRecord? _consentRecord;
  final Set<String> _processedLocations = {};
  final Set<String> _territoryDiscoveries = {};
  final Set<String> _stepActivityIds;
  final Set<String> _exerciseActivityIds = {};
  TrackingStateSnapshot? _trackingState;

  @override
  Future<GameSnapshot> readSnapshot() async => GameSnapshot(
        transactions: _transactions,
        rewardOwnerships: _rewardOwnerships,
        pendingSync: _pending.values,
        sessions: _sessions,
        heartWeights: _heartWeights,
        judgments: _judgments,
        privacyAuditRecords: _privacyAudits,
        closedCaseMetadata: _closedCaseMetadata,
        consentRecord: _consentRecord,
        trackingState: _trackingState,
        activeCase: _activeCase,
        caseGenerationCacheEntry: _caseGenerationCacheEntry,
      );

  @override
  Future<QuestCacheEntry?> readQuestCacheEntry() async => _questCacheEntry;

  @override
  Future<void> saveQuestCacheEntry(QuestCacheEntry entry) async {
    _questCacheEntry = entry;
  }

  @override
  Future<ActiveCase?> readActiveCase() async => _activeCase;

  @override
  Future<void> saveActiveCase(ActiveCase activeCase) async {
    _activeCase = activeCase;
  }

  @override
  Future<void> clearActiveCase() async {
    _activeCase = null;
  }

  @override
  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry() async =>
      _caseGenerationCacheEntry;

  @override
  Future<void> saveCaseGenerationCacheEntry(
    CaseGenerationCacheEntry entry,
  ) async {
    _caseGenerationCacheEntry = entry;
  }

  @override
  Future<List<ResolvedCaseFile>> readResolvedCaseFiles() async =>
      List.unmodifiable(_resolvedCaseFiles);

  @override
  Future<bool> saveResolvedCaseFileIfNew(ResolvedCaseFile resolvedCase) async {
    if (_resolvedCaseFiles.any(
      (existing) => existing.caseFile.id == resolvedCase.caseFile.id,
    )) {
      return false;
    }
    _resolvedCaseFiles.add(resolvedCase);
    return true;
  }

  @override
  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata() async =>
      List.unmodifiable(_closedCaseMetadata);

  @override
  Future<void> appendClosedCaseMetadata(ClosedCaseMetadata metadata) async {
    _closedCaseMetadata.add(metadata);
  }

  @override
  Future<bool> promotePendingCaseOffer({
    required PendingSync pendingSync,
    required CaseGenerationCacheEntry offeredCaseEntry,
  }) async {
    final retained = _pending[pendingSync.uniqueKey];
    if (pendingSync.kind != PendingSyncKind.mysteryCase ||
        retained?.id != pendingSync.id ||
        _caseGenerationCacheEntry?.isFallback != true ||
        offeredCaseEntry.offeredCase == null ||
        offeredCaseEntry.syncState != CaseCacheSyncState.synchronized) {
      return false;
    }
    _caseGenerationCacheEntry = offeredCaseEntry;
    _pending.remove(pendingSync.uniqueKey);
    return true;
  }

  @override
  Future<bool> beginExplorationSession(ExplorationSession session) async {
    if (_sessions.any((item) => item.status == SessionStatus.active)) {
      return false;
    }
    _sessions.add(session);
    return true;
  }

  @override
  Future<bool> endActiveExplorationSession({
    required String sessionId,
    required SessionEndReason reason,
    required DateTime endedAt,
  }) async {
    final index = _sessions.indexWhere(
      (item) => item.id == sessionId && item.status == SessionStatus.active,
    );
    if (index < 0) return false;
    _sessions[index] = _sessions[index].end(reason: reason, endedAt: endedAt);
    return true;
  }

  @override
  Future<void> saveConsentRecord(ConsentRecord record) async {
    _consentRecord = record;
  }

  @override
  Future<void> saveSharingDecision(
      SharingDecision decision, DateTime recordedAt) async {
    _consentRecord = ConsentRecord(
      shownAt: _consentRecord?.shownAt ?? recordedAt,
      sharingDecision: decision,
      sharingDecisionAt: recordedAt,
    );
  }

  @override
  Future<void> appendPrivacyAuditRecord(PrivacyAuditRecord record) async {
    _privacyAudits.removeWhere((existing) => existing.id == record.id);
    _privacyAudits.add(record);
  }

  @override
  Future<List<SensitiveDataRecordReference>> deleteSelectedSensitiveData(
    Set<SensitiveDataRecordReference> selected,
  ) async {
    final deleted = <SensitiveDataRecordReference>[];
    for (final reference in selected) {
      if (_sensitiveData.remove(reference) != null) {
        deleted.add(reference);
      }
    }
    return List.unmodifiable(deleted);
  }

  @override
  Future<void> appendScarabTransaction(ScarabTransaction transaction) async {
    await appendScarabTransactionIfNew(transaction);
  }

  @override
  Future<bool> appendScarabTransactionIfNew(
      ScarabTransaction transaction) async {
    if (await findScarabTransactionByIdempotencyKey(
            transaction.idempotencyKey) !=
        null) {
      return false;
    }
    _transactions.add(transaction);
    return true;
  }

  @override
  Future<ScarabTransaction?> findScarabTransactionByIdempotencyKey(
      String key) async {
    for (final transaction in _transactions) {
      if (transaction.idempotencyKey == key) return transaction;
    }
    return null;
  }

  @override
  Future<ScarabBalance> readScarabBalance() async =>
      ScarabBalance.fromTransactions(_transactions);

  @override
  Future<List<ScarabTransaction>> readScarabTransactions() async =>
      List.unmodifiable(_transactions);

  @override
  Future<List<RewardCatalogItemOwnership>>
      readRewardCatalogItemOwnerships() async =>
          List.unmodifiable(_rewardOwnerships);

  @override
  Future<bool> isRewardCatalogItemOwned(String itemId) async =>
      _rewardOwnerships.any((ownership) => ownership.item.id == itemId);

  @override
  Future<bool> saveRewardCatalogItemOwnershipIfNew(
    RewardCatalogItemOwnership ownership,
  ) async {
    if (await isRewardCatalogItemOwned(ownership.item.id)) return false;
    _rewardOwnerships.add(ownership);
    return true;
  }

  @override
  Future<bool> appendExerciseActivityIfNew(ExerciseActivity activity) async =>
      _exerciseActivityIds.add(activity.id);

  @override
  Future<bool> appendStepActivityIfNew(StepActivity activity) async =>
      _stepActivityIds.add(activity.id);

  @override
  Future<bool> appendHeartWeightIfNew(HeartWeight heartWeight) async {
    if (_heartWeights
        .any((existing) => existing.localDateKey == heartWeight.localDateKey)) {
      return false;
    }
    _heartWeights.add(heartWeight);
    return true;
  }

  @override
  Future<bool> appendAnubisJudgmentIfNew(AnubisJudgment judgment) async {
    if (_judgments.any(
      (existing) =>
          existing.canonicalTriggerDateSet == judgment.canonicalTriggerDateSet,
    )) {
      return false;
    }
    _judgments.add(judgment);
    return true;
  }

  @override
  Future<void> clearTrackingState() async {
    _trackingState = null;
  }

  @override
  Future<void> completePendingSync(PendingSync pendingSync) async {
    _pending.remove(pendingSync.uniqueKey);
  }

  @override
  Future<List<PendingSync>> claimPendingSyncForRetryPass() async =>
      List.unmodifiable(_pending.values);

  @override
  Future<void> releasePendingSyncClaim(PendingSync pendingSync) async {
    // The fake stores only retained pending work; a claim does not need a
    // separate representation to provide the same restart-safe behavior.
  }

  @override
  Future<bool> enqueuePendingSyncOnce(PendingSync pendingSync) async {
    if (_pending.containsKey(pendingSync.uniqueKey)) {
      return false;
    }
    _pending[pendingSync.uniqueKey] = pendingSync;
    return true;
  }

  @override
  Future<TrackingStateSnapshot?> readTrackingState() async => _trackingState;

  @override
  Future<void> saveTerritoryDiscoveryIfNew({
    required String cellId,
    required DateTime discoveredAt,
  }) async {
    _territoryDiscoveries.add(cellId);
  }

  @override
  Future<bool> saveProcessedLocationIfNew({
    required String duplicateKey,
    required String sessionId,
    required ValidLocationSample sample,
  }) async =>
      _processedLocations.add(duplicateKey);

  @override
  Future<void> saveTrackingState(TrackingStateSnapshot state) async {
    _trackingState = state;
  }

  Map<SensitiveDataRecordReference, SensitiveDataRecord> get sensitiveData =>
      Map.unmodifiable(_sensitiveData);

  List<ResolvedCaseFile> get resolvedCaseFiles =>
      List.unmodifiable(_resolvedCaseFiles);

  QuestCacheEntry? get questCacheEntry => _questCacheEntry;

  Set<String> get stepActivityIds => Set.unmodifiable(_stepActivityIds);

  GameSnapshot commit() => GameSnapshot(
        transactions: _transactions,
        rewardOwnerships: _rewardOwnerships,
        pendingSync: _pending.values,
        sessions: _sessions,
        heartWeights: _heartWeights,
        judgments: _judgments,
        privacyAuditRecords: _privacyAudits,
        closedCaseMetadata: _closedCaseMetadata,
        consentRecord: _consentRecord,
        trackingState: _trackingState,
        activeCase: _activeCase,
        caseGenerationCacheEntry: _caseGenerationCacheEntry,
      );
}
