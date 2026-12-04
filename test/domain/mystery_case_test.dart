import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, Object?> validCandidate({
  String source = 'anubisLostSoulInvestigation',
  bool includeOutdoorStep = true,
  int durationMinutes = 15,
  int outdoorThreshold = 200,
  int stepReward = 50,
  int completionReward = 500,
}) {
  final content = switch (source) {
    'anubisLostSoulInvestigation' => (
        category: 'lost-soul',
        instruction:
            'Inspect a nearby public path for Anubis and a jackal mark.',
        evidence: 'Anubis guards the lost soul in the Duat.',
        theory: 'A jackal guardian protected the lost soul.',
        resolution: 'Anubis returned the lost soul to the Duat.',
      ),
    'thothKnowledgeMystery' => (
        category: 'records',
        instruction: 'Inspect a nearby public path for Thoth’s papyrus.',
        evidence: 'A Thoth hieroglyph names the missing record.',
        theory: 'A scribe concealed Thoth’s record.',
        resolution: 'Thoth’s record solves the riddle.',
      ),
    'raOrderExplorationGame' => (
        category: 'solar-order',
        instruction: 'Inspect an open public square for Ra’s solar sign.',
        evidence: 'Ra’s sunlight restores maat and order.',
        theory: 'Ra’s solar order reveals the clue.',
        resolution: 'Ra restores order at sunrise.',
      ),
    'setChaosMisdirectionCase' => (
        category: 'misdirection',
        instruction:
            'Inspect a nearby public walkway for Set’s false evidence.',
        evidence: 'Set’s chaos planted false evidence.',
        theory: 'Set used misdirection to hide the clue.',
        resolution: 'Set’s false evidence exposed the chaos.',
      ),
    _ => throw ArgumentError.value(source, 'source'),
  };
  final steps = <Map<String, Object?>>[
    {
      'id': 'notice-mark',
      'ordinal': 1,
      'instruction': content.instruction,
      'evidence': {'id': 'mark', 'fact': content.evidence},
      'xpTier': 'smallClue',
      'scarabReward': stepReward,
    },
    {
      'id': 'trace-path',
      'ordinal': 2,
      'instruction': content.instruction,
      'evidence': {'id': 'trail', 'fact': content.evidence},
      'xpTier': 'majorDiscovery',
      'scarabReward': stepReward,
      if (includeOutdoorStep)
        'trackedDistanceThresholdMeters': outdoorThreshold,
    },
  ];
  return {
    'caseSource': source,
    'caseCategory': content.category,
    'caseDifficulty': 2,
    'durationMinutes': durationMinutes,
    'contentVersion': 'v1',
    'discoverySteps': steps,
    'theoryChoices': [
      {'id': 'theory-a', 'label': content.theory},
      {'id': 'theory-b', 'label': content.theory},
    ],
    'correctTheoryChoiceId': 'theory-a',
    'finalResolution': content.resolution,
    'completionScarabReward': completionReward,
  };
}

const _validator = CasePayloadValidator();

ClosedCaseMetadata _closedCase({
  required int day,
  required CaseSource source,
  required String category,
  required CaseClosureKind closureKind,
}) =>
    ClosedCaseMetadata(
      source: source,
      category: CaseCategory(category),
      difficulty: CaseDifficulty(2),
      closureKind: closureKind,
      closedAt: DateTime.utc(2025, 1, 1).add(Duration(days: day)),
    );

void main() {
  test('validator accepts the exact bounded Egyptian case contract', () {
    final result =
        _validator.validateCandidate(validCandidate(), caseId: 'case-1');

    expect(result.isAccepted, isTrue);
    expect(result.rejectionReason, isNull);
    expect(result.caseFile?.id, 'case-1');
    expect(result.caseFile?.discoverySteps.map((step) => step.ordinal), [1, 2]);
    expect(result.caseFile?.rewards.completionScarabReward, 500);
    expect(CaseXpTier.majorDiscovery.xpAmount, 250);
    expect(CaseXpTier.caseCompletion.xpAmount, 500);
  });

  test('validator enforces the Egyptian vocabulary for every divine source',
      () {
    for (final source in CaseSource.values) {
      final result = _validator.validateCandidate(
        validCandidate(source: source.name),
        caseId: 'case-${source.name}',
      );
      expect(result.isAccepted, isTrue, reason: source.name);
    }
  });

  test('validator rejects prohibited and non-Egyptian themes by reason only',
      () {
    final prohibited = validCandidate();
    final nonEgyptian = validCandidate();
    ((prohibited['discoverySteps']! as List<Object?>).first
            as Map<String, Object?>)['instruction'] =
        'Describe detailed gore beside Anubis.’';
    ((nonEgyptian['discoverySteps']! as List<Object?>).first
            as Map<String, Object?>)['instruction'] =
        'Ask Zeus about Anubis on a nearby public path.';

    expect(
      _validator
          .validateCandidate(prohibited, caseId: 'case-prohibited')
          .rejectionReason,
      CaseRejectionReason.unsafeContent,
    );
    expect(
      _validator
          .validateCandidate(nonEgyptian, caseId: 'case-theme')
          .rejectionReason,
      CaseRejectionReason.unsafeContent,
    );
  });

  test('validator rejects named, coordinate, and unsafe outdoor locations', () {
    for (final instruction in [
      'Walk to Central Park with Anubis.',
      'Walk to 30.2672, -97.7431 with Anubis.',
      'Cross rail tracks to find Anubis.',
      'Inspect a nearby alley for Anubis.',
    ]) {
      final candidate = validCandidate();
      ((candidate['discoverySteps']! as List<Object?>)[1]
          as Map<String, Object?>)['instruction'] = instruction;
      expect(
        _validator
            .validateCandidate(candidate,
                caseId: 'case-location-${instruction.length}')
            .rejectionReason,
        CaseRejectionReason.unsafeOutdoorLocation,
        reason: instruction,
      );
    }
  });

  test('validator retains structural boundaries and reason-only rejection', () {
    final minimum = _validator.validateCandidate(
      validCandidate(
        durationMinutes: 5,
        outdoorThreshold: 100,
        stepReward: 1,
        completionReward: 1,
      ),
      caseId: 'case-minimum',
    );
    final maximum = _validator.validateCandidate(
      validCandidate(
        durationMinutes: 30,
        outdoorThreshold: 1000,
        stepReward: 1000,
        completionReward: 1000,
      ),
      caseId: 'case-maximum',
    );
    final unexpected = validCandidate()..['untrusted'] = 'candidate prose';

    expect(minimum.isAccepted, isTrue);
    expect(maximum.isAccepted, isTrue);
    expect(
      _validator
          .validateCandidate(unexpected, caseId: 'case-unexpected')
          .rejectionReason,
      CaseRejectionReason.unexpectedFields,
    );
  });

  test('case value collections remain immutable', () {
    final caseFile = _validator
        .validateCandidate(validCandidate(), caseId: 'case-state')
        .caseFile!;
    final activeCase = ActiveCase(
      caseFile: caseFile,
      startedAt: DateTime.utc(2025),
      distanceBaselineMeters: 12,
      completedStepIds: ['notice-mark'],
    );

    expect(
      () => caseFile.discoverySteps.add(caseFile.discoverySteps.first),
      throwsUnsupportedError,
    );
    expect(
      () => activeCase.completedStepIds.add('trace-path'),
      throwsUnsupportedError,
    );
  });

  test('personalization profile projects only the bounded 10 and 20 windows',
      () {
    final history = List.generate(
        25,
        (index) => _closedCase(
              day: index,
              source: index >= 15
                  ? CaseSource.anubisLostSoulInvestigation
                  : CaseSource.thothKnowledgeMystery,
              category: index >= 20 ? 'lost-soul' : 'records',
              closureKind: index.isEven
                  ? CaseClosureKind.resolved
                  : CaseClosureKind.abandoned,
            ));
    final profile = PersonalizationProfile.fromClosedCases(
      closedCases: history,
      configuredCategories: [
        CaseCategory('lost-soul'),
        CaseCategory('records'),
        CaseCategory('misdirection')
      ],
      difficulty: CaseDifficulty(3),
    );

    expect(profile.sourceCounts[CaseSource.anubisLostSoulInvestigation], 10);
    expect(profile.sourceCounts[CaseSource.thothKnowledgeMystery], 0);
    expect(profile.categoryCounts,
        {'lost-soul': 5, 'records': 5, 'misdirection': 0});
    expect(profile.difficulty.value, 3);
    expect(profile.resolvedCount, 10);
    expect(profile.abandonedCount, 10);
  });

  test('GameSnapshot retains typed case state with no-case defaults', () {
    final noCaseSnapshot = GameSnapshot();
    expect(noCaseSnapshot.activeCase, isNull);
    expect(noCaseSnapshot.caseGenerationCacheEntry, isNull);
    expect(noCaseSnapshot.closedCaseMetadata, isEmpty);

    final caseFile = _validator
        .validateCandidate(validCandidate(), caseId: 'snapshot-case')
        .caseFile!;
    final activeCase = ActiveCase(
      caseFile: caseFile,
      startedAt: DateTime.utc(2025),
      distanceBaselineMeters: 20,
    );
    final offeredCase = CaseGenerationCacheEntry.offered(
      id: 'snapshot-offer',
      offeredCase: caseFile,
    );
    final closedCase = _closedCase(
      day: 2,
      source: CaseSource.anubisLostSoulInvestigation,
      category: 'lost-soul',
      closureKind: CaseClosureKind.resolved,
    );
    final snapshot = GameSnapshot(
      activeCase: activeCase,
      caseGenerationCacheEntry: offeredCase,
      closedCaseMetadata: [closedCase],
    );

    final copied = snapshot.copyWith();
    expect(copied.activeCase, same(activeCase));
    expect(copied.caseGenerationCacheEntry, same(offeredCase));
    expect(copied.closedCaseMetadata, [closedCase]);
    expect(
      () => copied.closedCaseMetadata.add(closedCase),
      throwsUnsupportedError,
    );

    final cleared = copied.copyWith(
      clearActiveCase: true,
      clearCaseGenerationCacheEntry: true,
    );
    expect(cleared.activeCase, isNull);
    expect(cleared.caseGenerationCacheEntry, isNull);
    expect(cleared.closedCaseMetadata, [closedCase]);
  });

  test('case request encoder emits only safe context and bounded aggregates',
      () {
    final profile = PersonalizationProfile.fromClosedCases(
      closedCases: [
        _closedCase(
            day: 1,
            source: CaseSource.anubisLostSoulInvestigation,
            category: 'lost-soul',
            closureKind: CaseClosureKind.resolved)
      ],
      configuredCategories: [
        CaseCategory('lost-soul'),
        CaseCategory('misdirection')
      ],
      difficulty: CaseDifficulty(2),
    );
    final encoded = const CaseRequestEncoder().encode(CaseGenerationContext(
      questContext: QuestContext(
        generalizedLocation:
            GeneralizedLocationContext.fromStoredCellId('grid1-${'0' * 64}'),
        journeyStageId: 'underworld-gate',
        journeyProgress: 4,
      ),
      personalization: profile,
    ));

    expect(encoded.keys, {
      'generalizedLocationCell',
      'journeyStageId',
      'journeyProgress',
      'personalization',
    });
    final personalization = encoded['personalization']! as Map;
    expect(personalization.keys, {
      'sourceCounts',
      'categoryCounts',
      'difficulty',
      'resolvedCount',
      'abandonedCount'
    });
    expect(
        personalization['categoryCounts'], {'lost-soul': 1, 'misdirection': 0});
    expect(encoded.toString(), isNot(contains('2025')));
    expect(encoded.toString(), isNot(contains('case-')));
    expect(encoded.toString(), isNot(contains('latitude')));
    expect(encoded.toString(), isNot(contains('credential')));
  });
}
