import '../domain/game_types.dart';
import '../domain/mystery_case.dart';
import '../domain/quest_generation.dart';

/// The only mutation boundary for persisted game state.
/// Implementations must commit all writes made in [action] together or no write.
abstract interface class GameStore {
  Future<T> writeTxn<T>(
      Future<T> Function(GameStoreTransaction transaction) action);

  Future<GameSnapshot> readSnapshot();

  /// Reads the current locally persisted accepted quest or safe fallback.
  Future<QuestCacheEntry?> readQuestCacheEntry();

  /// Returns only local records from the requested categories. Callers must
  /// still obtain a player confirmation before passing these records to a port.
  Future<List<SensitiveDataRecord>> readSensitiveData(
    Set<SensitiveDataCategory> categories,
  );

  Future<List<PrivacyAuditRecord>> readPrivacyAuditRecords();
  Stream<TrackingStateSnapshot?> watchTrackingState();
  Stream<ScarabBalance> watchScarabBalance();
}

/// Optional case-storage reads layered onto [GameStore] until the persistent
/// case collections are introduced. Application code accesses these operations
/// through the [GameStoreCaseReads] extension, never through a provider store.
abstract interface class CaseGameStore implements GameStore {
  /// Reads the sole locally active investigation, if one exists.
  Future<ActiveCase?> readActiveCase();

  /// Reads the separate offered-case or fallback cache.
  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry();

  /// Reads resolved case files retained for the player-visible archive.
  Future<List<ResolvedCaseFile>> readResolvedCaseFiles();

  /// Reads the bounded, non-prose closure projection used for personalization.
  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata();
}

/// Typed case reads available to application code using a [GameStore].
extension GameStoreCaseReads on GameStore {
  CaseGameStore get _caseStore {
    final store = this;
    if (store is CaseGameStore) return store;
    throw UnsupportedError(
        'This game store does not yet support case storage.');
  }

  Future<ActiveCase?> readActiveCase() => _caseStore.readActiveCase();

  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry() =>
      _caseStore.readCaseGenerationCacheEntry();

  Future<List<ResolvedCaseFile>> readResolvedCaseFiles() =>
      _caseStore.readResolvedCaseFiles();

  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata() =>
      _caseStore.readClosedCaseMetadata();
}

abstract interface class GameStoreTransaction {
  /// Reads local state as it exists inside this transaction, including writes
  /// made earlier in the same transaction.
  Future<GameSnapshot> readSnapshot();
  Future<QuestCacheEntry?> readQuestCacheEntry();
  Future<void> saveQuestCacheEntry(QuestCacheEntry entry);

  Future<void> saveConsentRecord(ConsentRecord record);
  Future<void> saveSharingDecision(
      SharingDecision decision, DateTime recordedAt);
  Future<void> appendPrivacyAuditRecord(PrivacyAuditRecord record);

  /// Deletes and returns only records selected by their local references.
  Future<List<SensitiveDataRecordReference>> deleteSelectedSensitiveData(
    Set<SensitiveDataRecordReference> selected,
  );
  Future<bool> beginExplorationSession(ExplorationSession session);
  Future<bool> endActiveExplorationSession({
    required String sessionId,
    required SessionEndReason reason,
    required DateTime endedAt,
  });

  Future<TrackingStateSnapshot?> readTrackingState();
  Future<void> saveTrackingState(TrackingStateSnapshot state);
  Future<void> clearTrackingState();

  /// Returns false for a location already processed by this session.
  Future<bool> saveProcessedLocationIfNew({
    required String duplicateKey,
    required String sessionId,
    required ValidLocationSample sample,
  });

  Future<void> saveTerritoryDiscoveryIfNew({
    required String cellId,
    required DateTime discoveredAt,
  });

  /// Returns false when the idempotent activity id was previously stored.
  Future<bool> appendStepActivityIfNew(StepActivity activity);
  Future<bool> appendExerciseActivityIfNew(ExerciseActivity activity);

  /// Records one low-activity day. A local date can have one heart weight.
  Future<bool> appendHeartWeightIfNew(HeartWeight heartWeight);

  /// Records one judgment for its canonical ordered trigger-date set.
  /// Returns false when that judgment was already issued.
  Future<bool> appendAnubisJudgmentIfNew(AnubisJudgment judgment);

  /// Looks up an existing ledger entry inside the current write transaction.
  Future<ScarabTransaction?> findScarabTransactionByIdempotencyKey(String key);

  /// Appends an immutable transaction exactly once for its idempotency key.
  /// Returns false if that key was already recorded.
  Future<bool> appendScarabTransactionIfNew(ScarabTransaction transaction);

  /// Computes the balance from the append-only transaction history currently
  /// visible to this transaction.
  Future<ScarabBalance> readScarabBalance();
  Future<List<ScarabTransaction>> readScarabTransactions();
  Future<List<RewardCatalogItemOwnership>> readRewardCatalogItemOwnerships();

  Future<bool> isRewardCatalogItemOwned(String itemId);
  Future<bool> saveRewardCatalogItemOwnershipIfNew(
    RewardCatalogItemOwnership ownership,
  );

  Future<void> appendScarabTransaction(ScarabTransaction transaction);
  Future<bool> enqueuePendingSyncOnce(PendingSync pendingSync);

  /// Atomically claims every retained request for this connectivity-restored
  /// pass. Stale claims from a prior interrupted process are retried here.
  Future<List<PendingSync>> claimPendingSyncForRetryPass();

  /// Returns a failed claimed request to the retained pending state.
  Future<void> releasePendingSyncClaim(PendingSync pendingSync);

  /// Removes a completed request in the same transaction as its cache update.
  Future<void> completePendingSync(PendingSync pendingSync);
}

/// Case-specific transactional operations. Each mutation participates in the
/// caller's existing [GameStore.writeTxn] rather than opening provider storage
/// directly.
abstract interface class CaseGameStoreTransaction
    implements GameStoreTransaction {
  Future<ActiveCase?> readActiveCase();
  Future<void> saveActiveCase(ActiveCase activeCase);
  Future<void> clearActiveCase();

  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry();
  Future<void> saveCaseGenerationCacheEntry(CaseGenerationCacheEntry entry);

  Future<List<ResolvedCaseFile>> readResolvedCaseFiles();

  /// Appends a resolved file once for its stable mystery-case identifier.
  Future<bool> saveResolvedCaseFileIfNew(ResolvedCaseFile resolvedCase);

  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata();
  Future<void> appendClosedCaseMetadata(ClosedCaseMetadata metadata);

  /// Atomically replaces a case fallback with an offered case and removes the
  /// exact retained mystery-case request. A false result leaves both unchanged.
  Future<bool> promotePendingCaseOffer({
    required PendingSync pendingSync,
    required CaseGenerationCacheEntry offeredCaseEntry,
  });
}

/// Typed case operations available inside a [GameStore.writeTxn] callback.
extension GameStoreTransactionCaseOperations on GameStoreTransaction {
  CaseGameStoreTransaction get _caseTransaction {
    final transaction = this;
    if (transaction is CaseGameStoreTransaction) return transaction;
    throw UnsupportedError(
      'This game-store transaction does not yet support case storage.',
    );
  }

  Future<ActiveCase?> readActiveCase() => _caseTransaction.readActiveCase();

  Future<void> saveActiveCase(ActiveCase activeCase) =>
      _caseTransaction.saveActiveCase(activeCase);

  Future<void> clearActiveCase() => _caseTransaction.clearActiveCase();

  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry() =>
      _caseTransaction.readCaseGenerationCacheEntry();

  Future<void> saveCaseGenerationCacheEntry(CaseGenerationCacheEntry entry) =>
      _caseTransaction.saveCaseGenerationCacheEntry(entry);

  Future<List<ResolvedCaseFile>> readResolvedCaseFiles() =>
      _caseTransaction.readResolvedCaseFiles();

  Future<bool> saveResolvedCaseFileIfNew(ResolvedCaseFile resolvedCase) =>
      _caseTransaction.saveResolvedCaseFileIfNew(resolvedCase);

  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata() =>
      _caseTransaction.readClosedCaseMetadata();

  Future<void> appendClosedCaseMetadata(ClosedCaseMetadata metadata) =>
      _caseTransaction.appendClosedCaseMetadata(metadata);

  Future<bool> promotePendingCaseOffer({
    required PendingSync pendingSync,
    required CaseGenerationCacheEntry offeredCaseEntry,
  }) =>
      _caseTransaction.promotePendingCaseOffer(
        pendingSync: pendingSync,
        offeredCaseEntry: offeredCaseEntry,
      );
}
