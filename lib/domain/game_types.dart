import 'dart:collection';
import 'dart:convert';

import 'package:cryptography/cryptography.dart';

import 'mystery_case.dart';

enum SharingDecision { allowed, declined }

enum SessionStatus { active, ended }

enum SessionEndReason { playerEnded, permissionRevoked, capabilityInterrupted }

/// `case` is a Dart keyword, so the case-request variant uses this
/// compilation-safe name while retaining the distinct pending-sync kind.
enum PendingSyncKind { quest, mysteryCase }

/// The disclosure displayed before the app asks the operating system for
/// tracking permission. Its contents let a UI render every required item.
class ConsentDisclosure {
  const ConsentDisclosure({
    required this.sensitiveDataCategories,
    required this.collectionPeriod,
    required this.localRetention,
    required this.sharingChoice,
    required this.collectionPurpose,
  });

  final List<String> sensitiveDataCategories;
  final String collectionPeriod;
  final String localRetention;
  final String sharingChoice;
  final String collectionPurpose;
}

/// The one persisted device-local sharing decision. It does not independently
/// grant access to operating-system tracking permissions.
class ConsentRecord {
  const ConsentRecord({
    required this.shownAt,
    required this.sharingDecision,
    required this.sharingDecisionAt,
  });

  final DateTime shownAt;
  final SharingDecision sharingDecision;
  final DateTime sharingDecisionAt;
}

class ExplorationSession {
  const ExplorationSession({
    required this.id,
    required this.status,
    required this.startedAt,
    this.endedAt,
    this.endReason,
  });

  final String id;
  final SessionStatus status;
  final DateTime startedAt;
  final DateTime? endedAt;
  final SessionEndReason? endReason;

  ExplorationSession end({
    required SessionEndReason reason,
    required DateTime endedAt,
  }) =>
      ExplorationSession(
        id: id,
        status: SessionStatus.ended,
        startedAt: startedAt,
        endedAt: endedAt,
        endReason: reason,
      );
}

/// Immutable normalized values used across controllers, repositories, and tests.
class ValidLocationSample {
  const ValidLocationSample({
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.speedKph,
  });

  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final double speedKph;

  bool get isValid =>
      latitude >= -90 &&
      latitude <= 90 &&
      longitude >= -180 &&
      longitude <= 180 &&
      accuracyMeters >= 0 &&
      accuracyMeters <= 50 &&
      speedKph >= 0 &&
      speedKph <= 20;

  /// A non-reversible local duplicate identity; raw coordinates are never put
  /// into an indexed plaintext field.
  Future<String> duplicateKeyFor(String sessionId) async {
    final bytes = utf8.encode(
      '$sessionId|${timestamp.toUtc().microsecondsSinceEpoch}|$latitude|$longitude',
    );
    final digest = await Sha256().hash(bytes);
    return digest.bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
  }
}

class StepActivity {
  const StepActivity({
    required this.id,
    required this.localDate,
    required this.amount,
    required this.createdAt,
  }) : assert(amount > 0);

  final String id;
  final DateTime localDate;
  final int amount;
  final DateTime createdAt;
}

class ExerciseActivity {
  const ExerciseActivity({
    required this.id,
    required this.localDate,
    required this.duration,
    required this.createdAt,
    required this.progressAwarded,
  });

  final String id;
  final DateTime localDate;
  final Duration duration;
  final DateTime createdAt;
  final int progressAwarded;

  bool get hasPositiveDuration => duration > Duration.zero;
}

class NileOutpost {
  const NileOutpost({
    required this.id,
    required this.latitude,
    required this.longitude,
  })  : assert(id != ''),
        assert(latitude >= -90 && latitude <= 90),
        assert(longitude >= -180 && longitude <= 180);

  final String id;
  final double latitude;
  final double longitude;
}

class HeartWeight {
  HeartWeight({
    required DateTime localDate,
    required this.createdAt,
  }) : localDate = localCalendarDate(localDate);

  final DateTime localDate;
  final DateTime createdAt;

  String get localDateKey => localDateKeyFor(localDate);
}

class AnubisJudgment {
  AnubisJudgment({
    required this.id,
    required Iterable<DateTime> triggerDates,
    required this.issuedAt,
  }) : triggerDates =
            List.unmodifiable(_orderedUniqueLocalDates(triggerDates)) {
    if (this.triggerDates.length != 3) {
      throw ArgumentError.value(
        triggerDates,
        'triggerDates',
        'An Anubis judgment requires exactly three unique local dates.',
      );
    }
  }

  final String id;
  final List<DateTime> triggerDates;
  final DateTime issuedAt;

  String get canonicalTriggerDateSet =>
      triggerDates.map(localDateKeyFor).join('|');
}

List<DateTime> _orderedUniqueLocalDates(Iterable<DateTime> values) {
  final datesByKey = <String, DateTime>{
    for (final value in values)
      localDateKeyFor(value): localCalendarDate(value),
  };
  final keys = datesByKey.keys.toList()..sort();
  return keys.map((key) => datesByKey[key]!).toList();
}

class ScarabTransaction {
  const ScarabTransaction({
    required this.id,
    required this.amount,
    required this.reason,
    required this.completedAt,
    required this.idempotencyKey,
  }) : assert(amount != 0);

  final String id;
  final int amount;
  final String reason;
  final DateTime completedAt;
  final String idempotencyKey;
}

/// A fixed-price item that can be bought with Scarabs.
class RewardCatalogItem {
  const RewardCatalogItem({
    required this.id,
    required this.name,
    required this.price,
  });

  final String id;
  final String name;
  final int price;

  bool get hasValidPrice => price > 0;
  bool get hasValidIdentity => id.trim().isNotEmpty && name.trim().isNotEmpty;
}

/// The durable result of a completed catalog purchase.
class RewardCatalogItemOwnership {
  const RewardCatalogItemOwnership({
    required this.item,
    required this.acquiredAt,
    required this.purchaseTransactionId,
  });

  final RewardCatalogItem item;
  final DateTime acquiredAt;
  final String purchaseTransactionId;
}

class ScarabBalance {
  const ScarabBalance(this.value);

  final int value;

  factory ScarabBalance.fromTransactions(
    Iterable<ScarabTransaction> transactions,
  ) {
    return ScarabBalance(
        transactions.fold(0, (sum, item) => sum + item.amount));
  }
}

class PendingSync {
  PendingSync({
    required this.id,
    required this.kind,
    required this.deduplicationKey,
    required Map<String, Object?> requestBody,
    required this.createdAt,
  }) : requestBody = UnmodifiableMapView(Map.of(requestBody));

  final String id;
  final PendingSyncKind kind;
  final String deduplicationKey;
  final Map<String, Object?> requestBody;
  final DateTime createdAt;

  String get uniqueKey => '${kind.name}|$deduplicationKey';
}

/// Recoverable session state. All location and activity-derived fields stay in
/// the encrypted tracking envelope when persisted.
class TrackingStateSnapshot {
  TrackingStateSnapshot({
    required this.sessionId,
    required this.territoryProgress,
    required this.journeyStageId,
    required this.journeyProgress,
    required this.dailyStepTotalDate,
    required this.dailyStepTotal,
    this.acceptedGpsDistanceMeters = 0,
    this.distanceAnchor,
    this.latestValidLocation,
    Iterable<String> discoveredTerritoryCells = const [],
    Iterable<String> processedLocationKeys = const [],
    Iterable<String> completedJourneyStageIds = const [],
    Map<String, int> dailyStepTotals = const {},
    Iterable<String> recordedExerciseIds = const [],
    this.healthConnectSyncedStepTotal = 0,
  })  : assert(acceptedGpsDistanceMeters >= 0),
        assert(healthConnectSyncedStepTotal >= 0),
        discoveredTerritoryCells = Set.unmodifiable(discoveredTerritoryCells),
        processedLocationKeys = Set.unmodifiable(processedLocationKeys),
        completedJourneyStageIds = Set.unmodifiable(completedJourneyStageIds),
        dailyStepTotals = UnmodifiableMapView(Map.of(dailyStepTotals)),
        recordedExerciseIds = Set.unmodifiable(recordedExerciseIds);

  final String sessionId;
  final String territoryProgress;
  final String journeyStageId;
  final int journeyProgress;

  /// Monotonic whole-meter total of accepted GPS movement. This is separate
  /// from journey progress, which can include non-GPS awards and reset.
  final int acceptedGpsDistanceMeters;
  final ValidLocationSample? distanceAnchor;
  final ValidLocationSample? latestValidLocation;
  final Set<String> discoveredTerritoryCells;
  final Set<String> processedLocationKeys;
  final Set<String> completedJourneyStageIds;
  final Map<String, int> dailyStepTotals;
  final DateTime dailyStepTotalDate;
  final int dailyStepTotal;
  final Set<String> recordedExerciseIds;

  /// Highest Health Connect aggregate already credited for this session.
  /// It remains encrypted in the local tracking envelope.
  final int healthConnectSyncedStepTotal;

  TrackingStateSnapshot copyWith({
    String? territoryProgress,
    String? journeyStageId,
    int? journeyProgress,
    int? acceptedGpsDistanceMeters,
    ValidLocationSample? distanceAnchor,
    bool clearDistanceAnchor = false,
    ValidLocationSample? latestValidLocation,
    bool clearLatestValidLocation = false,
    Iterable<String>? discoveredTerritoryCells,
    Iterable<String>? processedLocationKeys,
    Iterable<String>? completedJourneyStageIds,
    Map<String, int>? dailyStepTotals,
    DateTime? dailyStepTotalDate,
    int? dailyStepTotal,
    Iterable<String>? recordedExerciseIds,
    int? healthConnectSyncedStepTotal,
  }) {
    if (acceptedGpsDistanceMeters != null &&
        acceptedGpsDistanceMeters < this.acceptedGpsDistanceMeters) {
      throw ArgumentError.value(
        acceptedGpsDistanceMeters,
        'acceptedGpsDistanceMeters',
        'Accepted GPS distance cannot decrease.',
      );
    }
    return TrackingStateSnapshot(
      sessionId: sessionId,
      territoryProgress: territoryProgress ?? this.territoryProgress,
      journeyStageId: journeyStageId ?? this.journeyStageId,
      journeyProgress: journeyProgress ?? this.journeyProgress,
      acceptedGpsDistanceMeters:
          acceptedGpsDistanceMeters ?? this.acceptedGpsDistanceMeters,
      distanceAnchor:
          clearDistanceAnchor ? null : distanceAnchor ?? this.distanceAnchor,
      latestValidLocation: clearLatestValidLocation
          ? null
          : latestValidLocation ?? this.latestValidLocation,
      discoveredTerritoryCells:
          discoveredTerritoryCells ?? this.discoveredTerritoryCells,
      processedLocationKeys:
          processedLocationKeys ?? this.processedLocationKeys,
      completedJourneyStageIds:
          completedJourneyStageIds ?? this.completedJourneyStageIds,
      dailyStepTotals: dailyStepTotals ?? this.dailyStepTotals,
      dailyStepTotalDate: dailyStepTotalDate ?? this.dailyStepTotalDate,
      dailyStepTotal: dailyStepTotal ?? this.dailyStepTotal,
      recordedExerciseIds: recordedExerciseIds ?? this.recordedExerciseIds,
      healthConnectSyncedStepTotal:
          healthConnectSyncedStepTotal ?? this.healthConnectSyncedStepTotal,
    );
  }
}

DateTime localCalendarDate(DateTime value) =>
    DateTime(value.year, value.month, value.day);

String localDateKeyFor(DateTime value) {
  final date = localCalendarDate(value);
  return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

class GameSnapshot {
  GameSnapshot({
    Iterable<ScarabTransaction> transactions = const [],
    Iterable<RewardCatalogItemOwnership> rewardOwnerships = const [],
    Iterable<PendingSync> pendingSync = const [],
    Iterable<ExplorationSession> sessions = const [],
    Iterable<HeartWeight> heartWeights = const [],
    Iterable<AnubisJudgment> judgments = const [],
    Iterable<PrivacyAuditRecord> privacyAuditRecords = const [],
    Iterable<ClosedCaseMetadata> closedCaseMetadata = const [],
    this.consentRecord,
    this.trackingState,
    this.activeCase,
    this.caseGenerationCacheEntry,
  })  : transactions = List.unmodifiable(transactions),
        rewardOwnerships = List.unmodifiable(rewardOwnerships),
        sessions = List.unmodifiable(sessions),
        heartWeights = List.unmodifiable(heartWeights),
        judgments = List.unmodifiable(judgments),
        privacyAuditRecords = List.unmodifiable(privacyAuditRecords),
        closedCaseMetadata = List.unmodifiable(closedCaseMetadata),
        pendingSync = UnmodifiableMapView({
          for (final item in pendingSync) item.uniqueKey: item,
        });

  final List<ScarabTransaction> transactions;
  final List<RewardCatalogItemOwnership> rewardOwnerships;
  final Map<String, PendingSync> pendingSync;
  final List<ExplorationSession> sessions;
  final List<HeartWeight> heartWeights;
  final List<AnubisJudgment> judgments;
  final List<PrivacyAuditRecord> privacyAuditRecords;

  /// Non-sensitive metadata retained for bounded case personalization.
  final List<ClosedCaseMetadata> closedCaseMetadata;
  final ConsentRecord? consentRecord;
  final TrackingStateSnapshot? trackingState;

  /// The optional local investigation that is currently in progress.
  final ActiveCase? activeCase;

  /// The optional accepted case offer or safe fallback cache.
  final CaseGenerationCacheEntry? caseGenerationCacheEntry;

  ExplorationSession? get activeSession {
    for (final session in sessions) {
      if (session.status == SessionStatus.active) {
        return session;
      }
    }
    return null;
  }

  ScarabBalance get scarabBalance =>
      ScarabBalance.fromTransactions(transactions);

  Set<String> get judgedHeartWeightDateKeys => Set.unmodifiable({
        for (final judgment in judgments)
          for (final date in judgment.triggerDates) localDateKeyFor(date),
      });

  List<HeartWeight> get unjudgedHeartWeights => List.unmodifiable(
        heartWeights
            .where((weight) =>
                !judgedHeartWeightDateKeys.contains(weight.localDateKey))
            .toList()
          ..sort(
              (first, second) => first.localDate.compareTo(second.localDate)),
      );

  int get heartWeightCount => unjudgedHeartWeights.length;

  AnubisJudgment? get latestJudgment {
    if (judgments.isEmpty) return null;
    return judgments.reduce(
      (latest, candidate) =>
          candidate.issuedAt.isAfter(latest.issuedAt) ? candidate : latest,
    );
  }

  GameSnapshot copyWith({
    Iterable<ScarabTransaction>? transactions,
    Iterable<RewardCatalogItemOwnership>? rewardOwnerships,
    Iterable<PendingSync>? pendingSync,
    Iterable<ExplorationSession>? sessions,
    Iterable<HeartWeight>? heartWeights,
    Iterable<AnubisJudgment>? judgments,
    Iterable<PrivacyAuditRecord>? privacyAuditRecords,
    Iterable<ClosedCaseMetadata>? closedCaseMetadata,
    ConsentRecord? consentRecord,
    bool clearConsentRecord = false,
    TrackingStateSnapshot? trackingState,
    bool clearTrackingState = false,
    ActiveCase? activeCase,
    bool clearActiveCase = false,
    CaseGenerationCacheEntry? caseGenerationCacheEntry,
    bool clearCaseGenerationCacheEntry = false,
  }) {
    return GameSnapshot(
      transactions: transactions ?? this.transactions,
      rewardOwnerships: rewardOwnerships ?? this.rewardOwnerships,
      pendingSync: pendingSync ?? this.pendingSync.values,
      sessions: sessions ?? this.sessions,
      heartWeights: heartWeights ?? this.heartWeights,
      judgments: judgments ?? this.judgments,
      privacyAuditRecords: privacyAuditRecords ?? this.privacyAuditRecords,
      closedCaseMetadata: closedCaseMetadata ?? this.closedCaseMetadata,
      consentRecord:
          clearConsentRecord ? null : consentRecord ?? this.consentRecord,
      trackingState:
          clearTrackingState ? null : trackingState ?? this.trackingState,
      activeCase: clearActiveCase ? null : activeCase ?? this.activeCase,
      caseGenerationCacheEntry: clearCaseGenerationCacheEntry
          ? null
          : caseGenerationCacheEntry ?? this.caseGenerationCacheEntry,
    );
  }
}

/// Categories of sensitive data that may be selected for a privacy operation.
enum SensitiveDataCategory {
  preciseLocationSamples,
  activityReadings,
  directIdentityData,
}

/// A stable local pointer to one sensitive record. The pointer contains no raw
/// payload and is therefore safe to use in selection and deletion requests.
class SensitiveDataRecordReference {
  const SensitiveDataRecordReference({
    required this.category,
    required this.id,
  });

  final SensitiveDataCategory category;
  final String id;

  @override
  bool operator ==(Object other) =>
      other is SensitiveDataRecordReference &&
      category == other.category &&
      id == other.id;

  @override
  int get hashCode => Object.hash(category, id);
}

/// A locally stored sensitive record released only by an explicit
/// [SensitiveDataShareConfirmation]. The payload never belongs in audit data.
class SensitiveDataRecord {
  SensitiveDataRecord({
    required this.reference,
    required Map<String, Object?> data,
  }) : data = UnmodifiableMapView(Map.of(data));

  final SensitiveDataRecordReference reference;
  final Map<String, Object?> data;
}

enum PrivacyAuditEventType {
  sharingConfirmed,
  sharingDeclined,
  localDeletionCompleted,
}

/// A payload-free local audit record for a privacy operation.
class PrivacyAuditRecord {
  PrivacyAuditRecord({
    required this.id,
    required this.eventType,
    required Iterable<SensitiveDataCategory> categories,
    this.recipient,
    this.purpose,
    required this.completedAt,
  }) : categories = Set.unmodifiable(categories) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'An audit record id is required.');
    }
  }

  final String id;
  final PrivacyAuditEventType eventType;
  final Set<SensitiveDataCategory> categories;
  final String? recipient;
  final String? purpose;
  final DateTime completedAt;
}
