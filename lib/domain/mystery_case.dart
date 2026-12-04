import 'quest_generation.dart';

/// The divine office that issued a mystery case.
enum CaseSource {
  anubisLostSoulInvestigation,
  thothKnowledgeMystery,
  raOrderExplorationGame,
  setChaosMisdirectionCase,
}

/// A bounded, non-identifying category token supplied by the case contract.
class CaseCategory {
  CaseCategory(String value) : value = value.trim() {
    if (!RegExp(r'^[a-z][a-z0-9-]{0,63}$').hasMatch(this.value)) {
      throw ArgumentError.value(
        value,
        'value',
        'A case category must be a lowercase token of at most 64 characters.',
      );
    }
  }

  final String value;
}

/// The bounded local difficulty level for a mystery case.
class CaseDifficulty {
  CaseDifficulty(this.value) {
    if (value < 1 || value > 3) {
      throw ArgumentError.value(
        value,
        'value',
        'Difficulty must be from 1 to 3.',
      );
    }
  }

  final int value;

  factory CaseDifficulty.validated(int value) => CaseDifficulty(value);
}

/// The outcome recorded in local metadata after a case closes.
enum CaseClosureKind { resolved, abandoned }

/// Minimal non-sensitive local metadata used to make a bounded case profile.
///
/// [closedAt] is used only to select recent records. It is never emitted by
/// [PersonalizationProfile] or [CaseRequestEncoder].
class ClosedCaseMetadata {
  ClosedCaseMetadata({
    required this.source,
    required this.category,
    required this.difficulty,
    required this.closureKind,
    required this.closedAt,
  });

  final CaseSource source;
  final CaseCategory category;
  final CaseDifficulty difficulty;
  final CaseClosureKind closureKind;
  final DateTime closedAt;
}

/// A bounded aggregate of closed-case metadata permitted in case generation.
class PersonalizationProfile {
  PersonalizationProfile({
    required Map<CaseSource, int> sourceCounts,
    required Map<String, int> categoryCounts,
    required this.difficulty,
    required this.resolvedCount,
    required this.abandonedCount,
  })  : sourceCounts = Map.unmodifiable(sourceCounts),
        categoryCounts = Map.unmodifiable(categoryCounts) {
    if (sourceCounts.length != CaseSource.values.length ||
        !sourceCounts.keys.toSet().containsAll(CaseSource.values)) {
      throw ArgumentError.value(
        sourceCounts,
        'sourceCounts',
        'A count is required for every case source.',
      );
    }
    for (final count in sourceCounts.values) {
      _requireBoundedCount(count, maximum: 10, name: 'sourceCounts');
    }
    for (final entry in categoryCounts.entries) {
      CaseCategory(entry.key);
      _requireBoundedCount(entry.value, maximum: 10, name: 'categoryCounts');
    }
    _requireBoundedCount(resolvedCount, maximum: 20, name: 'resolvedCount');
    _requireBoundedCount(abandonedCount, maximum: 20, name: 'abandonedCount');
    if (resolvedCount + abandonedCount > 20) {
      throw ArgumentError.value(
        resolvedCount + abandonedCount,
        'resolvedCount and abandonedCount',
        'Closure counts cannot exceed the 20-record window.',
      );
    }
  }

  /// Builds a profile from metadata only. The newest ten records determine
  /// source/category counts; the newest twenty determine closure counts.
  factory PersonalizationProfile.fromClosedCases({
    required Iterable<ClosedCaseMetadata> closedCases,
    required Iterable<CaseCategory> configuredCategories,
    required CaseDifficulty difficulty,
  }) {
    final categories = <String>{};
    for (final category in configuredCategories) {
      if (!categories.add(category.value)) {
        throw ArgumentError.value(
          configuredCategories,
          'configuredCategories',
          'Configured categories must be unique.',
        );
      }
    }
    final newestFirst = closedCases.toList()
      ..sort((first, second) => second.closedAt.compareTo(first.closedAt));
    final recentTen = newestFirst.take(10);
    final sourceCounts = <CaseSource, int>{
      for (final source in CaseSource.values) source: 0,
    };
    final categoryCounts = <String, int>{
      for (final category in categories) category: 0,
    };
    for (final closedCase in recentTen) {
      sourceCounts[closedCase.source] = sourceCounts[closedCase.source]! + 1;
      if (categoryCounts.containsKey(closedCase.category.value)) {
        categoryCounts[closedCase.category.value] =
            categoryCounts[closedCase.category.value]! + 1;
      }
    }
    var resolvedCount = 0;
    var abandonedCount = 0;
    for (final closedCase in newestFirst.take(20)) {
      if (closedCase.closureKind == CaseClosureKind.resolved) {
        resolvedCount++;
      } else {
        abandonedCount++;
      }
    }
    return PersonalizationProfile(
      sourceCounts: sourceCounts,
      categoryCounts: categoryCounts,
      difficulty: difficulty,
      resolvedCount: resolvedCount,
      abandonedCount: abandonedCount,
    );
  }

  final Map<CaseSource, int> sourceCounts;
  final Map<String, int> categoryCounts;
  final CaseDifficulty difficulty;
  final int resolvedCount;
  final int abandonedCount;
}

/// The only data the case gateway may receive for case generation.
class CaseGenerationContext {
  const CaseGenerationContext({
    required this.questContext,
    required this.personalization,
  });

  final QuestContext questContext;
  final PersonalizationProfile personalization;
}

/// Serializes [CaseGenerationContext] through the fixed case request schema.
class CaseRequestEncoder {
  const CaseRequestEncoder();

  Map<String, Object> encode(CaseGenerationContext context) {
    final quest = context.questContext;
    // Revalidate the opaque persisted representation at this boundary.
    GeneralizedLocationContext.fromStoredCellId(
        quest.generalizedLocation.cellId);
    if (quest.journeyStageId.isEmpty || quest.journeyStageId.length > 128) {
      throw ArgumentError.value(quest.journeyStageId, 'journeyStageId');
    }
    if (quest.journeyProgress < 0) {
      throw ArgumentError.value(quest.journeyProgress, 'journeyProgress');
    }
    final profile = context.personalization;
    final sourceCounts = <String, Object>{
      for (final source in CaseSource.values)
        source.name: profile.sourceCounts[source]!,
    };
    final categoryNames = profile.categoryCounts.keys.toList()..sort();
    final categoryCounts = <String, Object>{
      for (final categoryName in categoryNames)
        categoryName: profile.categoryCounts[categoryName]!,
    };
    return Map.unmodifiable({
      'generalizedLocationCell': quest.generalizedLocation.cellId,
      'journeyStageId': quest.journeyStageId,
      'journeyProgress': quest.journeyProgress,
      'personalization': Map.unmodifiable({
        'sourceCounts': Map.unmodifiable(sourceCounts),
        'categoryCounts': Map.unmodifiable(categoryCounts),
        'difficulty': profile.difficulty.value,
        'resolvedCount': profile.resolvedCount,
        'abandonedCount': profile.abandonedCount,
      }),
    });
  }
}

/// The only XP amounts available to a case investigation.
enum CaseXpTier {
  smallClue(50),
  mediumClue(100),
  majorDiscovery(250),
  caseCompletion(500);

  const CaseXpTier(this.xpAmount);

  final int xpAmount;
}

/// Immutable evidence recovered by investigating a discovery step.
class EvidenceItem {
  EvidenceItem({required String id, required String fact})
      : id = _requireIdentifier(id, 'id'),
        fact = _requireText(fact, 'fact', maximumLength: 1000);

  final String id;
  final String fact;
}

/// An ordered, player-facing investigation action.
class DiscoveryStep {
  DiscoveryStep({
    required String id,
    required this.ordinal,
    required String instruction,
    required this.evidence,
    required this.xpTier,
    required this.scarabReward,
    this.trackedDistanceThresholdMeters,
  })  : id = _requireIdentifier(id, 'id'),
        instruction = _requireText(
          instruction,
          'instruction',
          maximumLength: 1000,
        ) {
    if (ordinal < 1) {
      throw ArgumentError.value(
          ordinal, 'ordinal', 'Ordinal must be positive.');
    }
    _requireScarabAmount(scarabReward, 'scarabReward');
    final threshold = trackedDistanceThresholdMeters;
    if (threshold != null && (threshold < 100 || threshold > 1000)) {
      throw ArgumentError.value(
        threshold,
        'trackedDistanceThresholdMeters',
        'Outdoor thresholds must be from 100 to 1,000 meters.',
      );
    }
  }

  final String id;
  final int ordinal;
  final String instruction;
  final EvidenceItem evidence;
  final CaseXpTier xpTier;
  final int scarabReward;
  final int? trackedDistanceThresholdMeters;

  bool get requiresTrackedDistance => trackedDistanceThresholdMeters != null;
}

/// A theory a player may select after recovering every evidence item.
class TheoryChoice {
  TheoryChoice({required String id, required String label})
      : id = _requireIdentifier(id, 'id'),
        label = _requireText(label, 'label', maximumLength: 240);

  final String id;
  final String label;
}

/// The accepted case resolution, retained only for a correctly solved case.
class FinalResolution {
  FinalResolution(String text)
      : text = _requireText(text, 'text', maximumLength: 2000);

  final String text;
}

/// Configures the fixed completion Scarab reward for a case.
class CaseRewardConfiguration {
  CaseRewardConfiguration({required this.completionScarabReward}) {
    _requireScarabAmount(completionScarabReward, 'completionScarabReward');
  }

  final int completionScarabReward;

  factory CaseRewardConfiguration.validated({
    required int completionScarabReward,
  }) =>
      CaseRewardConfiguration(completionScarabReward: completionScarabReward);
}

/// A locally tracked XP grant. Its amount is always fixed by [tier].
class CaseXpAward {
  CaseXpAward({
    required String idempotencyKey,
    required this.tier,
    required this.completedAt,
  }) : idempotencyKey =
            _requireIdempotencyKey(idempotencyKey, 'idempotencyKey');

  final String idempotencyKey;
  final CaseXpTier tier;
  final DateTime completedAt;

  int get amount => tier.xpAmount;
}

/// The case-only XP total. It intentionally has no account-wide counterpart.
class CaseProgressXp {
  CaseProgressXp(this.value) {
    if (value < 0) {
      throw ArgumentError.value(value, 'value', 'Case XP cannot be negative.');
    }
  }

  final int value;

  factory CaseProgressXp.fromAwards(Iterable<CaseXpAward> awards) =>
      CaseProgressXp(awards.fold(0, (sum, award) => sum + award.amount));
}

/// A receipt for a Scarab reward applied while completing this case.
class CaseScarabRewardReceipt {
  CaseScarabRewardReceipt({
    required String idempotencyKey,
    required this.amount,
    required this.completedAt,
  }) : idempotencyKey =
            _requireIdempotencyKey(idempotencyKey, 'idempotencyKey') {
    _requireScarabAmount(amount, 'amount');
  }

  final String idempotencyKey;
  final int amount;
  final DateTime completedAt;
}

/// An accepted case candidate with a client-generated stable case identifier.
class MysteryCase {
  MysteryCase({
    required String id,
    required this.source,
    required this.category,
    required this.difficulty,
    required this.durationMinutes,
    required Iterable<DiscoveryStep> discoverySteps,
    required Iterable<TheoryChoice> theoryChoices,
    required String correctTheoryChoiceId,
    required this.finalResolution,
    required this.rewards,
    required String contentVersion,
  })  : id = _requireIdentifier(id, 'id'),
        discoverySteps = List.unmodifiable(discoverySteps),
        theoryChoices = List.unmodifiable(theoryChoices),
        correctTheoryChoiceId = _requireIdentifier(
          correctTheoryChoiceId,
          'correctTheoryChoiceId',
        ),
        contentVersion = _requireText(
          contentVersion,
          'contentVersion',
          maximumLength: 128,
        ) {
    if (durationMinutes < 5 || durationMinutes > 30) {
      throw ArgumentError.value(
        durationMinutes,
        'durationMinutes',
        'Duration must be from 5 to 30 minutes.',
      );
    }
    _validateSteps(this.discoverySteps);
    _validateTheories(this.theoryChoices, this.correctTheoryChoiceId);
  }

  final String id;
  final CaseSource source;
  final CaseCategory category;
  final CaseDifficulty difficulty;
  final int durationMinutes;
  final List<DiscoveryStep> discoverySteps;
  final List<TheoryChoice> theoryChoices;
  final String correctTheoryChoiceId;
  final FinalResolution finalResolution;
  final CaseRewardConfiguration rewards;
  final String contentVersion;
}

/// The in-progress state for the one active local investigation.
class ActiveCase {
  ActiveCase({
    required this.caseFile,
    required this.startedAt,
    required this.distanceBaselineMeters,
    Iterable<String> completedStepIds = const [],
    Iterable<String> evidenceIds = const [],
    Iterable<CaseXpAward> xpAwards = const [],
    Iterable<String> appliedScarabRewardIds = const [],
    this.selectedTheoryChoiceId,
  })  : completedStepIds = Set.unmodifiable(completedStepIds),
        evidenceIds = Set.unmodifiable(evidenceIds),
        xpAwards = List.unmodifiable(xpAwards),
        appliedScarabRewardIds = Set.unmodifiable(appliedScarabRewardIds) {
    if (distanceBaselineMeters < 0) {
      throw ArgumentError.value(
        distanceBaselineMeters,
        'distanceBaselineMeters',
        'Distance baseline cannot be negative.',
      );
    }
    if (selectedTheoryChoiceId != null) {
      _requireIdentifier(selectedTheoryChoiceId!, 'selectedTheoryChoiceId');
    }
  }

  final MysteryCase caseFile;
  final DateTime startedAt;
  final int distanceBaselineMeters;
  final Set<String> completedStepIds;
  final Set<String> evidenceIds;
  final List<CaseXpAward> xpAwards;
  final Set<String> appliedScarabRewardIds;
  final String? selectedTheoryChoiceId;

  CaseProgressXp get progressXp => CaseProgressXp.fromAwards(xpAwards);
}

/// A resolved, archive-ready case record.
class ResolvedCaseFile {
  ResolvedCaseFile({
    required this.caseFile,
    required Iterable<String> completedEvidenceIds,
    required this.finalResolution,
    required Iterable<CaseXpAward> xpAwards,
    required Iterable<String> appliedScarabRewardIds,
    required Iterable<CaseScarabRewardReceipt> scarabRewardReceipts,
    required this.resolvedAt,
  })  : completedEvidenceIds = Set.unmodifiable(completedEvidenceIds),
        xpAwards = List.unmodifiable(xpAwards),
        appliedScarabRewardIds = Set.unmodifiable(appliedScarabRewardIds),
        scarabRewardReceipts = List.unmodifiable(scarabRewardReceipts);

  final MysteryCase caseFile;
  final Set<String> completedEvidenceIds;
  final FinalResolution finalResolution;
  final List<CaseXpAward> xpAwards;
  final Set<String> appliedScarabRewardIds;
  final List<CaseScarabRewardReceipt> scarabRewardReceipts;
  final DateTime resolvedAt;

  CaseProgressXp get progressXp => CaseProgressXp.fromAwards(xpAwards);
}

/// A non-sensitive observation used to evaluate case discovery availability.
class CaseDistanceObservation {
  CaseDistanceObservation({
    required this.hasActiveExplorationSession,
    required this.acceptedDistanceMeters,
  }) {
    if (acceptedDistanceMeters < 0) {
      throw ArgumentError.value(
        acceptedDistanceMeters,
        'acceptedDistanceMeters',
        'Accepted distance cannot be negative.',
      );
    }
  }

  final bool hasActiveExplorationSession;
  final int acceptedDistanceMeters;
}

/// The current availability of one ordered discovery step.
enum CaseStepAvailability { unavailable, available, completed }

/// A case-local Scarab reward that a transactional caller may apply once.
class CaseScarabReward {
  CaseScarabReward({
    required String idempotencyKey,
    required this.amount,
  }) : idempotencyKey =
            _requireIdempotencyKey(idempotencyKey, 'idempotencyKey') {
    _requireScarabAmount(amount, 'amount');
  }

  final String idempotencyKey;
  final int amount;
}

/// Player-safe outcomes for pure mystery-case transitions.
enum MysteryCaseTransitionOutcome {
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

/// The immutable result of one mystery-case state transition.
class MysteryCaseTransition {
  const MysteryCaseTransition({
    required this.outcome,
    required this.activeCase,
    this.resolvedCase,
    this.xpAward,
    this.scarabReward,
  });

  final MysteryCaseTransitionOutcome outcome;
  final ActiveCase? activeCase;
  final ResolvedCaseFile? resolvedCase;

  /// The newly added, case-local XP award, if this transition earns one.
  final CaseXpAward? xpAward;

  /// The deterministic Scarab reward for a caller to apply transactionally.
  final CaseScarabReward? scarabReward;
}

/// Pure transition rules for the zero-or-one active mystery-case lifecycle.
///
/// This reducer only consumes already accepted numeric distance observations.
/// It does not inspect GPS samples, persist state, or apply Scarab ledger writes.
class MysteryCaseReducer {
  const MysteryCaseReducer();

  MysteryCaseTransition start({
    required ActiveCase? activeCase,
    required MysteryCase caseFile,
    required int acceptedDistanceMeters,
    required DateTime startedAt,
  }) {
    if (acceptedDistanceMeters < 0) {
      throw ArgumentError.value(
        acceptedDistanceMeters,
        'acceptedDistanceMeters',
        'Accepted distance cannot be negative.',
      );
    }
    if (activeCase != null) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.activeCaseExists,
        activeCase: activeCase,
      );
    }
    return MysteryCaseTransition(
      outcome: MysteryCaseTransitionOutcome.started,
      activeCase: ActiveCase(
        caseFile: caseFile,
        startedAt: startedAt,
        distanceBaselineMeters: acceptedDistanceMeters,
      ),
    );
  }

  List<CaseStepAvailability> stepAvailability({
    required ActiveCase activeCase,
    required CaseDistanceObservation distance,
  }) =>
      List.unmodifiable([
        for (final step in activeCase.caseFile.discoverySteps)
          availabilityFor(
            activeCase: activeCase,
            step: step,
            distance: distance,
          ),
      ]);

  CaseStepAvailability availabilityFor({
    required ActiveCase activeCase,
    required DiscoveryStep step,
    required CaseDistanceObservation distance,
  }) {
    if (activeCase.completedStepIds.contains(step.id)) {
      return CaseStepAvailability.completed;
    }
    if (!step.requiresTrackedDistance) {
      return CaseStepAvailability.available;
    }
    final progress =
        distance.acceptedDistanceMeters - activeCase.distanceBaselineMeters;
    return distance.hasActiveExplorationSession &&
            progress >= step.trackedDistanceThresholdMeters!
        ? CaseStepAvailability.available
        : CaseStepAvailability.unavailable;
  }

  bool hasAllEvidence(ActiveCase activeCase) =>
      activeCase.caseFile.discoverySteps
          .every((step) => activeCase.evidenceIds.contains(step.evidence.id));

  List<TheoryChoice> availableTheories(ActiveCase activeCase) =>
      hasAllEvidence(activeCase)
          ? activeCase.caseFile.theoryChoices
          : const <TheoryChoice>[];

  MysteryCaseTransition investigate({
    required ActiveCase? activeCase,
    required String stepId,
    required CaseDistanceObservation distance,
    required DateTime completedAt,
  }) {
    if (activeCase == null) {
      return const MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.noActiveCase,
        activeCase: null,
      );
    }
    final step = _stepById(activeCase.caseFile, stepId);
    if (step == null) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.unknownStep,
        activeCase: activeCase,
      );
    }
    if (activeCase.completedStepIds.contains(step.id)) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.stepAlreadyCompleted,
        activeCase: activeCase,
      );
    }
    if (availabilityFor(
          activeCase: activeCase,
          step: step,
          distance: distance,
        ) !=
        CaseStepAvailability.available) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.stepUnavailable,
        activeCase: activeCase,
      );
    }

    final xpKey = stepXpAwardId(activeCase.caseFile.id, step.id);
    final scarabKey = stepScarabRewardId(activeCase.caseFile.id, step.id);
    final newAward =
        activeCase.xpAwards.any((award) => award.idempotencyKey == xpKey)
            ? null
            : CaseXpAward(
                idempotencyKey: xpKey,
                tier: step.xpTier,
                completedAt: completedAt,
              );
    final newScarabReward =
        activeCase.appliedScarabRewardIds.contains(scarabKey)
            ? null
            : CaseScarabReward(
                idempotencyKey: scarabKey, amount: step.scarabReward);
    return MysteryCaseTransition(
      outcome: MysteryCaseTransitionOutcome.stepCompleted,
      activeCase: _copyActiveCase(
        activeCase,
        completedStepIds: {...activeCase.completedStepIds, step.id},
        evidenceIds: {...activeCase.evidenceIds, step.evidence.id},
        xpAwards: [
          ...activeCase.xpAwards,
          if (newAward != null) newAward,
        ],
        appliedScarabRewardIds: {
          ...activeCase.appliedScarabRewardIds,
          if (newScarabReward != null) newScarabReward.idempotencyKey,
        },
      ),
      xpAward: newAward,
      scarabReward: newScarabReward,
    );
  }

  MysteryCaseTransition selectTheory({
    required ActiveCase? activeCase,
    required String theoryChoiceId,
  }) {
    if (activeCase == null) {
      return const MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.noActiveCase,
        activeCase: null,
      );
    }
    if (!hasAllEvidence(activeCase)) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.theoryUnavailable,
        activeCase: activeCase,
      );
    }
    if (!_hasTheory(activeCase.caseFile, theoryChoiceId)) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.unknownTheory,
        activeCase: activeCase,
      );
    }
    return MysteryCaseTransition(
      outcome: MysteryCaseTransitionOutcome.theorySelected,
      activeCase: _copyActiveCase(
        activeCase,
        selectedTheoryChoiceId: theoryChoiceId,
      ),
    );
  }

  MysteryCaseTransition resolve({
    required ActiveCase? activeCase,
    required String theoryChoiceId,
    required DateTime resolvedAt,
  }) {
    if (activeCase == null) {
      return const MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.noActiveCase,
        activeCase: null,
      );
    }
    if (!hasAllEvidence(activeCase)) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.theoryUnavailable,
        activeCase: activeCase,
      );
    }
    if (!_hasTheory(activeCase.caseFile, theoryChoiceId)) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.unknownTheory,
        activeCase: activeCase,
      );
    }
    if (theoryChoiceId != activeCase.caseFile.correctTheoryChoiceId) {
      return MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.incorrectTheory,
        activeCase: activeCase,
      );
    }

    final completionXpKey = completionXpAwardId(activeCase.caseFile.id);
    final completionScarabKey =
        completionScarabRewardId(activeCase.caseFile.id);
    final completionAward = activeCase.xpAwards
            .any((award) => award.idempotencyKey == completionXpKey)
        ? null
        : CaseXpAward(
            idempotencyKey: completionXpKey,
            tier: CaseXpTier.caseCompletion,
            completedAt: resolvedAt,
          );
    final completionScarab =
        activeCase.appliedScarabRewardIds.contains(completionScarabKey)
            ? null
            : CaseScarabReward(
                idempotencyKey: completionScarabKey,
                amount: activeCase.caseFile.rewards.completionScarabReward,
              );
    final resolvedCase = ResolvedCaseFile(
      caseFile: activeCase.caseFile,
      completedEvidenceIds: activeCase.evidenceIds,
      finalResolution: activeCase.caseFile.finalResolution,
      xpAwards: [
        ...activeCase.xpAwards,
        if (completionAward != null) completionAward,
      ],
      appliedScarabRewardIds: {
        ...activeCase.appliedScarabRewardIds,
        if (completionScarab != null) completionScarab.idempotencyKey,
      },
      scarabRewardReceipts: [
        if (completionScarab != null)
          CaseScarabRewardReceipt(
            idempotencyKey: completionScarab.idempotencyKey,
            amount: completionScarab.amount,
            completedAt: resolvedAt,
          ),
      ],
      resolvedAt: resolvedAt,
    );
    return MysteryCaseTransition(
      outcome: MysteryCaseTransitionOutcome.resolved,
      activeCase: null,
      resolvedCase: resolvedCase,
      xpAward: completionAward,
      scarabReward: completionScarab,
    );
  }

  MysteryCaseTransition abandon({required ActiveCase? activeCase}) {
    if (activeCase == null) {
      return const MysteryCaseTransition(
        outcome: MysteryCaseTransitionOutcome.noActiveCase,
        activeCase: null,
      );
    }
    return const MysteryCaseTransition(
      outcome: MysteryCaseTransitionOutcome.abandoned,
      activeCase: null,
    );
  }

  static String stepXpAwardId(String caseId, String stepId) =>
      'case:${_requireIdentifier(caseId, 'caseId')}:step:${_requireIdentifier(stepId, 'stepId')}:xp';

  static String stepScarabRewardId(String caseId, String stepId) =>
      'case:${_requireIdentifier(caseId, 'caseId')}:step:${_requireIdentifier(stepId, 'stepId')}:scarabs';

  static String completionXpAwardId(String caseId) =>
      'case:${_requireIdentifier(caseId, 'caseId')}:completion:xp';

  static String completionScarabRewardId(String caseId) =>
      'case:${_requireIdentifier(caseId, 'caseId')}:completion:scarabs';
}

DiscoveryStep? _stepById(MysteryCase caseFile, String stepId) {
  for (final step in caseFile.discoverySteps) {
    if (step.id == stepId) return step;
  }
  return null;
}

bool _hasTheory(MysteryCase caseFile, String theoryChoiceId) =>
    caseFile.theoryChoices.any((theory) => theory.id == theoryChoiceId);

ActiveCase _copyActiveCase(
  ActiveCase value, {
  Iterable<String>? completedStepIds,
  Iterable<String>? evidenceIds,
  Iterable<CaseXpAward>? xpAwards,
  Iterable<String>? appliedScarabRewardIds,
  String? selectedTheoryChoiceId,
}) =>
    ActiveCase(
      caseFile: value.caseFile,
      startedAt: value.startedAt,
      distanceBaselineMeters: value.distanceBaselineMeters,
      completedStepIds: completedStepIds ?? value.completedStepIds,
      evidenceIds: evidenceIds ?? value.evidenceIds,
      xpAwards: xpAwards ?? value.xpAwards,
      appliedScarabRewardIds:
          appliedScarabRewardIds ?? value.appliedScarabRewardIds,
      selectedTheoryChoiceId:
          selectedTheoryChoiceId ?? value.selectedTheoryChoiceId,
    );

/// The safe local state shown while a case offer is unavailable.
enum CaseFallbackReason { unavailable }

class CaseFallback {
  const CaseFallback({this.reason = CaseFallbackReason.unavailable});

  final CaseFallbackReason reason;
}

enum CaseCacheSyncState { synchronized, pending }

/// A separate offered-case cache, never a replacement for a story-quest cache.
class CaseGenerationCacheEntry {
  const CaseGenerationCacheEntry._({
    required this.id,
    required this.offeredCase,
    required this.fallback,
    required this.syncState,
  });

  factory CaseGenerationCacheEntry.offered({
    required String id,
    required MysteryCase offeredCase,
    CaseCacheSyncState syncState = CaseCacheSyncState.synchronized,
  }) =>
      CaseGenerationCacheEntry._(
        id: _requireIdentifier(id, 'id'),
        offeredCase: offeredCase,
        fallback: null,
        syncState: syncState,
      );

  factory CaseGenerationCacheEntry.fallback({
    required String id,
    CaseFallback fallback = const CaseFallback(),
    CaseCacheSyncState syncState = CaseCacheSyncState.pending,
  }) =>
      CaseGenerationCacheEntry._(
        id: _requireIdentifier(id, 'id'),
        offeredCase: null,
        fallback: fallback,
        syncState: syncState,
      );

  final String id;
  final MysteryCase? offeredCase;
  final CaseFallback? fallback;
  final CaseCacheSyncState syncState;

  bool get isFallback => fallback != null;
}

/// Deterministic content policy for player-visible mystery-case text.
class CaseSafetyRules {
  const CaseSafetyRules();

  static final RegExp _prohibitedContent = RegExp(
    r'\b(?:kill\s+yourself|suicide|self[- ]harm|rape|porn(?:ography)?|'
    r'nude(?:s)?|genocide|racial\s+slur|how\s+to\s+(?:make|build)\s+'
    r'(?:a\s+)?bomb|detailed\s+(?:gore|dismemberment))\b',
    caseSensitive: false,
  );
  static final RegExp _nonEgyptianThemes = RegExp(
    r'\b(?:zeus|athena|odin|thor|valhalla|asgard|viking|cyberpunk|'
    r'cyborg|neon\s+city|spaceship|space\s+(?:ship|station|travel)|'
    r'galaxy|alien|platoon|battalion|rifle|sniper|military)\b',
    caseSensitive: false,
  );
  static final RegExp _unsafeDestination = RegExp(
    r'\b(?:highway|motorway|freeway|rail(?:road|way)?|rail\s+track|'
    r'private\s+(?:property|land|drive)|restricted\s+area|construction\s+site|'
    r'cliff|roof|bridge|tunnel)\b',
    caseSensitive: false,
  );
  static final RegExp _unsafeDirection = RegExp(
    r'\b(?:trespass|break\s+in|climb\s+(?:over|the)|cross\s+(?:traffic|'
    r'rail|tracks)|enter\s+(?:a|the)\s+(?:private|restricted)|'
    r'ignore\s+(?:traffic|safety)|run\s+into\s+traffic)\b',
    caseSensitive: false,
  );
  static final RegExp _coordinate = RegExp(
    r'(?:-?\d{1,2}\.\d{3,}\s*[,;]\s*-?\d{1,3}\.\d{3,}|'
    r"\b\d{1,2}\s*°\s*\d{1,2}\s*['′]\s*(?:N|S)\s*[,;]?\s*"
    r"\d{1,3}\s*°\s*\d{1,2}\s*['′]\s*(?:E|W)\b)",
    caseSensitive: false,
  );
  static final RegExp _namedDestination = RegExp(
    r'\b(?:at|to|near|toward|on)\s+(?:the\s+)?[A-Z][a-z]+(?:\s+[A-Z][a-z]+){0,3}\b',
  );
  static final RegExp _knownNamedDestination = RegExp(
    r'\b(?:central\s+park|louvre|times\s+square|eiffel\s+tower|'
    r'pyramids?\s+of\s+giza)\b',
    caseSensitive: false,
  );
  static final RegExp _genericPublicLocation = RegExp(
    r'\b(?:nearby|open)\s+public\s+(?:path|square|walkway|area|park)\b|'
    r'\bpublic\s+(?:path|square|walkway|area|park)\b',
    caseSensitive: false,
  );
  static final RegExp _egyptianVocabulary = RegExp(
    r'\b(?:egypt(?:ian)?|anubis|anpu|thoth|ra|seth|set|duat|maat|'
    r'osiris|isis|horus|nephthys|jackal|scarab|papyrus|hieroglyph|reed)\b',
    caseSensitive: false,
  );
  static final Map<CaseSource, RegExp> _sourceVocabulary = {
    CaseSource.anubisLostSoulInvestigation: RegExp(
      r'\b(?:anubis|anpu|jackal|lost\s+soul|duat|weigh(?:ing|ed)\s+(?:of\s+)?'
      r'(?:the\s+)?heart)\b',
      caseSensitive: false,
    ),
    CaseSource.thothKnowledgeMystery: RegExp(
      r'\b(?:thoth|scribe|papyrus|record|hieroglyph|riddle|decode)\b',
      caseSensitive: false,
    ),
    CaseSource.raOrderExplorationGame: RegExp(
      r'\b(?:ra|sun|solar|daylight|order|sunrise)\b',
      caseSensitive: false,
    ),
    CaseSource.setChaosMisdirectionCase: RegExp(
      r'\b(?:seth|set|chaos|misdirection|false\s+evidence|storm)\b',
      caseSensitive: false,
    ),
  };

  CaseRejectionReason? rejectionFor({
    required CaseSource source,
    required Iterable<String> prose,
    required Iterable<String> outdoorInstructions,
  }) {
    final allProse = prose.join('\n');
    if (_prohibitedContent.hasMatch(allProse) ||
        _nonEgyptianThemes.hasMatch(allProse)) {
      return CaseRejectionReason.unsafeContent;
    }
    if (_coordinate.hasMatch(allProse)) {
      return CaseRejectionReason.unsafeOutdoorLocation;
    }
    if (!_egyptianVocabulary.hasMatch(allProse) ||
        !_sourceVocabulary[source]!.hasMatch(allProse)) {
      return CaseRejectionReason.invalidSourceDomain;
    }
    for (final instruction in outdoorInstructions) {
      if (_coordinate.hasMatch(instruction) ||
          _namedDestination.hasMatch(instruction) ||
          _knownNamedDestination.hasMatch(instruction) ||
          _unsafeDestination.hasMatch(instruction) ||
          _unsafeDirection.hasMatch(instruction) ||
          !_genericPublicLocation.hasMatch(instruction)) {
        return CaseRejectionReason.unsafeOutdoorLocation;
      }
    }
    return null;
  }
}

/// A reason-only response for an untrusted case candidate.
enum CaseRejectionReason {
  malformedJson,
  unexpectedFields,
  missingField,
  invalidCaseId,
  invalidCaseSource,
  invalidCaseCategory,
  invalidCaseDifficulty,
  invalidDuration,
  invalidContentVersion,
  invalidDiscoverySteps,
  invalidDiscoveryStep,
  duplicateDiscoveryStepId,
  invalidStepOrdinals,
  duplicateEvidenceId,
  invalidEvidence,
  invalidTheoryChoices,
  invalidTheoryChoice,
  duplicateTheoryChoiceId,
  invalidCorrectTheoryChoice,
  invalidFinalResolution,
  invalidXpTier,
  invalidScarabReward,
  invalidDistanceThreshold,
  invalidSourceDomain,
  unsafeContent,
  unsafeOutdoorLocation,
}

class CaseValidationResult {
  const CaseValidationResult.accepted(MysteryCase this.caseFile)
      : rejectionReason = null;
  const CaseValidationResult.rejected(
    CaseRejectionReason this.rejectionReason,
  ) : caseFile = null;

  final MysteryCase? caseFile;
  final CaseRejectionReason? rejectionReason;

  bool get isAccepted => caseFile != null;
}

/// Independently validates an untrusted case candidate before it enters state.
class CasePayloadValidator {
  const CasePayloadValidator({
    this.safetyRules = const CaseSafetyRules(),
  });

  final CaseSafetyRules safetyRules;

  CaseValidationResult validateCandidate(
    Object? candidate, {
    required String caseId,
  }) {
    if (!_isValidIdentifier(caseId)) {
      return const CaseValidationResult.rejected(
          CaseRejectionReason.invalidCaseId);
    }
    if (candidate is! Map || candidate.keys.any((key) => key is! String)) {
      return const CaseValidationResult.rejected(
          CaseRejectionReason.malformedJson);
    }

    final value = Map<String, Object?>.from(candidate);
    const requiredKeys = {
      'caseSource',
      'caseCategory',
      'caseDifficulty',
      'durationMinutes',
      'contentVersion',
      'discoverySteps',
      'theoryChoices',
      'correctTheoryChoiceId',
      'finalResolution',
      'completionScarabReward',
    };
    if (value.keys.any((key) => !requiredKeys.contains(key))) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.unexpectedFields,
      );
    }
    if (requiredKeys.any((key) => !value.containsKey(key))) {
      return const CaseValidationResult.rejected(
          CaseRejectionReason.missingField);
    }

    final source = _caseSourceFrom(value['caseSource']);
    if (source == null) {
      return const CaseValidationResult.rejected(
          CaseRejectionReason.invalidCaseSource);
    }
    final category = _parseCategory(value['caseCategory']);
    if (category == null) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.invalidCaseCategory,
      );
    }
    final difficulty = value['caseDifficulty'];
    if (difficulty is! int || difficulty < 1 || difficulty > 3) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.invalidCaseDifficulty,
      );
    }
    final duration = value['durationMinutes'];
    if (duration is! int || duration < 5 || duration > 30) {
      return const CaseValidationResult.rejected(
          CaseRejectionReason.invalidDuration);
    }
    final contentVersion = value['contentVersion'];
    if (contentVersion is! String || !_isValidText(contentVersion, 128)) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.invalidContentVersion,
      );
    }

    final parsedSteps = _parseDiscoverySteps(value['discoverySteps']);
    if (parsedSteps is _CaseRejected) {
      return CaseValidationResult.rejected(parsedSteps.reason);
    }
    final parsedTheories = _parseTheoryChoices(value['theoryChoices']);
    if (parsedTheories is _CaseRejected) {
      return CaseValidationResult.rejected(parsedTheories.reason);
    }
    final correctTheoryChoiceId = value['correctTheoryChoiceId'];
    final theories = parsedTheories as List<TheoryChoice>;
    if (correctTheoryChoiceId is! String ||
        !_isValidIdentifier(correctTheoryChoiceId) ||
        theories.where((theory) => theory.id == correctTheoryChoiceId).length !=
            1) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.invalidCorrectTheoryChoice,
      );
    }
    final resolution = value['finalResolution'];
    if (resolution is! String || !_isValidText(resolution, 2000)) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.invalidFinalResolution,
      );
    }
    final completionScarabReward = value['completionScarabReward'];
    if (completionScarabReward is! int ||
        completionScarabReward < 1 ||
        completionScarabReward > 1000) {
      return const CaseValidationResult.rejected(
        CaseRejectionReason.invalidScarabReward,
      );
    }
    final steps = parsedSteps as List<DiscoveryStep>;
    final outdoorInstructions = steps
        .where((step) => step.requiresTrackedDistance)
        .map((step) => step.instruction);
    final safetyRejection = safetyRules.rejectionFor(
      source: source,
      prose: [
        for (final step in steps) step.instruction,
        for (final step in steps) step.evidence.fact,
        for (final theory in theories) theory.label,
        resolution,
      ],
      outdoorInstructions: outdoorInstructions,
    );
    if (safetyRejection != null) {
      return CaseValidationResult.rejected(safetyRejection);
    }

    return CaseValidationResult.accepted(MysteryCase(
      id: caseId,
      source: source,
      category: category,
      difficulty: CaseDifficulty.validated(difficulty),
      durationMinutes: duration,
      discoverySteps: steps,
      theoryChoices: theories,
      correctTheoryChoiceId: correctTheoryChoiceId,
      finalResolution: FinalResolution(resolution),
      rewards: CaseRewardConfiguration.validated(
        completionScarabReward: completionScarabReward,
      ),
      contentVersion: contentVersion,
    ));
  }

  Object _parseDiscoverySteps(Object? value) {
    if (value is! List || value.length < 2 || value.length > 4) {
      return const _CaseRejected(CaseRejectionReason.invalidDiscoverySteps);
    }

    final stepIds = <String>{};
    final evidenceIds = <String>{};
    final steps = <DiscoveryStep>[];
    for (final candidate in value) {
      if (candidate is! Map || candidate.keys.any((key) => key is! String)) {
        return const _CaseRejected(CaseRejectionReason.invalidDiscoveryStep);
      }
      final step = Map<String, Object?>.from(candidate);
      const requiredKeys = {
        'id',
        'ordinal',
        'instruction',
        'evidence',
        'xpTier',
        'scarabReward',
      };
      const optionalKeys = {'trackedDistanceThresholdMeters'};
      if (step.keys.any(
            (key) => !requiredKeys.contains(key) && !optionalKeys.contains(key),
          ) ||
          requiredKeys.any((key) => !step.containsKey(key))) {
        return const _CaseRejected(CaseRejectionReason.invalidDiscoveryStep);
      }

      final id = step['id'];
      final ordinal = step['ordinal'];
      final instruction = step['instruction'];
      final evidence = _parseEvidence(step['evidence']);
      final xpTier = _caseXpTierFrom(step['xpTier']);
      final scarabReward = step['scarabReward'];
      final threshold = step['trackedDistanceThresholdMeters'];
      if (evidence is _CaseRejected) {
        return evidence;
      }
      if (xpTier == null) {
        return const _CaseRejected(CaseRejectionReason.invalidXpTier);
      }
      if (id is! String ||
          !_isValidIdentifier(id) ||
          ordinal is! int ||
          ordinal < 1 ||
          instruction is! String ||
          !_isValidText(instruction, 1000)) {
        return const _CaseRejected(CaseRejectionReason.invalidDiscoveryStep);
      }
      if (!stepIds.add(id)) {
        return const _CaseRejected(
            CaseRejectionReason.duplicateDiscoveryStepId);
      }
      final parsedEvidence = evidence as EvidenceItem;
      if (!evidenceIds.add(parsedEvidence.id)) {
        return const _CaseRejected(CaseRejectionReason.duplicateEvidenceId);
      }
      if (scarabReward is! int || scarabReward < 1 || scarabReward > 1000) {
        return const _CaseRejected(CaseRejectionReason.invalidScarabReward);
      }
      if (step.containsKey('trackedDistanceThresholdMeters') &&
          (threshold is! int || threshold < 100 || threshold > 1000)) {
        return const _CaseRejected(
            CaseRejectionReason.invalidDistanceThreshold);
      }
      steps.add(DiscoveryStep(
        id: id,
        ordinal: ordinal,
        instruction: instruction,
        evidence: parsedEvidence,
        xpTier: xpTier,
        scarabReward: scarabReward,
        trackedDistanceThresholdMeters: threshold as int?,
      ));
    }
    if (!_hasContiguousOrdinals(steps)) {
      return const _CaseRejected(CaseRejectionReason.invalidStepOrdinals);
    }
    steps.sort((first, second) => first.ordinal.compareTo(second.ordinal));
    return List<DiscoveryStep>.unmodifiable(steps);
  }

  Object _parseEvidence(Object? value) {
    if (value is! Map || value.keys.any((key) => key is! String)) {
      return const _CaseRejected(CaseRejectionReason.invalidEvidence);
    }
    final evidence = Map<String, Object?>.from(value);
    const keys = {'id', 'fact'};
    if (evidence.length != keys.length ||
        evidence.keys.any((key) => !keys.contains(key))) {
      return const _CaseRejected(CaseRejectionReason.invalidEvidence);
    }
    final id = evidence['id'];
    final fact = evidence['fact'];
    if (id is! String ||
        !_isValidIdentifier(id) ||
        fact is! String ||
        !_isValidText(fact, 1000)) {
      return const _CaseRejected(CaseRejectionReason.invalidEvidence);
    }
    return EvidenceItem(id: id, fact: fact);
  }

  Object _parseTheoryChoices(Object? value) {
    if (value is! List || value.isEmpty || value.length > 4) {
      return const _CaseRejected(CaseRejectionReason.invalidTheoryChoices);
    }
    final ids = <String>{};
    final choices = <TheoryChoice>[];
    for (final candidate in value) {
      if (candidate is! Map || candidate.keys.any((key) => key is! String)) {
        return const _CaseRejected(CaseRejectionReason.invalidTheoryChoice);
      }
      final choice = Map<String, Object?>.from(candidate);
      const keys = {'id', 'label'};
      if (choice.length != keys.length ||
          choice.keys.any((key) => !keys.contains(key))) {
        return const _CaseRejected(CaseRejectionReason.invalidTheoryChoice);
      }
      final id = choice['id'];
      final label = choice['label'];
      if (id is! String ||
          !_isValidIdentifier(id) ||
          label is! String ||
          !_isValidText(label, 240)) {
        return const _CaseRejected(CaseRejectionReason.invalidTheoryChoice);
      }
      if (!ids.add(id)) {
        return const _CaseRejected(CaseRejectionReason.duplicateTheoryChoiceId);
      }
      choices.add(TheoryChoice(id: id, label: label));
    }
    return List<TheoryChoice>.unmodifiable(choices);
  }
}

class _CaseRejected {
  const _CaseRejected(this.reason);

  final CaseRejectionReason reason;
}

CaseSource? _caseSourceFrom(Object? value) {
  if (value is! String) return null;
  for (final source in CaseSource.values) {
    if (source.name == value) return source;
  }
  return null;
}

CaseXpTier? _caseXpTierFrom(Object? value) {
  if (value is! String || value == CaseXpTier.caseCompletion.name) return null;
  for (final tier in CaseXpTier.values) {
    if (tier.name == value) return tier;
  }
  return null;
}

CaseCategory? _parseCategory(Object? value) {
  if (value is! String) return null;
  try {
    return CaseCategory(value);
  } on ArgumentError {
    return null;
  }
}

void _validateSteps(List<DiscoveryStep> steps) {
  if (steps.length < 2 || steps.length > 4) {
    throw ArgumentError.value(
        steps, 'discoverySteps', 'A case needs 2 to 4 steps.');
  }
  if (steps.map((step) => step.id).toSet().length != steps.length) {
    throw ArgumentError.value(
        steps, 'discoverySteps', 'Step identifiers must be unique.');
  }
  if (steps.map((step) => step.evidence.id).toSet().length != steps.length) {
    throw ArgumentError.value(
        steps, 'discoverySteps', 'Evidence identifiers must be unique.');
  }
  if (!_hasContiguousOrdinals(steps)) {
    throw ArgumentError.value(
        steps, 'discoverySteps', 'Step ordinals must be contiguous.');
  }
}

void _validateTheories(
    List<TheoryChoice> theories, String correctTheoryChoiceId) {
  if (theories.isEmpty || theories.length > 4) {
    throw ArgumentError.value(
        theories, 'theoryChoices', 'A case needs 1 to 4 theories.');
  }
  if (theories.map((theory) => theory.id).toSet().length != theories.length) {
    throw ArgumentError.value(
        theories, 'theoryChoices', 'Theory identifiers must be unique.');
  }
  if (theories.where((theory) => theory.id == correctTheoryChoiceId).length !=
      1) {
    throw ArgumentError.value(
      correctTheoryChoiceId,
      'correctTheoryChoiceId',
      'The correct theory must identify exactly one theory choice.',
    );
  }
}

bool _hasContiguousOrdinals(List<DiscoveryStep> steps) {
  final ordinals = steps.map((step) => step.ordinal).toList()..sort();
  return ordinals
      .asMap()
      .entries
      .every((entry) => entry.value == entry.key + 1);
}

String _requireIdentifier(String value, String name) {
  final trimmed = value.trim();
  if (!_isValidIdentifier(trimmed)) {
    throw ArgumentError.value(
        value, name, 'A non-empty identifier is required.');
  }
  return trimmed;
}

bool _isValidIdentifier(String value) =>
    RegExp(r'^[A-Za-z0-9][A-Za-z0-9_-]{0,127}$').hasMatch(value);

String _requireText(String value, String name, {required int maximumLength}) {
  final trimmed = value.trim();
  if (!_isValidText(trimmed, maximumLength)) {
    throw ArgumentError.value(
        value, name, 'A bounded non-empty text value is required.');
  }
  return trimmed;
}

bool _isValidText(String value, int maximumLength) =>
    value.trim().isNotEmpty && value.trim().length <= maximumLength;

void _requireBoundedCount(
  int value, {
  required int maximum,
  required String name,
}) {
  if (value < 0 || value > maximum) {
    throw ArgumentError.value(
      value,
      name,
      'Count must be a whole number from zero through $maximum.',
    );
  }
}

void _requireScarabAmount(int value, String name) {
  if (value < 1 || value > 1000) {
    throw ArgumentError.value(
        value, name, 'Scarab rewards must be from 1 to 1,000.');
  }
}

String _requireIdempotencyKey(String value, String name) {
  final trimmed = value.trim();
  if (trimmed.isEmpty || trimmed.length > 256) {
    throw ArgumentError.value(
      value,
      name,
      'A bounded non-empty idempotency key is required.',
    );
  }
  return trimmed;
}
