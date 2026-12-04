import 'package:isar_community/isar.dart';

part 'isar_entities.g.dart';

/// Schema version marker. Future migrations append records rather than rewrite
/// sensitive raw data outside a transaction.
@collection
class DatabaseMetadataEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String key;
  late int intValue;
}

@collection
class ConsentRecordEntity {
  Id id = Isar.autoIncrement;
  late DateTime shownAt;
  late String sharingDecision;
  late DateTime sharingDecisionAt;
}

@collection
class ExplorationSessionEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;
  late String status;
  late DateTime startedAt;
  DateTime? endedAt;
  String? endReason;
}

/// Holds an AES-GCM protected JSON object for state that includes activity.
@collection
class TrackingStateEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String sessionId;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
}

/// Exact duplicate key stays local. The raw reading remains encrypted.
@collection
class ProcessedLocationEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String duplicateKey;
  late String sessionId;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
}

@collection
class TerritoryDiscoveryEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String cellId;
  late DateTime discoveredAt;
}

@collection
class JourneyStageEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String stageId;

  @Index(unique: true, replace: true)
  late int ordinal;
  late int requiredProgress;
}

@collection
class StepActivityEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;
  late String localDate;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
  late DateTime createdAt;
}

@collection
class ExerciseActivityEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;
  late String localDate;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
  late DateTime createdAt;
}

@collection
class QuestCacheEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String questId;
  late String syncState;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
}

@collection
class ScarabTransactionEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;

  @Index(unique: true, replace: true)
  late String idempotencyKey;
  late int amount;
  late String reason;
  late DateTime completedAt;
}

@collection
class RewardCatalogItemOwnershipEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String catalogItemId;
  late String itemName;
  late int price;
  late String purchaseTransactionId;
  late DateTime acquiredAt;
}

@collection
class HeartWeightEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String localDate;
  late DateTime createdAt;
}

@collection
class AnubisJudgmentEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String canonicalTriggerDateSet;
  late String triggerDatesJson;
  late DateTime issuedAt;
}

@collection
class PendingSyncEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uniqueKey;
  late String externalId;
  late String kind;
  late String deduplicationKey;
  late List<int> requestCipherText;
  late List<int> requestNonce;
  late List<int> requestMac;
  late int requestKeyVersion;
  late DateTime createdAt;
  late String attemptState;
}

@collection
class PrivacyAuditRecordEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String externalId;
  late String eventType;
  late String categorySetJson;
  String? recipient;
  String? purpose;
  late DateTime completedAt;
}

/// The sole in-progress mystery case. All case content remains protected.
@collection
class ActiveCaseEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String fixedKey;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
}

/// The separate mystery-case offer or unavailable fallback cache.
@collection
class CaseGenerationCacheEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String fixedKey;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
}

/// One protected, idempotently retained resolved mystery case file.
@collection
class ResolvedCaseFileEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String caseId;
  late List<int> cipherText;
  late List<int> nonce;
  late List<int> mac;
  late int keyVersion;
}

/// Minimal non-prose case closure data used only for local sorting and profiles.
@collection
class ClosedCaseMetadataEntity {
  Id id = Isar.autoIncrement;

  late String source;
  late String category;
  late int difficulty;
  late String closureKind;

  @Index()
  late DateTime closedAt;
}
