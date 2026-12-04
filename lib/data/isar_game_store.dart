import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/game_types.dart';
import '../domain/mystery_case.dart';
import '../domain/quest_generation.dart';
import 'game_store.dart';
import 'isar_entities.dart';
import 'migration_runner.dart';
import 'sensitive_data_protector.dart';

/// App-private Isar implementation. Sensitive tracking and activity data are
/// stored only inside AES-GCM envelopes; the encryption key remains in the OS
/// keystore/keychain through [SensitiveDataProtector].
class IsarGameStore implements CaseGameStore {
  IsarGameStore._(this._isar, this._protector);

  final Isar _isar;
  final SensitiveDataProtector _protector;

  static Future<IsarGameStore> open({
    required SensitiveDataProtector protector,
    MigrationRunner? migrations,
  }) async {
    final documents = await getApplicationDocumentsDirectory();
    final isar = await Isar.open(
      [
        DatabaseMetadataEntitySchema,
        ConsentRecordEntitySchema,
        ExplorationSessionEntitySchema,
        TrackingStateEntitySchema,
        ProcessedLocationEntitySchema,
        TerritoryDiscoveryEntitySchema,
        JourneyStageEntitySchema,
        StepActivityEntitySchema,
        ExerciseActivityEntitySchema,
        QuestCacheEntitySchema,
        ScarabTransactionEntitySchema,
        RewardCatalogItemOwnershipEntitySchema,
        HeartWeightEntitySchema,
        AnubisJudgmentEntitySchema,
        PendingSyncEntitySchema,
        PrivacyAuditRecordEntitySchema,
        ActiveCaseEntitySchema,
        CaseGenerationCacheEntitySchema,
        ResolvedCaseFileEntitySchema,
        ClosedCaseMetadataEntitySchema,
      ],
      directory: documents.path,
      name: 'chronos_of_the_nile',
    );
    await (migrations ?? defaultMigrations).migrate(isar);
    return IsarGameStore._(isar, protector);
  }

  @override
  Future<T> writeTxn<T>(
    Future<T> Function(GameStoreTransaction transaction) action,
  ) =>
      _isar
          .writeTxn(() => action(_IsarGameStoreTransaction(_isar, _protector)));

  @override
  Future<GameSnapshot> readSnapshot() async {
    final transactions = await _isar.scarabTransactionEntitys.where().findAll();
    final ownerships =
        await _isar.rewardCatalogItemOwnershipEntitys.where().findAll();
    final pending = await _isar.pendingSyncEntitys.where().findAll();
    final sessions = await _isar.explorationSessionEntitys.where().findAll();
    final heartWeights = await _isar.heartWeightEntitys.where().findAll();
    final judgments = await _isar.anubisJudgmentEntitys.where().findAll();
    final audits = await _isar.privacyAuditRecordEntitys.where().findAll();
    final consent = await _isar.consentRecordEntitys.where().findFirst();
    final tracking = await _isar.trackingStateEntitys.where().findFirst();
    final activeCase = await readActiveCase();
    final caseCache = await readCaseGenerationCacheEntry();
    final closedCaseMetadata = await readClosedCaseMetadata();
    return GameSnapshot(
      transactions: transactions.map(_toTransaction),
      rewardOwnerships: ownerships.map(_toRewardCatalogItemOwnership),
      pendingSync: await Future.wait(
          pending.map((entity) => _toPendingSync(entity, _protector))),
      sessions: sessions.map(_toExplorationSession),
      heartWeights: heartWeights.map(_toHeartWeight),
      judgments: judgments.map(_toAnubisJudgment),
      privacyAuditRecords: audits.map(_toPrivacyAuditRecord),
      closedCaseMetadata: closedCaseMetadata,
      consentRecord: consent == null ? null : _toConsentRecord(consent),
      trackingState:
          tracking == null ? null : await _readTrackingState(tracking),
      activeCase: activeCase,
      caseGenerationCacheEntry: caseCache,
    );
  }

  @override
  Future<QuestCacheEntry?> readQuestCacheEntry() async {
    final entity = await _isar.questCacheEntitys.where().findFirst();
    return entity == null ? null : _toQuestCacheEntry(entity, _protector);
  }

  @override
  Future<ActiveCase?> readActiveCase() async {
    final entity = await _isar.activeCaseEntitys.where().findFirst();
    return entity == null ? null : _toActiveCase(entity, _protector);
  }

  @override
  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry() async {
    final entity = await _isar.caseGenerationCacheEntitys.where().findFirst();
    if (entity == null) {
      return CaseGenerationCacheEntry.fallback(
        id: _caseGenerationCacheFixedKey,
      );
    }
    return _toCaseGenerationCacheEntry(entity, _protector);
  }

  @override
  Future<List<ResolvedCaseFile>> readResolvedCaseFiles() =>
      _readResolvedCaseFiles(_isar, _protector);

  @override
  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata() =>
      _readClosedCaseMetadata(_isar);

  @override
  Future<List<SensitiveDataRecord>> readSensitiveData(
    Set<SensitiveDataCategory> categories,
  ) async {
    final records = <SensitiveDataRecord>[];
    if (categories.contains(SensitiveDataCategory.preciseLocationSamples)) {
      final tracking = (await readSnapshot()).trackingState;
      if (tracking?.distanceAnchor != null ||
          tracking?.latestValidLocation != null) {
        records.add(SensitiveDataRecord(
          reference: SensitiveDataRecordReference(
            category: SensitiveDataCategory.preciseLocationSamples,
            id: _trackingLocationReferenceId(tracking!.sessionId),
          ),
          data: {
            if (tracking.distanceAnchor != null)
              'distanceAnchor': _locationData(tracking.distanceAnchor!),
            if (tracking.latestValidLocation != null)
              'latestValidLocation':
                  _locationData(tracking.latestValidLocation!),
          },
        ));
      }
      final locations = await _isar.processedLocationEntitys.where().findAll();
      for (final location in locations) {
        final payload = await _protector.decryptJson(_payloadFor(location));
        records.add(SensitiveDataRecord(
          reference: SensitiveDataRecordReference(
            category: SensitiveDataCategory.preciseLocationSamples,
            id: location.duplicateKey,
          ),
          data: {'sessionId': location.sessionId, ...payload},
        ));
      }
    }
    if (categories.contains(SensitiveDataCategory.activityReadings)) {
      final steps = await _isar.stepActivityEntitys.where().findAll();
      for (final step in steps) {
        records.add(SensitiveDataRecord(
          reference: SensitiveDataRecordReference(
            category: SensitiveDataCategory.activityReadings,
            id: step.externalId,
          ),
          data: {
            'kind': 'step',
            'localDate': step.localDate,
            'createdAt': step.createdAt.toIso8601String(),
            ...await _protector.decryptJson(_payloadFor(step)),
          },
        ));
      }
      final exercises = await _isar.exerciseActivityEntitys.where().findAll();
      for (final exercise in exercises) {
        records.add(SensitiveDataRecord(
          reference: SensitiveDataRecordReference(
            category: SensitiveDataCategory.activityReadings,
            id: exercise.externalId,
          ),
          data: {
            'kind': 'exercise',
            'localDate': exercise.localDate,
            'createdAt': exercise.createdAt.toIso8601String(),
            ...await _protector.decryptJson(_payloadFor(exercise)),
          },
        ));
      }
    }
    return List.unmodifiable(records);
  }

  @override
  Future<List<PrivacyAuditRecord>> readPrivacyAuditRecords() async {
    final records = await _isar.privacyAuditRecordEntitys.where().findAll();
    return List.unmodifiable(records.map(_toPrivacyAuditRecord));
  }

  @override
  Stream<ScarabBalance> watchScarabBalance() async* {
    yield (await readSnapshot()).scarabBalance;
    yield* _isar.scarabTransactionEntitys.watchLazy().asyncMap(
          (_) async => (await readSnapshot()).scarabBalance,
        );
  }

  @override
  Stream<TrackingStateSnapshot?> watchTrackingState() async* {
    yield (await readSnapshot()).trackingState;
    yield* _isar.trackingStateEntitys.watchLazy().asyncMap(
          (_) async => (await readSnapshot()).trackingState,
        );
  }

  Future<TrackingStateSnapshot> _readTrackingState(
      TrackingStateEntity entity) async {
    final data = await _protector.decryptJson(_payloadFor(entity));
    return _trackingStateFromData(entity.sessionId, data);
  }
}

class _IsarGameStoreTransaction implements CaseGameStoreTransaction {
  _IsarGameStoreTransaction(this._isar, this._protector);

  final Isar _isar;
  final SensitiveDataProtector _protector;

  @override
  Future<GameSnapshot> readSnapshot() =>
      IsarGameStore._(_isar, _protector).readSnapshot();

  @override
  Future<QuestCacheEntry?> readQuestCacheEntry() async {
    final entity = await _isar.questCacheEntitys.where().findFirst();
    return entity == null ? null : _toQuestCacheEntry(entity, _protector);
  }

  @override
  Future<void> saveQuestCacheEntry(QuestCacheEntry entry) async {
    final envelope = await _protector.encryptJson(_questCacheData(entry));
    await _isar.questCacheEntitys.clear();
    await _isar.questCacheEntitys.put(
      QuestCacheEntity()
        ..questId = entry.id
        ..syncState = entry.syncState.name
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion,
    );
  }

  @override
  Future<ActiveCase?> readActiveCase() async {
    final entity = await _isar.activeCaseEntitys.where().findFirst();
    return entity == null ? null : _toActiveCase(entity, _protector);
  }

  @override
  Future<void> saveActiveCase(ActiveCase activeCase) async {
    final envelope = await _protector.encryptJson(_activeCaseData(activeCase));
    await _isar.activeCaseEntitys.clear();
    await _isar.activeCaseEntitys.put(
      ActiveCaseEntity()
        ..fixedKey = _activeCaseFixedKey
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion,
    );
  }

  @override
  Future<void> clearActiveCase() => _isar.activeCaseEntitys.clear();

  @override
  Future<CaseGenerationCacheEntry?> readCaseGenerationCacheEntry() async {
    final entity = await _isar.caseGenerationCacheEntitys.where().findFirst();
    if (entity == null) {
      return CaseGenerationCacheEntry.fallback(
        id: _caseGenerationCacheFixedKey,
      );
    }
    return _toCaseGenerationCacheEntry(entity, _protector);
  }

  @override
  Future<void> saveCaseGenerationCacheEntry(
    CaseGenerationCacheEntry entry,
  ) async {
    final envelope = await _protector.encryptJson(_caseCacheData(entry));
    await _isar.caseGenerationCacheEntitys.clear();
    await _isar.caseGenerationCacheEntitys.put(
      CaseGenerationCacheEntity()
        ..fixedKey = _caseGenerationCacheFixedKey
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion,
    );
  }

  @override
  Future<List<ResolvedCaseFile>> readResolvedCaseFiles() =>
      _readResolvedCaseFiles(_isar, _protector);

  @override
  Future<bool> saveResolvedCaseFileIfNew(ResolvedCaseFile resolvedCase) async {
    final existing = await _isar.resolvedCaseFileEntitys
        .filter()
        .caseIdEqualTo(resolvedCase.caseFile.id)
        .findFirst();
    if (existing != null) return false;
    final envelope =
        await _protector.encryptJson(_resolvedCaseFileData(resolvedCase));
    await _isar.resolvedCaseFileEntitys.put(
      ResolvedCaseFileEntity()
        ..caseId = resolvedCase.caseFile.id
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion,
    );
    return true;
  }

  @override
  Future<List<ClosedCaseMetadata>> readClosedCaseMetadata() =>
      _readClosedCaseMetadata(_isar);

  @override
  Future<void> appendClosedCaseMetadata(ClosedCaseMetadata metadata) =>
      _isar.closedCaseMetadataEntitys.put(
        ClosedCaseMetadataEntity()
          ..source = metadata.source.name
          ..category = metadata.category.value
          ..difficulty = metadata.difficulty.value
          ..closureKind = metadata.closureKind.name
          ..closedAt = metadata.closedAt.toUtc(),
      );

  @override
  Future<bool> promotePendingCaseOffer({
    required PendingSync pendingSync,
    required CaseGenerationCacheEntry offeredCaseEntry,
  }) async {
    if (pendingSync.kind != PendingSyncKind.mysteryCase ||
        offeredCaseEntry.offeredCase == null ||
        offeredCaseEntry.syncState != CaseCacheSyncState.synchronized) {
      return false;
    }
    final retained = await _isar.pendingSyncEntitys
        .filter()
        .uniqueKeyEqualTo(pendingSync.uniqueKey)
        .findFirst();
    if (retained == null ||
        retained.externalId != pendingSync.id ||
        retained.kind != PendingSyncKind.mysteryCase.name) {
      return false;
    }
    final existingCache = await readCaseGenerationCacheEntry();
    if (existingCache?.isFallback != true) return false;

    await saveCaseGenerationCacheEntry(offeredCaseEntry);
    await _isar.pendingSyncEntitys.delete(retained.id);
    return true;
  }

  @override
  Future<bool> beginExplorationSession(ExplorationSession session) async {
    final active = await _isar.explorationSessionEntitys
        .filter()
        .statusEqualTo(SessionStatus.active.name)
        .findFirst();
    if (active != null) return false;
    await _isar.explorationSessionEntitys.put(
      ExplorationSessionEntity()
        ..externalId = session.id
        ..status = session.status.name
        ..startedAt = session.startedAt.toUtc()
        ..endedAt = session.endedAt?.toUtc()
        ..endReason = session.endReason?.name,
    );
    return true;
  }

  @override
  Future<bool> endActiveExplorationSession({
    required String sessionId,
    required SessionEndReason reason,
    required DateTime endedAt,
  }) async {
    final session = await _isar.explorationSessionEntitys
        .filter()
        .externalIdEqualTo(sessionId)
        .findFirst();
    if (session == null || session.status != SessionStatus.active.name) {
      return false;
    }
    session
      ..status = SessionStatus.ended.name
      ..endedAt = endedAt.toUtc()
      ..endReason = reason.name;
    await _isar.explorationSessionEntitys.put(session);
    return true;
  }

  @override
  Future<void> saveConsentRecord(ConsentRecord record) async {
    await _isar.consentRecordEntitys.clear();
    await _isar.consentRecordEntitys.put(
      ConsentRecordEntity()
        ..shownAt = record.shownAt.toUtc()
        ..sharingDecision = record.sharingDecision.name
        ..sharingDecisionAt = record.sharingDecisionAt.toUtc(),
    );
  }

  @override
  Future<void> saveSharingDecision(
      SharingDecision decision, DateTime recordedAt) async {
    final existing = await _isar.consentRecordEntitys.where().findFirst();
    await _isar.consentRecordEntitys.clear();
    await _isar.consentRecordEntitys.put(
      ConsentRecordEntity()
        ..shownAt = (existing?.shownAt ?? recordedAt).toUtc()
        ..sharingDecision = decision.name
        ..sharingDecisionAt = recordedAt.toUtc(),
    );
  }

  @override
  Future<void> appendPrivacyAuditRecord(PrivacyAuditRecord record) async {
    await _isar.privacyAuditRecordEntitys.put(
      PrivacyAuditRecordEntity()
        ..externalId = record.id
        ..eventType = record.eventType.name
        ..categorySetJson = jsonEncode(
          record.categories.map((category) => category.name).toList()..sort(),
        )
        ..recipient = record.recipient
        ..purpose = record.purpose
        ..completedAt = record.completedAt.toUtc(),
    );
  }

  @override
  Future<List<SensitiveDataRecordReference>> deleteSelectedSensitiveData(
    Set<SensitiveDataRecordReference> selected,
  ) async {
    final deleted = <SensitiveDataRecordReference>[];
    for (final reference in selected) {
      switch (reference.category) {
        case SensitiveDataCategory.preciseLocationSamples:
          if (reference.id.startsWith('tracking-location:')) {
            final sessionId =
                reference.id.substring('tracking-location:'.length);
            final entity = await _isar.trackingStateEntitys
                .filter()
                .sessionIdEqualTo(sessionId)
                .findFirst();
            if (entity != null) {
              final state = _trackingStateFromData(
                entity.sessionId,
                await _protector.decryptJson(_payloadFor(entity)),
              );
              await saveTrackingState(
                state.copyWith(
                  clearDistanceAnchor: true,
                  clearLatestValidLocation: true,
                ),
              );
              deleted.add(reference);
            }
            break;
          }
          final count = await _isar.processedLocationEntitys
              .filter()
              .duplicateKeyEqualTo(reference.id)
              .deleteAll();
          if (count > 0) deleted.add(reference);
          break;
        case SensitiveDataCategory.activityReadings:
          final steps = await _isar.stepActivityEntitys
              .filter()
              .externalIdEqualTo(reference.id)
              .deleteAll();
          final exercises = await _isar.exerciseActivityEntitys
              .filter()
              .externalIdEqualTo(reference.id)
              .deleteAll();
          if (steps + exercises > 0) deleted.add(reference);
          break;
        case SensitiveDataCategory.directIdentityData:
          // The game stores no direct-identity records locally.
          break;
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
    await _isar.scarabTransactionEntitys.put(
      ScarabTransactionEntity()
        ..externalId = transaction.id
        ..idempotencyKey = transaction.idempotencyKey
        ..amount = transaction.amount
        ..reason = transaction.reason
        ..completedAt = transaction.completedAt.toUtc(),
    );
    return true;
  }

  @override
  Future<ScarabTransaction?> findScarabTransactionByIdempotencyKey(
      String key) async {
    final entity = await _isar.scarabTransactionEntitys
        .filter()
        .idempotencyKeyEqualTo(key)
        .findFirst();
    return entity == null ? null : _toTransaction(entity);
  }

  @override
  Future<ScarabBalance> readScarabBalance() async =>
      ScarabBalance.fromTransactions(
        (await _isar.scarabTransactionEntitys.where().findAll())
            .map(_toTransaction),
      );

  @override
  Future<List<ScarabTransaction>> readScarabTransactions() async =>
      (await _isar.scarabTransactionEntitys.where().findAll())
          .map(_toTransaction)
          .toList();

  @override
  Future<List<RewardCatalogItemOwnership>>
      readRewardCatalogItemOwnerships() async =>
          (await _isar.rewardCatalogItemOwnershipEntitys.where().findAll())
              .map(_toRewardCatalogItemOwnership)
              .toList();

  @override
  Future<bool> isRewardCatalogItemOwned(String itemId) async =>
      await _isar.rewardCatalogItemOwnershipEntitys
          .filter()
          .catalogItemIdEqualTo(itemId)
          .findFirst() !=
      null;

  @override
  Future<bool> saveRewardCatalogItemOwnershipIfNew(
    RewardCatalogItemOwnership ownership,
  ) async {
    if (await isRewardCatalogItemOwned(ownership.item.id)) return false;
    await _isar.rewardCatalogItemOwnershipEntitys.put(
      RewardCatalogItemOwnershipEntity()
        ..catalogItemId = ownership.item.id
        ..itemName = ownership.item.name
        ..price = ownership.item.price
        ..purchaseTransactionId = ownership.purchaseTransactionId
        ..acquiredAt = ownership.acquiredAt.toUtc(),
    );
    return true;
  }

  @override
  Future<bool> appendExerciseActivityIfNew(ExerciseActivity activity) async {
    final existing = await _isar.exerciseActivityEntitys
        .filter()
        .externalIdEqualTo(activity.id)
        .findFirst();
    if (existing != null) return false;
    final envelope = await _protector.encryptJson({
      'durationMicroseconds': activity.duration.inMicroseconds,
      'progressAwarded': activity.progressAwarded,
    });
    await _isar.exerciseActivityEntitys.put(
      ExerciseActivityEntity()
        ..externalId = activity.id
        ..localDate = localDateKeyFor(activity.localDate)
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion
        ..createdAt = activity.createdAt.toUtc(),
    );
    return true;
  }

  @override
  Future<bool> appendStepActivityIfNew(StepActivity activity) async {
    final existing = await _isar.stepActivityEntitys
        .filter()
        .externalIdEqualTo(activity.id)
        .findFirst();
    if (existing != null) return false;
    final envelope = await _protector.encryptJson({'amount': activity.amount});
    await _isar.stepActivityEntitys.put(
      StepActivityEntity()
        ..externalId = activity.id
        ..localDate = localDateKeyFor(activity.localDate)
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion
        ..createdAt = activity.createdAt.toUtc(),
    );
    return true;
  }

  @override
  Future<bool> appendHeartWeightIfNew(HeartWeight heartWeight) async {
    final existing = await _isar.heartWeightEntitys
        .filter()
        .localDateEqualTo(heartWeight.localDateKey)
        .findFirst();
    if (existing != null) return false;
    await _isar.heartWeightEntitys.put(
      HeartWeightEntity()
        ..localDate = heartWeight.localDateKey
        ..createdAt = heartWeight.createdAt.toUtc(),
    );
    return true;
  }

  @override
  Future<bool> appendAnubisJudgmentIfNew(AnubisJudgment judgment) async {
    final existing = await _isar.anubisJudgmentEntitys
        .filter()
        .canonicalTriggerDateSetEqualTo(judgment.canonicalTriggerDateSet)
        .findFirst();
    if (existing != null) return false;
    await _isar.anubisJudgmentEntitys.put(
      AnubisJudgmentEntity()
        ..canonicalTriggerDateSet = judgment.canonicalTriggerDateSet
        ..triggerDatesJson = jsonEncode(
          judgment.triggerDates.map(localDateKeyFor).toList(),
        )
        ..issuedAt = judgment.issuedAt.toUtc(),
    );
    return true;
  }

  @override
  Future<void> clearTrackingState() => _isar.trackingStateEntitys.clear();

  @override
  Future<void> completePendingSync(PendingSync pendingSync) =>
      _isar.pendingSyncEntitys
          .filter()
          .uniqueKeyEqualTo(pendingSync.uniqueKey)
          .deleteAll();

  @override
  Future<List<PendingSync>> claimPendingSyncForRetryPass() async {
    final entities = await _isar.pendingSyncEntitys.where().findAll();
    final claimed = <PendingSync>[];
    for (final entity in entities) {
      // A persisted claim can only be stale: network calls happen outside the
      // write transaction. Reclaiming it makes an interrupted app restart-safe.
      entity.attemptState = 'claimed';
      await _isar.pendingSyncEntitys.put(entity);
      claimed.add(await _toPendingSync(entity, _protector));
    }
    return List.unmodifiable(claimed);
  }

  @override
  Future<void> releasePendingSyncClaim(PendingSync pendingSync) async {
    final entity = await _isar.pendingSyncEntitys
        .filter()
        .uniqueKeyEqualTo(pendingSync.uniqueKey)
        .findFirst();
    if (entity == null) return;
    entity.attemptState = 'pending';
    await _isar.pendingSyncEntitys.put(entity);
  }

  @override
  Future<bool> enqueuePendingSyncOnce(PendingSync pendingSync) async {
    final existing = await _isar.pendingSyncEntitys
        .filter()
        .uniqueKeyEqualTo(pendingSync.uniqueKey)
        .findFirst();
    if (existing != null) return false;
    final requestEnvelope =
        await _protector.encryptJson(pendingSync.requestBody);
    await _isar.pendingSyncEntitys.put(
      PendingSyncEntity()
        ..uniqueKey = pendingSync.uniqueKey
        ..externalId = pendingSync.id
        ..kind = pendingSync.kind.name
        ..deduplicationKey = pendingSync.deduplicationKey
        ..requestCipherText = requestEnvelope.cipherText
        ..requestNonce = requestEnvelope.nonce
        ..requestMac = requestEnvelope.mac
        ..requestKeyVersion = requestEnvelope.keyVersion
        ..createdAt = pendingSync.createdAt.toUtc()
        ..attemptState = 'pending',
    );
    return true;
  }

  @override
  Future<TrackingStateSnapshot?> readTrackingState() async {
    final entity = await _isar.trackingStateEntitys.where().findFirst();
    if (entity == null) return null;
    return _trackingStateFromData(
      entity.sessionId,
      await _protector.decryptJson(_payloadFor(entity)),
    );
  }

  @override
  Future<bool> saveProcessedLocationIfNew({
    required String duplicateKey,
    required String sessionId,
    required ValidLocationSample sample,
  }) async {
    final existing = await _isar.processedLocationEntitys
        .filter()
        .duplicateKeyEqualTo(duplicateKey)
        .findFirst();
    if (existing != null) return false;
    final envelope = await _protector.encryptJson({
      'timestamp': sample.timestamp.toUtc().toIso8601String(),
      'latitude': sample.latitude,
      'longitude': sample.longitude,
      'accuracyMeters': sample.accuracyMeters,
      'speedKph': sample.speedKph,
    });
    await _isar.processedLocationEntitys.put(
      ProcessedLocationEntity()
        ..duplicateKey = duplicateKey
        ..sessionId = sessionId
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion,
    );
    return true;
  }

  @override
  Future<void> saveTerritoryDiscoveryIfNew({
    required String cellId,
    required DateTime discoveredAt,
  }) async {
    final existing = await _isar.territoryDiscoveryEntitys
        .filter()
        .cellIdEqualTo(cellId)
        .findFirst();
    if (existing != null) return;
    await _isar.territoryDiscoveryEntitys.put(
      TerritoryDiscoveryEntity()
        ..cellId = cellId
        ..discoveredAt = discoveredAt.toUtc(),
    );
  }

  @override
  Future<void> saveTrackingState(TrackingStateSnapshot state) async {
    final envelope = await _protector.encryptJson({
      'territoryProgress': state.territoryProgress,
      'journeyStageId': state.journeyStageId,
      'journeyProgress': state.journeyProgress,
      'acceptedGpsDistanceMeters': state.acceptedGpsDistanceMeters,
      'dailyStepTotalDate': localDateKeyFor(state.dailyStepTotalDate),
      'dailyStepTotal': state.dailyStepTotal,
      'distanceAnchor': state.distanceAnchor == null
          ? null
          : {
              'timestamp':
                  state.distanceAnchor!.timestamp.toUtc().toIso8601String(),
              'latitude': state.distanceAnchor!.latitude,
              'longitude': state.distanceAnchor!.longitude,
              'accuracyMeters': state.distanceAnchor!.accuracyMeters,
              'speedKph': state.distanceAnchor!.speedKph,
            },
      'latestValidLocation': state.latestValidLocation == null
          ? null
          : {
              'timestamp': state.latestValidLocation!.timestamp
                  .toUtc()
                  .toIso8601String(),
              'latitude': state.latestValidLocation!.latitude,
              'longitude': state.latestValidLocation!.longitude,
              'accuracyMeters': state.latestValidLocation!.accuracyMeters,
              'speedKph': state.latestValidLocation!.speedKph,
            },
      'discoveredTerritoryCells': state.discoveredTerritoryCells.toList(),
      'processedLocationKeys': state.processedLocationKeys.toList(),
      'completedJourneyStageIds': state.completedJourneyStageIds.toList(),
      'dailyStepTotals': state.dailyStepTotals,
      'recordedExerciseIds': state.recordedExerciseIds.toList(),
      'healthConnectSyncedStepTotal': state.healthConnectSyncedStepTotal,
    });
    await _isar.trackingStateEntitys.put(
      TrackingStateEntity()
        ..sessionId = state.sessionId
        ..cipherText = envelope.cipherText
        ..nonce = envelope.nonce
        ..mac = envelope.mac
        ..keyVersion = envelope.keyVersion,
    );
  }
}

const _activeCaseFixedKey = 'active-case';
const _caseGenerationCacheFixedKey = 'case-generation-cache';

Future<List<ResolvedCaseFile>> _readResolvedCaseFiles(
  Isar isar,
  SensitiveDataProtector protector,
) async {
  final files = <ResolvedCaseFile>[];
  for (final entity in await isar.resolvedCaseFileEntitys.where().findAll()) {
    final file = await _toResolvedCaseFile(entity, protector);
    if (file != null) files.add(file);
  }
  files.sort((first, second) => second.resolvedAt.compareTo(first.resolvedAt));
  return List.unmodifiable(files);
}

Future<List<ClosedCaseMetadata>> _readClosedCaseMetadata(Isar isar) async {
  final metadata = <ClosedCaseMetadata>[];
  for (final entity in await isar.closedCaseMetadataEntitys.where().findAll()) {
    try {
      metadata.add(ClosedCaseMetadata(
        source: CaseSource.values.byName(entity.source),
        category: CaseCategory(entity.category),
        difficulty: CaseDifficulty.validated(entity.difficulty),
        closureKind: CaseClosureKind.values.byName(entity.closureKind),
        closedAt: entity.closedAt.toUtc(),
      ));
    } on Object {
      // Invalid metadata cannot be used to influence local personalization.
    }
  }
  metadata.sort((first, second) => second.closedAt.compareTo(first.closedAt));
  return List.unmodifiable(metadata);
}

Future<ActiveCase?> _toActiveCase(
  ActiveCaseEntity entity,
  SensitiveDataProtector protector,
) async {
  try {
    return _activeCaseFromData(
        await protector.decryptJson(_payloadFor(entity)));
  } on Object {
    // A damaged active-case envelope is unavailable rather than exposed.
    return null;
  }
}

Future<CaseGenerationCacheEntry> _toCaseGenerationCacheEntry(
  CaseGenerationCacheEntity entity,
  SensitiveDataProtector protector,
) async {
  final fallback = CaseGenerationCacheEntry.fallback(id: entity.fixedKey);
  try {
    return _caseGenerationCacheFromData(
      await protector.decryptJson(_payloadFor(entity)),
    );
  } on Object {
    // The cache always degrades to a safe unavailable offer.
    return fallback;
  }
}

Future<ResolvedCaseFile?> _toResolvedCaseFile(
  ResolvedCaseFileEntity entity,
  SensitiveDataProtector protector,
) async {
  try {
    final resolved = _resolvedCaseFileFromData(
      await protector.decryptJson(_payloadFor(entity)),
    );
    if (resolved.caseFile.id != entity.caseId) {
      throw const FormatException('Archive case identifier mismatch.');
    }
    return resolved;
  } on Object {
    // Corrupt archive records remain unavailable and never leak partial prose.
    return null;
  }
}

Map<String, Object?> _activeCaseData(ActiveCase activeCase) => {
      'caseFile': _mysteryCaseData(activeCase.caseFile),
      'startedAt': activeCase.startedAt.toUtc().toIso8601String(),
      'distanceBaselineMeters': activeCase.distanceBaselineMeters,
      'completedStepIds': activeCase.completedStepIds.toList(),
      'evidenceIds': activeCase.evidenceIds.toList(),
      'xpAwards': activeCase.xpAwards.map(_caseXpAwardData).toList(),
      'appliedScarabRewardIds': activeCase.appliedScarabRewardIds.toList(),
      'selectedTheoryChoiceId': activeCase.selectedTheoryChoiceId,
    };

Map<String, Object?> _caseCacheData(CaseGenerationCacheEntry entry) => {
      'id': entry.id,
      'offeredCase': entry.offeredCase == null
          ? null
          : _mysteryCaseData(entry.offeredCase!),
      'fallback': entry.fallback == null
          ? null
          : {'reason': entry.fallback!.reason.name},
      'syncState': entry.syncState.name,
    };

Map<String, Object?> _resolvedCaseFileData(ResolvedCaseFile resolvedCase) => {
      'caseFile': _mysteryCaseData(resolvedCase.caseFile),
      'completedEvidenceIds': resolvedCase.completedEvidenceIds.toList(),
      'finalResolution': resolvedCase.finalResolution.text,
      'xpAwards': resolvedCase.xpAwards.map(_caseXpAwardData).toList(),
      'appliedScarabRewardIds': resolvedCase.appliedScarabRewardIds.toList(),
      'scarabRewardReceipts': resolvedCase.scarabRewardReceipts
          .map(_caseScarabRewardReceiptData)
          .toList(),
      'resolvedAt': resolvedCase.resolvedAt.toUtc().toIso8601String(),
    };

Map<String, Object?> _mysteryCaseData(MysteryCase caseFile) => {
      'id': caseFile.id,
      'source': caseFile.source.name,
      'category': caseFile.category.value,
      'difficulty': caseFile.difficulty.value,
      'durationMinutes': caseFile.durationMinutes,
      'discoverySteps': caseFile.discoverySteps
          .map(
            (step) => {
              'id': step.id,
              'ordinal': step.ordinal,
              'instruction': step.instruction,
              'evidence': {'id': step.evidence.id, 'fact': step.evidence.fact},
              'xpTier': step.xpTier.name,
              'scarabReward': step.scarabReward,
              'trackedDistanceThresholdMeters':
                  step.trackedDistanceThresholdMeters,
            },
          )
          .toList(),
      'theoryChoices': caseFile.theoryChoices
          .map((choice) => {'id': choice.id, 'label': choice.label})
          .toList(),
      'correctTheoryChoiceId': caseFile.correctTheoryChoiceId,
      'finalResolution': caseFile.finalResolution.text,
      'completionScarabReward': caseFile.rewards.completionScarabReward,
      'contentVersion': caseFile.contentVersion,
    };

Map<String, Object?> _caseXpAwardData(CaseXpAward award) => {
      'idempotencyKey': award.idempotencyKey,
      'tier': award.tier.name,
      'completedAt': award.completedAt.toUtc().toIso8601String(),
    };

Map<String, Object?> _caseScarabRewardReceiptData(
  CaseScarabRewardReceipt receipt,
) =>
    {
      'idempotencyKey': receipt.idempotencyKey,
      'amount': receipt.amount,
      'completedAt': receipt.completedAt.toUtc().toIso8601String(),
    };

ActiveCase _activeCaseFromData(Map<String, Object?> data) {
  _requireExactKeys(data, {
    'caseFile',
    'startedAt',
    'distanceBaselineMeters',
    'completedStepIds',
    'evidenceIds',
    'xpAwards',
    'appliedScarabRewardIds',
    'selectedTheoryChoiceId',
  });
  final selectedTheoryChoiceId = data['selectedTheoryChoiceId'];
  if (selectedTheoryChoiceId != null && selectedTheoryChoiceId is! String) {
    throw const FormatException('Invalid selected theory.');
  }
  return ActiveCase(
    caseFile: _mysteryCaseFromData(_map(data['caseFile'])),
    startedAt: _utcDate(data['startedAt']),
    distanceBaselineMeters: _integer(data['distanceBaselineMeters']),
    completedStepIds: _stringListStrict(data['completedStepIds']),
    evidenceIds: _stringListStrict(data['evidenceIds']),
    xpAwards: _caseXpAwardsFromData(data['xpAwards']),
    appliedScarabRewardIds: _stringListStrict(data['appliedScarabRewardIds']),
    selectedTheoryChoiceId: selectedTheoryChoiceId as String?,
  );
}

CaseGenerationCacheEntry _caseGenerationCacheFromData(
  Map<String, Object?> data,
) {
  _requireExactKeys(data, {'id', 'offeredCase', 'fallback', 'syncState'});
  final id = _string(data['id']);
  final syncState =
      CaseCacheSyncState.values.byName(_string(data['syncState']));
  final offered = data['offeredCase'];
  final fallback = data['fallback'];
  if ((offered == null) == (fallback == null)) {
    throw const FormatException('Case cache must contain one cache state.');
  }
  if (offered != null) {
    if (syncState != CaseCacheSyncState.synchronized) {
      throw const FormatException('Offered case has invalid sync state.');
    }
    return CaseGenerationCacheEntry.offered(
      id: id,
      offeredCase: _mysteryCaseFromData(_map(offered)),
      syncState: syncState,
    );
  }
  _requireExactKeys(_map(fallback), {'reason'});
  final reason =
      CaseFallbackReason.values.byName(_string(_map(fallback)['reason']));
  return CaseGenerationCacheEntry.fallback(
    id: id,
    fallback: CaseFallback(reason: reason),
    syncState: syncState,
  );
}

ResolvedCaseFile _resolvedCaseFileFromData(Map<String, Object?> data) {
  _requireExactKeys(data, {
    'caseFile',
    'completedEvidenceIds',
    'finalResolution',
    'xpAwards',
    'appliedScarabRewardIds',
    'scarabRewardReceipts',
    'resolvedAt',
  });
  return ResolvedCaseFile(
    caseFile: _mysteryCaseFromData(_map(data['caseFile'])),
    completedEvidenceIds: _stringListStrict(data['completedEvidenceIds']),
    finalResolution: FinalResolution(_string(data['finalResolution'])),
    xpAwards: _caseXpAwardsFromData(data['xpAwards']),
    appliedScarabRewardIds: _stringListStrict(data['appliedScarabRewardIds']),
    scarabRewardReceipts: _caseScarabRewardReceiptsFromData(
      data['scarabRewardReceipts'],
    ),
    resolvedAt: _utcDate(data['resolvedAt']),
  );
}

MysteryCase _mysteryCaseFromData(Map<String, Object?> data) {
  data = Map<String, Object?>.from(data)..remove('weatherModifier');
  _requireExactKeys(data, {
    'id',
    'source',
    'category',
    'difficulty',
    'durationMinutes',
    'discoverySteps',
    'theoryChoices',
    'correctTheoryChoiceId',
    'finalResolution',
    'completionScarabReward',
    'contentVersion',
  });
  final source = CaseSource.values.byName(_string(data['source']));
  final steps = _discoveryStepsFromData(data['discoverySteps']);
  final caseFile = MysteryCase(
    id: _string(data['id']),
    source: source,
    category: CaseCategory(_string(data['category'])),
    difficulty: CaseDifficulty.validated(_integer(data['difficulty'])),
    durationMinutes: _integer(data['durationMinutes']),
    discoverySteps: steps,
    theoryChoices: _theoryChoicesFromData(data['theoryChoices']),
    correctTheoryChoiceId: _string(data['correctTheoryChoiceId']),
    finalResolution: FinalResolution(_string(data['finalResolution'])),
    rewards: CaseRewardConfiguration.validated(
      completionScarabReward: _integer(data['completionScarabReward']),
    ),
    contentVersion: _string(data['contentVersion']),
  );
  final safetyRejection = const CaseSafetyRules().rejectionFor(
    source: source,
    prose: [
      for (final step in steps) step.instruction,
      for (final step in steps) step.evidence.fact,
      for (final theory in caseFile.theoryChoices) theory.label,
      caseFile.finalResolution.text,
    ],
    outdoorInstructions: [
      for (final step in steps)
        if (step.requiresTrackedDistance) step.instruction,
    ],
  );
  if (safetyRejection != null) {
    throw const FormatException('Stored case does not meet safety rules.');
  }
  return caseFile;
}

List<DiscoveryStep> _discoveryStepsFromData(Object? value) {
  final steps = <DiscoveryStep>[];
  for (final item in _list(value)) {
    final data = _map(item);
    _requireExactKeys(data, {
      'id',
      'ordinal',
      'instruction',
      'evidence',
      'xpTier',
      'scarabReward',
      'trackedDistanceThresholdMeters',
    });
    final evidence = _map(data['evidence']);
    _requireExactKeys(evidence, {'id', 'fact'});
    final threshold = data['trackedDistanceThresholdMeters'];
    if (threshold != null && threshold is! int) {
      throw const FormatException('Invalid distance threshold.');
    }
    steps.add(DiscoveryStep(
      id: _string(data['id']),
      ordinal: _integer(data['ordinal']),
      instruction: _string(data['instruction']),
      evidence: EvidenceItem(
        id: _string(evidence['id']),
        fact: _string(evidence['fact']),
      ),
      xpTier: CaseXpTier.values.byName(_string(data['xpTier'])),
      scarabReward: _integer(data['scarabReward']),
      trackedDistanceThresholdMeters: threshold as int?,
    ));
  }
  return List.unmodifiable(steps);
}

List<TheoryChoice> _theoryChoicesFromData(Object? value) => List.unmodifiable([
      for (final item in _list(value))
        () {
          final data = _map(item);
          _requireExactKeys(data, {'id', 'label'});
          return TheoryChoice(
            id: _string(data['id']),
            label: _string(data['label']),
          );
        }(),
    ]);

List<CaseXpAward> _caseXpAwardsFromData(Object? value) => List.unmodifiable([
      for (final item in _list(value))
        () {
          final data = _map(item);
          _requireExactKeys(data, {'idempotencyKey', 'tier', 'completedAt'});
          return CaseXpAward(
            idempotencyKey: _string(data['idempotencyKey']),
            tier: CaseXpTier.values.byName(_string(data['tier'])),
            completedAt: _utcDate(data['completedAt']),
          );
        }(),
    ]);

List<CaseScarabRewardReceipt> _caseScarabRewardReceiptsFromData(
  Object? value,
) =>
    List.unmodifiable([
      for (final item in _list(value))
        () {
          final data = _map(item);
          _requireExactKeys(data, {'idempotencyKey', 'amount', 'completedAt'});
          return CaseScarabRewardReceipt(
            idempotencyKey: _string(data['idempotencyKey']),
            amount: _integer(data['amount']),
            completedAt: _utcDate(data['completedAt']),
          );
        }(),
    ]);

Map<String, Object?> _withoutLegacyWeatherModifier(Object? value) {
  final payload = _map(value);
  return Map<String, Object?>.from(payload)..remove('weatherModifier');
}

Map<String, Object?> _map(Object? value) {
  if (value is! Map || value.keys.any((key) => key is! String)) {
    throw const FormatException('Expected a JSON object.');
  }
  return Map<String, Object?>.from(value);
}

List<Object?> _list(Object? value) {
  if (value is! List) throw const FormatException('Expected a JSON array.');
  return List<Object?>.from(value);
}

String _string(Object? value) {
  if (value is! String) throw const FormatException('Expected a string.');
  return value;
}

int _integer(Object? value) {
  if (value is! int) throw const FormatException('Expected an integer.');
  return value;
}

DateTime _utcDate(Object? value) {
  final parsed = DateTime.tryParse(_string(value));
  if (parsed == null) throw const FormatException('Expected an ISO timestamp.');
  return parsed.toUtc();
}

List<String> _stringListStrict(Object? value) => List.unmodifiable([
      for (final item in _list(value)) _string(item),
    ]);

void _requireExactKeys(Map<String, Object?> value, Set<String> keys) {
  if (value.length != keys.length ||
      value.keys.any((key) => !keys.contains(key))) {
    throw const FormatException('JSON object has unexpected fields.');
  }
}

EncryptedPayload _payloadFor(dynamic entity) => EncryptedPayload(
      cipherText: Uint8List.fromList(entity.cipherText as List<int>),
      nonce: Uint8List.fromList(entity.nonce as List<int>),
      mac: Uint8List.fromList(entity.mac as List<int>),
      keyVersion: entity.keyVersion,
    );

TrackingStateSnapshot _trackingStateFromData(
    String sessionId, Map<String, Object?> data) {
  final anchorData = data['distanceAnchor'];
  final acceptedGpsDistance = data['acceptedGpsDistanceMeters'];
  final dailyDate = _localDateFromKey(data['dailyStepTotalDate']! as String);
  return TrackingStateSnapshot(
    sessionId: sessionId,
    territoryProgress: data['territoryProgress']! as String,
    journeyStageId: data['journeyStageId']! as String,
    journeyProgress: data['journeyProgress']! as int,
    acceptedGpsDistanceMeters:
        acceptedGpsDistance is num && acceptedGpsDistance >= 0
            ? acceptedGpsDistance.toInt()
            : 0,
    distanceAnchor: _locationFromData(anchorData),
    latestValidLocation: _locationFromData(data['latestValidLocation']),
    discoveredTerritoryCells: _stringList(data['discoveredTerritoryCells']),
    processedLocationKeys: _stringList(data['processedLocationKeys']),
    completedJourneyStageIds: _stringList(data['completedJourneyStageIds']),
    dailyStepTotals: _intMap(data['dailyStepTotals']),
    dailyStepTotalDate: dailyDate,
    dailyStepTotal: data['dailyStepTotal']! as int,
    recordedExerciseIds: _stringList(data['recordedExerciseIds']),
    healthConnectSyncedStepTotal:
        (data['healthConnectSyncedStepTotal'] as num?)?.toInt() ?? 0,
  );
}

ValidLocationSample? _locationFromData(Object? value) {
  if (value is! Map) return null;
  final timestamp = value['timestamp'];
  final latitude = value['latitude'];
  final longitude = value['longitude'];
  final accuracy = value['accuracyMeters'];
  final speed = value['speedKph'];
  if (timestamp is! String ||
      latitude is! num ||
      longitude is! num ||
      accuracy is! num ||
      speed is! num) {
    return null;
  }
  return ValidLocationSample(
    timestamp: DateTime.parse(timestamp).toLocal(),
    latitude: latitude.toDouble(),
    longitude: longitude.toDouble(),
    accuracyMeters: accuracy.toDouble(),
    speedKph: speed.toDouble(),
  );
}

List<String> _stringList(Object? value) =>
    value is List ? value.whereType<String>().toList() : const [];

Map<String, int> _intMap(Object? value) => value is Map
    ? value.map((key, item) => MapEntry(key as String, (item as num).toInt()))
    : const {};

DateTime _localDateFromKey(String value) {
  final parts = value.split('-').map(int.parse).toList();
  return DateTime(parts[0], parts[1], parts[2]);
}

HeartWeight _toHeartWeight(HeartWeightEntity entity) => HeartWeight(
      localDate: _localDateFromKey(entity.localDate),
      createdAt: entity.createdAt,
    );

AnubisJudgment _toAnubisJudgment(AnubisJudgmentEntity entity) {
  final decoded = jsonDecode(entity.triggerDatesJson);
  if (decoded is! List ||
      decoded.length != 3 ||
      decoded.any((date) => date is! String)) {
    throw StateError('Stored Anubis judgment has invalid trigger dates.');
  }
  return AnubisJudgment(
    id: entity.canonicalTriggerDateSet,
    triggerDates: decoded.cast<String>().map(_localDateFromKey),
    issuedAt: entity.issuedAt,
  );
}

ScarabTransaction _toTransaction(ScarabTransactionEntity entity) =>
    ScarabTransaction(
      id: entity.externalId,
      amount: entity.amount,
      reason: entity.reason,
      completedAt: entity.completedAt,
      idempotencyKey: entity.idempotencyKey,
    );

RewardCatalogItemOwnership _toRewardCatalogItemOwnership(
  RewardCatalogItemOwnershipEntity entity,
) =>
    RewardCatalogItemOwnership(
      item: RewardCatalogItem(
        id: entity.catalogItemId,
        name: entity.itemName,
        price: entity.price,
      ),
      acquiredAt: entity.acquiredAt,
      purchaseTransactionId: entity.purchaseTransactionId,
    );

ConsentRecord _toConsentRecord(ConsentRecordEntity entity) => ConsentRecord(
      shownAt: entity.shownAt,
      sharingDecision: SharingDecision.values.byName(entity.sharingDecision),
      sharingDecisionAt: entity.sharingDecisionAt,
    );

ExplorationSession _toExplorationSession(ExplorationSessionEntity entity) =>
    ExplorationSession(
      id: entity.externalId,
      status: SessionStatus.values.byName(entity.status),
      startedAt: entity.startedAt,
      endedAt: entity.endedAt,
      endReason: entity.endReason == null
          ? null
          : SessionEndReason.values.byName(entity.endReason!),
    );

Future<PendingSync> _toPendingSync(
    PendingSyncEntity entity, SensitiveDataProtector protector) async {
  final body = await protector.decryptJson(
    EncryptedPayload(
      cipherText: Uint8List.fromList(entity.requestCipherText),
      nonce: Uint8List.fromList(entity.requestNonce),
      mac: Uint8List.fromList(entity.requestMac),
      keyVersion: entity.requestKeyVersion,
    ),
  );
  final kind = PendingSyncKind.values.byName(entity.kind);
  final requestBody = switch (kind) {
    PendingSyncKind.quest ||
    PendingSyncKind.mysteryCase =>
      Map<String, Object?>.from(body)..remove('weatherModifier'),
  };
  return PendingSync(
    id: entity.externalId,
    kind: kind,
    deduplicationKey: entity.deduplicationKey,
    requestBody: requestBody,
    createdAt: entity.createdAt,
  );
}

PrivacyAuditRecord _toPrivacyAuditRecord(PrivacyAuditRecordEntity entity) {
  final decoded = jsonDecode(entity.categorySetJson);
  final categories = decoded is List
      ? decoded.whereType<String>().map(SensitiveDataCategory.values.byName)
      : const Iterable<SensitiveDataCategory>.empty();
  return PrivacyAuditRecord(
    id: entity.externalId,
    eventType: PrivacyAuditEventType.values.byName(entity.eventType),
    categories: categories,
    recipient: entity.recipient,
    purpose: entity.purpose,
    completedAt: entity.completedAt,
  );
}

String _trackingLocationReferenceId(String sessionId) =>
    'tracking-location:$sessionId';

Map<String, Object> _locationData(ValidLocationSample sample) => {
      'timestamp': sample.timestamp.toUtc().toIso8601String(),
      'latitude': sample.latitude,
      'longitude': sample.longitude,
      'accuracyMeters': sample.accuracyMeters,
      'speedKph': sample.speedKph,
    };

Map<String, Object?> _questCacheData(QuestCacheEntry entry) => {
      'payload':
          entry.payload == null ? null : _questPayloadData(entry.payload!),
      'selectedChoiceId': entry.selectedChoiceId,
      'rewardApplicationId': entry.rewardApplicationId,
    };

Map<String, Object?> _questPayloadData(GeneratedQuestPayload payload) => {
      'title': payload.title,
      'narrative': payload.narrative,
      'choices': payload.choices
          .map(
            (choice) => {
              'id': choice.id,
              'label': choice.label,
              'objective': choice.objective,
              'requiresOutdoorPhysicalActivity':
                  choice.requiresOutdoorPhysicalActivity,
            },
          )
          .toList(),
      'rewards': payload.rewards,
      'rewardMultiplier': payload.rewardMultiplier,
      'contentVersion': payload.contentVersion,
    };

Future<QuestCacheEntry> _toQuestCacheEntry(
  QuestCacheEntity entity,
  SensitiveDataProtector protector,
) async {
  final syncState = QuestCacheSyncState.values
      .where((state) => state.name == entity.syncState)
      .firstOrNull;
  final fallback = QuestCacheEntry.fallback(
    id: entity.questId,
    syncState: syncState ?? QuestCacheSyncState.pending,
  );
  try {
    final data = await protector.decryptJson(_payloadFor(entity));
    final payloadData = data['payload'];
    if (payloadData == null) return fallback;

    final validation = const QuestPayloadValidator()
        .validateCandidate(_withoutLegacyWeatherModifier(payloadData));
    final payload = validation.payload;
    if (payload == null) return fallback;

    final selectedChoiceId = data['selectedChoiceId'];
    final rewardApplicationId = data['rewardApplicationId'];
    if (selectedChoiceId == null && rewardApplicationId == null) {
      return QuestCacheEntry.accepted(
        id: entity.questId,
        payload: payload,
        syncState: syncState ?? QuestCacheSyncState.synchronized,
      );
    }
    if (selectedChoiceId is! String ||
        rewardApplicationId is! String ||
        !payload.choices.any((choice) => choice.id == selectedChoiceId)) {
      return QuestCacheEntry.accepted(
        id: entity.questId,
        payload: payload,
        syncState: syncState ?? QuestCacheSyncState.synchronized,
      );
    }
    return QuestCacheEntry.accepted(
      id: entity.questId,
      payload: payload,
      selectedChoiceId: selectedChoiceId,
      rewardApplicationId: rewardApplicationId,
      syncState: syncState ?? QuestCacheSyncState.synchronized,
    );
  } on Object {
    return fallback;
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
