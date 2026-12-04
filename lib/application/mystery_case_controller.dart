import 'dart:convert';

import 'package:uuid/uuid.dart';

import '../data/game_store.dart';
import '../domain/game_types.dart';
import '../domain/mystery_case.dart';
import 'case_gateway_port.dart';
import 'scarab_ledger.dart';

/// Whether a case offer is a validated case file or the safe unavailable view.
enum MysteryCaseAvailability { available, unavailable }

/// Player-visible fields for an accepted case without solution data.
class MysteryCaseSummaryPresentation {
  const MysteryCaseSummaryPresentation({
    required this.caseId,
    required this.source,
    required this.category,
    required this.difficulty,
    required this.durationMinutes,
  });

  factory MysteryCaseSummaryPresentation.fromCase(MysteryCase caseFile) =>
      MysteryCaseSummaryPresentation(
        caseId: caseFile.id,
        source: caseFile.source,
        category: caseFile.category,
        difficulty: caseFile.difficulty,
        durationMinutes: caseFile.durationMinutes,
      );

  final String caseId;
  final CaseSource source;
  final CaseCategory category;
  final CaseDifficulty difficulty;
  final int durationMinutes;
}

/// A player-safe projection of an offered case.
///
/// Rejected gateway payloads, final resolution data, and theory correctness
/// are intentionally not retained here.
class MysteryCaseOfferPresentation {
  const MysteryCaseOfferPresentation._({
    required this.availability,
    required this.caseSummary,
  });

  factory MysteryCaseOfferPresentation.offered(MysteryCase caseFile) =>
      MysteryCaseOfferPresentation._(
        availability: MysteryCaseAvailability.available,
        caseSummary: MysteryCaseSummaryPresentation.fromCase(caseFile),
      );

  factory MysteryCaseOfferPresentation.fallback() =>
      const MysteryCaseOfferPresentation._(
        availability: MysteryCaseAvailability.unavailable,
        caseSummary: null,
      );

  factory MysteryCaseOfferPresentation.fromCache(
    CaseGenerationCacheEntry? entry,
  ) {
    final offered = entry?.offeredCase;
    return offered == null
        ? MysteryCaseOfferPresentation.fallback()
        : MysteryCaseOfferPresentation.offered(offered);
  }

  final MysteryCaseAvailability availability;
  final MysteryCaseSummaryPresentation? caseSummary;

  bool get isFallback => availability == MysteryCaseAvailability.unavailable;
}

/// A safe, ordered clue state for an active investigation.
///
/// It deliberately contains neither distance values nor routing, reward, or
/// solution data. Evidence becomes visible only after its clue is completed.
class MysteryCaseCluePresentation {
  const MysteryCaseCluePresentation({
    required this.stepId,
    required this.ordinal,
    required this.instruction,
    required this.availability,
    this.evidence,
  });

  final String stepId;
  final int ordinal;
  final String instruction;
  final CaseStepAvailability availability;
  final EvidenceItem? evidence;
}

/// Player-safe state for a locally active case.
class ActiveMysteryCasePresentation {
  ActiveMysteryCasePresentation._({
    required this.caseSummary,
    required Iterable<MysteryCaseCluePresentation> clues,
    required Iterable<TheoryChoice> theoryChoices,
    required this.caseProgressXp,
  })  : clues = List.unmodifiable(clues),
        theoryChoices = List.unmodifiable(theoryChoices);

  factory ActiveMysteryCasePresentation.fromActiveCase(
    ActiveCase activeCase, {
    CaseDistanceObservation? distance,
  }) {
    const reducer = MysteryCaseReducer();
    final clues = [
      for (final step in activeCase.caseFile.discoverySteps)
        MysteryCaseCluePresentation(
          stepId: step.id,
          ordinal: step.ordinal,
          instruction: step.instruction,
          availability: distance == null
              ? (activeCase.completedStepIds.contains(step.id)
                  ? CaseStepAvailability.completed
                  : step.requiresTrackedDistance
                      ? CaseStepAvailability.unavailable
                      : CaseStepAvailability.available)
              : reducer.availabilityFor(
                  activeCase: activeCase,
                  step: step,
                  distance: distance,
                ),
          evidence: activeCase.completedStepIds.contains(step.id)
              ? step.evidence
              : null,
        ),
    ]..sort((left, right) => left.ordinal.compareTo(right.ordinal));
    final allEvidence = activeCase.caseFile.discoverySteps
        .every((step) => activeCase.evidenceIds.contains(step.evidence.id));
    return ActiveMysteryCasePresentation._(
      caseSummary: MysteryCaseSummaryPresentation.fromCase(activeCase.caseFile),
      clues: clues,
      theoryChoices: allEvidence ? activeCase.caseFile.theoryChoices : const [],
      caseProgressXp: activeCase.progressXp,
    );
  }

  final MysteryCaseSummaryPresentation caseSummary;
  final List<MysteryCaseCluePresentation> clues;
  final List<TheoryChoice> theoryChoices;
  final CaseProgressXp caseProgressXp;
}

/// Player-safe current case state. It contains only locally accepted case data.
class MysteryCasePresentation {
  const MysteryCasePresentation({
    required this.offer,
    required this.activeCase,
  });

  factory MysteryCasePresentation.empty() => MysteryCasePresentation(
        offer: MysteryCaseOfferPresentation.fallback(),
        activeCase: null,
      );

  factory MysteryCasePresentation.fromState({
    required MysteryCaseOfferPresentation offer,
    required ActiveCase? activeCase,
    CaseDistanceObservation? clueDistance,
  }) =>
      MysteryCasePresentation(
        offer: offer,
        activeCase: activeCase == null
            ? null
            : ActiveMysteryCasePresentation.fromActiveCase(
                activeCase,
                distance: clueDistance,
              ),
      );

  final MysteryCaseOfferPresentation offer;
  final ActiveMysteryCasePresentation? activeCase;

  bool get hasActiveCase => activeCase != null;
}

/// Player-safe result of fetching a new mystery-case offer.
class MysteryCaseRequestResult {
  const MysteryCaseRequestResult({required this.presentation});

  final MysteryCasePresentation presentation;

  bool get accepted => presentation.offer.caseSummary != null;
}

/// Stable, presentation-safe outcomes for case commands.
enum MysteryCaseCommandOutcome {
  started,
  activeCaseExists,
  noActiveCase,
  stepCompleted,
  unknownStep,
  stepAlreadyCompleted,
  stepUnavailable,
  theoryUnavailable,
  unknownTheory,
  theorySelected,
  incorrectTheory,
  resolved,
  abandoned,
}

/// A resolved case item safe to display in the player archive.
class MysteryCaseArchiveItemPresentation {
  MysteryCaseArchiveItemPresentation._({
    required this.caseSummary,
    required this.finalResolution,
    required Iterable<CaseXpAward> xpAwards,
    required Iterable<CaseScarabRewardReceipt> scarabRewardReceipts,
    required this.resolvedAt,
  })  : caseProgressXp = CaseProgressXp.fromAwards(xpAwards),
        recordedScarabRewards = List.unmodifiable([
          for (final receipt in scarabRewardReceipts) receipt.amount,
        ]);

  factory MysteryCaseArchiveItemPresentation.fromResolvedCase(
    ResolvedCaseFile resolvedCase,
  ) =>
      MysteryCaseArchiveItemPresentation._(
        caseSummary: MysteryCaseSummaryPresentation.fromCase(
          resolvedCase.caseFile,
        ),
        finalResolution: resolvedCase.finalResolution,
        xpAwards: resolvedCase.xpAwards,
        scarabRewardReceipts: resolvedCase.scarabRewardReceipts,
        resolvedAt: resolvedCase.resolvedAt,
      );

  final MysteryCaseSummaryPresentation caseSummary;
  final FinalResolution finalResolution;
  final CaseProgressXp caseProgressXp;
  final List<int> recordedScarabRewards;
  final DateTime resolvedAt;
}

/// The safe result from a local case lifecycle command.
///
/// The result never exposes rejected candidates, exception text, provider
/// implementation details, or solution-only fields.
class MysteryCaseCommandResult {
  const MysteryCaseCommandResult({
    required this.outcome,
    required this.presentation,
    this.resolvedCase,
  });

  final MysteryCaseCommandOutcome outcome;
  final MysteryCasePresentation presentation;
  final MysteryCaseArchiveItemPresentation? resolvedCase;

  CaseProgressXp? get caseProgressXp =>
      resolvedCase?.caseProgressXp ?? presentation.activeCase?.caseProgressXp;
}

/// Player-safe, archive-ready case-file projection.
class MysteryCaseArchivePresentation {
  MysteryCaseArchivePresentation(Iterable<ResolvedCaseFile> caseFiles)
      : caseFiles = List.unmodifiable([
          for (final caseFile in caseFiles)
            MysteryCaseArchiveItemPresentation.fromResolvedCase(caseFile),
        ]);

  final List<MysteryCaseArchiveItemPresentation> caseFiles;
}

/// Coordinates case generation and local mystery-case lifecycle decisions.
///
/// This task establishes the case-specific public boundary and read/validation
/// flow. Mutable lifecycle commands intentionally use only the reducer and a
/// fresh persisted read to create a typed result. Task 17.2 will place those
/// same command decisions and associated writes in one store transaction.
class MysteryCaseController {
  MysteryCaseController({
    required CaseGatewayPort gateway,
    required GameStore store,
    MysteryCaseReducer reducer = const MysteryCaseReducer(),
    CaseRequestEncoder requestEncoder = const CaseRequestEncoder(),
    DateTime Function()? now,
    String Function()? caseIdGenerator,
    String Function()? pendingSyncIdGenerator,
    String Function()? transactionIdGenerator,
    this.requestDeadline = defaultRequestDeadline,
  })  : _gateway = gateway,
        _store = store,
        _reducer = reducer,
        _requestEncoder = requestEncoder,
        _now = now ?? DateTime.now,
        _caseIdGenerator = caseIdGenerator ?? const Uuid().v4,
        _pendingSyncIdGenerator = pendingSyncIdGenerator ?? const Uuid().v4,
        _transactionIdGenerator = transactionIdGenerator ?? const Uuid().v4;

  static const defaultRequestDeadline = Duration(seconds: 15);
  static const _currentCaseOfferId = 'current-mystery-case-offer';

  final CaseGatewayPort _gateway;
  final GameStore _store;
  final MysteryCaseReducer _reducer;
  final CaseRequestEncoder _requestEncoder;
  final DateTime Function() _now;
  final String Function() _caseIdGenerator;
  final String Function() _pendingSyncIdGenerator;
  final String Function() _transactionIdGenerator;
  final Duration requestDeadline;

  /// Requests and independently validates a case candidate.
  ///
  /// Offline, timeout, callable-error, and validation-rejection outcomes save
  /// one fallback and one canonical safe retry request. An active case stays
  /// locally playable and prevents an unnecessary new-case gateway call.
  Future<MysteryCaseRequestResult> request(
    CaseGenerationContext context, {
    required bool networkAvailable,
  }) async {
    final initialSnapshot = await _store.readSnapshot();
    if (initialSnapshot.activeCase != null) {
      return _requestResultFromSnapshot(initialSnapshot);
    }

    final requestBody = _requestEncoder.encode(context);
    if (!networkAvailable) {
      return _saveOrRetainFallbackAndPending(requestBody);
    }

    try {
      final candidate = await _gateway
          .generateMysteryCase(context, timeout: requestDeadline)
          .timeout(requestDeadline);
      final caseFile = const CasePayloadValidator()
          .validateCandidate(candidate, caseId: _caseIdGenerator())
          .caseFile;
      if (caseFile == null) {
        return _saveOrRetainFallbackAndPending(requestBody);
      }

      final pendingKey = _pendingKey(requestBody);
      await _store.writeTxn((transaction) async {
        await transaction.saveCaseGenerationCacheEntry(
          CaseGenerationCacheEntry.offered(
            id: _currentCaseOfferId,
            offeredCase: caseFile,
          ),
        );
        final pending =
            (await transaction.readSnapshot()).pendingSync[pendingKey];
        if (pending != null) await transaction.completePendingSync(pending);
      });
      return _requestResultFromSnapshot(await _store.readSnapshot());
    } on Object {
      return _saveOrRetainFallbackAndPending(requestBody);
    }
  }

  Future<MysteryCaseRequestResult> _saveOrRetainFallbackAndPending(
    Map<String, Object> requestBody,
  ) async {
    await _store.writeTxn((transaction) async {
      final cached = await transaction.readCaseGenerationCacheEntry();
      if (cached?.isFallback != true ||
          cached!.syncState != CaseCacheSyncState.pending) {
        await transaction.saveCaseGenerationCacheEntry(
          CaseGenerationCacheEntry.fallback(id: _currentCaseOfferId),
        );
      }
      await transaction.enqueuePendingSyncOnce(PendingSync(
        id: _pendingSyncIdGenerator(),
        kind: PendingSyncKind.mysteryCase,
        deduplicationKey: _canonicalRequestBody(requestBody),
        requestBody: requestBody,
        createdAt: _now().toUtc(),
      ));
    });
    return _requestResultFromSnapshot(await _store.readSnapshot());
  }

  MysteryCaseRequestResult _requestResultFromSnapshot(GameSnapshot snapshot) =>
      MysteryCaseRequestResult(
        presentation: MysteryCasePresentation.fromState(
          offer: MysteryCaseOfferPresentation.fromCache(
            snapshot.caseGenerationCacheEntry,
          ),
          activeCase: snapshot.activeCase,
          clueDistance: _clueDistance(snapshot),
        ),
      );

  String _pendingKey(Map<String, Object> requestBody) =>
      '${PendingSyncKind.mysteryCase.name}|${_canonicalRequestBody(requestBody)}';

  /// [CaseRequestEncoder] orders all dynamic map members before this stable
  /// JSON serialization. The string is both the deduplication identity and
  /// the exact body retained in encrypted pending storage.
  String _canonicalRequestBody(Map<String, Object> requestBody) =>
      jsonEncode(requestBody);

  /// Restores the separate offer and active-investigation state.
  Future<MysteryCasePresentation> restore() async {
    final snapshot = await _store.readSnapshot();
    return MysteryCasePresentation.fromState(
      offer: MysteryCaseOfferPresentation.fromCache(
        snapshot.caseGenerationCacheEntry,
      ),
      activeCase: snapshot.activeCase,
      clueDistance: _clueDistance(snapshot),
    );
  }

  /// Starts an accepted case using the latest transactional state.
  Future<MysteryCaseCommandResult> start(MysteryCase caseFile) =>
      _store.writeTxn((transaction) async {
        final trackingState = await transaction.readTrackingState();
        final transition = _reducer.start(
          activeCase: await transaction.readActiveCase(),
          caseFile: caseFile,
          acceptedDistanceMeters: trackingState?.acceptedGpsDistanceMeters ?? 0,
          startedAt: _now().toUtc(),
        );
        if (transition.outcome == MysteryCaseTransitionOutcome.started) {
          await transaction.saveActiveCase(transition.activeCase!);
        }
        return _resultFor(transition);
      });

  /// Investigates a step using the current transactional movement eligibility.
  Future<MysteryCaseCommandResult> investigate(String stepId) =>
      _store.writeTxn((transaction) async {
        final activeCase = await transaction.readActiveCase();
        final trackingState = await transaction.readTrackingState();
        final snapshot = await transaction.readSnapshot();
        final completedAt = _now().toUtc();
        final transition = _reducer.investigate(
          activeCase: activeCase,
          stepId: stepId,
          distance: CaseDistanceObservation(
            hasActiveExplorationSession: snapshot.activeSession != null,
            acceptedDistanceMeters:
                trackingState?.acceptedGpsDistanceMeters ?? 0,
          ),
          completedAt: completedAt,
        );
        if (transition.outcome == MysteryCaseTransitionOutcome.stepCompleted) {
          await transaction.saveActiveCase(transition.activeCase!);
          final reward = transition.scarabReward;
          if (reward != null) {
            await appendScarabRewardWithinTransaction(
              transaction: transaction,
              amount: reward.amount,
              reason: 'Mystery case clue reward',
              idempotencyKey: reward.idempotencyKey,
              completedAt: completedAt,
              transactionIdFactory: _transactionIdGenerator,
            );
          }
        }
        return _resultFor(transition);
      });

  /// Persists an available theory selection using the latest active case.
  Future<MysteryCaseCommandResult> selectTheory(String theoryChoiceId) =>
      _store.writeTxn((transaction) async {
        final transition = _reducer.selectTheory(
          activeCase: await transaction.readActiveCase(),
          theoryChoiceId: theoryChoiceId,
        );
        if (transition.outcome == MysteryCaseTransitionOutcome.theorySelected) {
          await transaction.saveActiveCase(transition.activeCase!);
        }
        return _resultFor(transition);
      });

  /// Resolves a case and commits its archive, rewards, and closure together.
  Future<MysteryCaseCommandResult> resolve(String theoryChoiceId) =>
      _store.writeTxn((transaction) async {
        final activeCase = await transaction.readActiveCase();
        final resolvedAt = _now().toUtc();
        final transition = _reducer.resolve(
          activeCase: activeCase,
          theoryChoiceId: theoryChoiceId,
          resolvedAt: resolvedAt,
        );
        if (transition.outcome == MysteryCaseTransitionOutcome.resolved) {
          final reward = transition.scarabReward;
          if (reward != null) {
            await appendScarabRewardWithinTransaction(
              transaction: transaction,
              amount: reward.amount,
              reason: 'Mystery case completion reward',
              idempotencyKey: reward.idempotencyKey,
              completedAt: resolvedAt,
              transactionIdFactory: _transactionIdGenerator,
            );
          }
          final resolvedCase = transition.resolvedCase!;
          if (!await transaction.saveResolvedCaseFileIfNew(resolvedCase)) {
            throw StateError('Mystery case archive changed during resolution.');
          }
          await transaction.appendClosedCaseMetadata(ClosedCaseMetadata(
            source: activeCase!.caseFile.source,
            category: activeCase.caseFile.category,
            difficulty: activeCase.caseFile.difficulty,
            closureKind: CaseClosureKind.resolved,
            closedAt: resolvedAt,
          ));
          await transaction.clearActiveCase();
        }
        return _resultFor(transition);
      });

  /// Abandons a case without issuing resolution rewards or an archive record.
  Future<MysteryCaseCommandResult> abandon() =>
      _store.writeTxn((transaction) async {
        final activeCase = await transaction.readActiveCase();
        final transition = _reducer.abandon(activeCase: activeCase);
        if (transition.outcome == MysteryCaseTransitionOutcome.abandoned) {
          await transaction.appendClosedCaseMetadata(ClosedCaseMetadata(
            source: activeCase!.caseFile.source,
            category: activeCase.caseFile.category,
            difficulty: activeCase.caseFile.difficulty,
            closureKind: CaseClosureKind.abandoned,
            closedAt: _now().toUtc(),
          ));
          await transaction.clearActiveCase();
        }
        return _resultFor(transition);
      });

  /// Reads only locally resolved, archive-ready case files.
  Future<MysteryCaseArchivePresentation> readArchive() async =>
      MysteryCaseArchivePresentation(await _store.readResolvedCaseFiles());

  /// Converts locally committed movement state into the bounded clue gate
  /// needed by the presentation projection. No movement data leaves here.
  CaseDistanceObservation _clueDistance(GameSnapshot snapshot) =>
      CaseDistanceObservation(
        hasActiveExplorationSession: snapshot.activeSession != null,
        acceptedDistanceMeters:
            snapshot.trackingState?.acceptedGpsDistanceMeters ?? 0,
      );

  MysteryCaseCommandResult _resultFor(MysteryCaseTransition transition) =>
      MysteryCaseCommandResult(
        outcome: MysteryCaseCommandOutcome.values.byName(
          transition.outcome.name,
        ),
        presentation: MysteryCasePresentation.fromState(
          offer: MysteryCaseOfferPresentation.fallback(),
          activeCase: transition.activeCase,
        ),
        resolvedCase: transition.resolvedCase == null
            ? null
            : MysteryCaseArchiveItemPresentation.fromResolvedCase(
                transition.resolvedCase!,
              ),
      );
}
