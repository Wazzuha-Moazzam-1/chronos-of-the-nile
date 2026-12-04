import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:test/test.dart';

const _reducer = MysteryCaseReducer();
final _startedAt = DateTime.utc(2026, 1, 1, 12);

MysteryCase _caseFile({int outdoorThreshold = 200}) => MysteryCase(
      id: 'case-1',
      source: CaseSource.anubisLostSoulInvestigation,
      category: CaseCategory('lost-soul'),
      difficulty: CaseDifficulty(2),
      durationMinutes: 15,
      discoverySteps: [
        DiscoveryStep(
          id: 'indoor-clue',
          ordinal: 1,
          instruction: 'Inspect the case file.',
          evidence: EvidenceItem(id: 'papyrus-mark', fact: 'A mark is found.'),
          xpTier: CaseXpTier.smallClue,
          scarabReward: 10,
        ),
        DiscoveryStep(
          id: 'outdoor-clue',
          ordinal: 2,
          instruction: 'Inspect a nearby public path.',
          evidence: EvidenceItem(id: 'trail-mark', fact: 'A trail is found.'),
          xpTier: CaseXpTier.majorDiscovery,
          scarabReward: 25,
          trackedDistanceThresholdMeters: outdoorThreshold,
        ),
      ],
      theoryChoices: [
        TheoryChoice(id: 'correct-theory', label: 'The true theory.'),
        TheoryChoice(id: 'wrong-theory', label: 'The false theory.'),
      ],
      correctTheoryChoiceId: 'correct-theory',
      finalResolution: FinalResolution('The case is resolved.'),
      rewards: CaseRewardConfiguration(completionScarabReward: 50),
      contentVersion: 'v1',
    );

CaseDistanceObservation _distance({
  bool activeSession = true,
  int acceptedMeters = 0,
}) =>
    CaseDistanceObservation(
      hasActiveExplorationSession: activeSession,
      acceptedDistanceMeters: acceptedMeters,
    );

ActiveCase _startedCase({int baseline = 1000, int outdoorThreshold = 200}) =>
    _reducer
        .start(
          activeCase: null,
          caseFile: _caseFile(outdoorThreshold: outdoorThreshold),
          acceptedDistanceMeters: baseline,
          startedAt: _startedAt,
        )
        .activeCase!;

ActiveCase _completedCase() {
  final active = _startedCase();
  final indoor = _reducer.investigate(
    activeCase: active,
    stepId: 'indoor-clue',
    distance: _distance(acceptedMeters: 1000),
    completedAt: _startedAt,
  );
  return _reducer
      .investigate(
        activeCase: indoor.activeCase,
        stepId: 'outdoor-clue',
        distance: _distance(acceptedMeters: 1200),
        completedAt: _startedAt,
      )
      .activeCase!;
}

void main() {
  test('starts exactly one case and captures accepted-distance baseline', () {
    final first = _reducer.start(
      activeCase: null,
      caseFile: _caseFile(),
      acceptedDistanceMeters: 432,
      startedAt: _startedAt,
    );
    final duplicate = _reducer.start(
      activeCase: first.activeCase,
      caseFile: _caseFile(outdoorThreshold: 500),
      acceptedDistanceMeters: 999,
      startedAt: _startedAt.add(const Duration(minutes: 1)),
    );

    expect(first.outcome, MysteryCaseTransitionOutcome.started);
    expect(first.activeCase!.distanceBaselineMeters, 432);
    expect(duplicate.outcome, MysteryCaseTransitionOutcome.activeCaseExists);
    expect(identical(duplicate.activeCase, first.activeCase), isTrue);
  });

  test('indoor steps are immediately available and outdoor gates use baseline',
      () {
    final active = _startedCase(baseline: 1000, outdoorThreshold: 200);

    expect(
      _reducer.stepAvailability(activeCase: active, distance: _distance()),
      [CaseStepAvailability.available, CaseStepAvailability.unavailable],
    );
    expect(
      _reducer.availabilityFor(
        activeCase: active,
        step: active.caseFile.discoverySteps[1],
        distance: _distance(acceptedMeters: 1200),
      ),
      CaseStepAvailability.available,
    );
    expect(
      _reducer.availabilityFor(
        activeCase: active,
        step: active.caseFile.discoverySteps[1],
        distance: _distance(activeSession: false, acceptedMeters: 2000),
      ),
      CaseStepAvailability.unavailable,
    );
  });

  test('outdoor availability begins exactly at every supported threshold', () {
    for (final threshold in [100, 200, 500, 1000]) {
      final active = _startedCase(baseline: 50, outdoorThreshold: threshold);
      final step = active.caseFile.discoverySteps[1];

      expect(
        _reducer.availabilityFor(
          activeCase: active,
          step: step,
          distance: _distance(acceptedMeters: 50 + threshold - 1),
        ),
        CaseStepAvailability.unavailable,
        reason: 'below $threshold meters',
      );
      expect(
        _reducer.availabilityFor(
          activeCase: active,
          step: step,
          distance: _distance(acceptedMeters: 50 + threshold),
        ),
        CaseStepAvailability.available,
        reason: 'at $threshold meters',
      );
    }
  });

  test('only an available Investigate records evidence and fixed rewards once',
      () {
    final active = _startedCase();
    final unavailable = _reducer.investigate(
      activeCase: active,
      stepId: 'outdoor-clue',
      distance: _distance(acceptedMeters: 1199),
      completedAt: _startedAt,
    );
    final unknown = _reducer.investigate(
      activeCase: active,
      stepId: 'missing-clue',
      distance: _distance(acceptedMeters: 2000),
      completedAt: _startedAt,
    );
    final completed = _reducer.investigate(
      activeCase: active,
      stepId: 'indoor-clue',
      distance: _distance(acceptedMeters: 1000),
      completedAt: _startedAt,
    );
    final replay = _reducer.investigate(
      activeCase: completed.activeCase,
      stepId: 'indoor-clue',
      distance: _distance(acceptedMeters: 1000),
      completedAt: _startedAt.add(const Duration(minutes: 1)),
    );

    expect(unavailable.outcome, MysteryCaseTransitionOutcome.stepUnavailable);
    expect(unavailable.activeCase!.evidenceIds, isEmpty);
    expect(unknown.outcome, MysteryCaseTransitionOutcome.unknownStep);
    expect(completed.activeCase!.evidenceIds, {'papyrus-mark'});
    expect(completed.xpAward!.amount, 50);
    expect(
        completed.xpAward!.idempotencyKey, 'case:case-1:step:indoor-clue:xp');
    expect(completed.scarabReward!.idempotencyKey,
        'case:case-1:step:indoor-clue:scarabs');
    expect(replay.outcome, MysteryCaseTransitionOutcome.stepAlreadyCompleted);
    expect(replay.activeCase!.xpAwards, hasLength(1));
    expect(replay.activeCase!.progressXp.value, 50);
  });

  test(
      'theories remain hidden until all evidence and only correct theory resolves',
      () {
    final active = _startedCase();
    final early = _reducer.selectTheory(
      activeCase: active,
      theoryChoiceId: 'correct-theory',
    );
    final allEvidence = _completedCase();
    final incorrect = _reducer.resolve(
      activeCase: allEvidence,
      theoryChoiceId: 'wrong-theory',
      resolvedAt: _startedAt,
    );
    final selected = _reducer.selectTheory(
      activeCase: allEvidence,
      theoryChoiceId: 'correct-theory',
    );
    final resolved = _reducer.resolve(
      activeCase: selected.activeCase,
      theoryChoiceId: 'correct-theory',
      resolvedAt: _startedAt.add(const Duration(minutes: 10)),
    );

    expect(_reducer.availableTheories(active), isEmpty);
    expect(early.outcome, MysteryCaseTransitionOutcome.theoryUnavailable);
    expect(early.activeCase, same(active));
    expect(_reducer.availableTheories(allEvidence), hasLength(2));
    expect(incorrect.outcome, MysteryCaseTransitionOutcome.incorrectTheory);
    expect(incorrect.activeCase, same(allEvidence));
    expect(selected.activeCase!.selectedTheoryChoiceId, 'correct-theory');
    expect(resolved.outcome, MysteryCaseTransitionOutcome.resolved);
    expect(resolved.activeCase, isNull);
    expect(
        resolved.resolvedCase!.finalResolution.text, 'The case is resolved.');
    expect(resolved.xpAward!.tier, CaseXpTier.caseCompletion);
    expect(resolved.xpAward!.amount, 500);
    expect(resolved.scarabReward!.idempotencyKey,
        'case:case-1:completion:scarabs');
    expect(resolved.resolvedCase!.progressXp.value, 800);
  });

  test('abandonment closes without resolution or completion rewards', () {
    final abandoned = _reducer.abandon(activeCase: _completedCase());

    expect(abandoned.outcome, MysteryCaseTransitionOutcome.abandoned);
    expect(abandoned.activeCase, isNull);
    expect(abandoned.resolvedCase, isNull);
    expect(abandoned.xpAward, isNull);
    expect(abandoned.scarabReward, isNull);
  });

  test('reward identities are deterministic and case XP stays case-local', () {
    final active = _startedCase();
    final completed = _reducer.investigate(
      activeCase: active,
      stepId: 'indoor-clue',
      distance: _distance(acceptedMeters: 1000),
      completedAt: _startedAt,
    );

    expect(
      MysteryCaseReducer.stepXpAwardId('case-1', 'indoor-clue'),
      completed.xpAward!.idempotencyKey,
    );
    expect(
      MysteryCaseReducer.completionXpAwardId('case-1'),
      'case:case-1:completion:xp',
    );
    expect(
      CaseXpTier.values.map((tier) => tier.xpAmount),
      [50, 100, 250, 500],
    );
    expect(completed.activeCase!.progressXp.value, 50);
    expect(completed.activeCase!.xpAwards.single.tier, CaseXpTier.smallClue);
  });
}
