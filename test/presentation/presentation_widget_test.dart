import 'package:chronos_of_the_nile/application/consent_controller.dart';
import 'package:chronos_of_the_nile/application/judgment_controller.dart';
import 'package:chronos_of_the_nile/application/mystery_case_controller.dart';
import 'package:chronos_of_the_nile/application/privacy_controller.dart';
import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/scarab_ledger.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/presentation/chronos_app.dart';
import 'package:chronos_of_the_nile/presentation/pixel_art.dart';
import 'package:chronos_of_the_nile/presentation/presentation_controller.dart';
import 'package:chronos_of_the_nile/presentation/presentation_ports.dart';
import 'package:chronos_of_the_nile/platform/tracking_platform_port.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
      'consent disclosure appears before permissions and names data use',
      (tester) async {
    await tester.pumpWidget(_testApp(_ports(snapshot: GameSnapshot())));
    await tester.pumpAndSettle();

    expect(find.text('Consent before tracking'), findsOneWidget);
    expect(find.textContaining('precise location samples'), findsOneWidget);
    expect(find.textContaining('stored locally'), findsOneWidget);
    final permissionButton =
        find.widgetWithText(FilledButton, 'Request tracking permissions');
    await tester.scrollUntilVisible(permissionButton, 200);
    expect(permissionButton, findsOneWidget);
  });

  testWidgets('safety reminder appears before the tracking start port runs',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    var starts = 0;
    final snapshot = GameSnapshot(
      consentRecord: ConsentRecord(
        shownAt: DateTime.utc(2024),
        sharingDecision: SharingDecision.declined,
        sharingDecisionAt: DateTime.utc(2024),
      ),
    );
    await tester.pumpWidget(_testApp(_ports(
      snapshot: snapshot,
      onStart: (_) async {
        starts++;
        return SessionStartResult.started(ExplorationSession(
          id: 'session-1',
          status: SessionStatus.active,
          startedAt: DateTime.utc(2024),
        ));
      },
    )));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Start exploration'));
    await tester.pump();
    expect(starts, 0);
    expect(find.text('Safety reminder'), findsOneWidget);
    expect(find.textContaining('Prioritize your surroundings'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('I understand, start tracking'));
    await tester.pumpAndSettle();
    expect(starts, 1);
  });

  testWidgets('interactive control exposes name, state, and 44 pixel target',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: AccessibleActionButton(
          label: 'Test action',
          stateDescription: 'Ready',
          onPressed: () {},
        ),
      ),
    ));

    final semantics = tester.getSemantics(find.bySemanticsLabel('Test action'));
    expect(semantics.label, 'Test action');
    expect(semantics.value, 'Ready');
    expect(
        tester.getSize(find.widgetWithText(FilledButton, 'Test action')).height,
        greaterThanOrEqualTo(44));
  });

  testWidgets('committed journey ledger and judgment values render',
      (tester) async {
    final tracking = TrackingStateSnapshot(
      sessionId: 'session-1',
      territoryProgress: 'Memphis',
      journeyStageId: 'nile-1',
      journeyProgress: 12,
      dailyStepTotalDate: DateTime(2024, 1, 1),
      dailyStepTotal: 20,
      discoveredTerritoryCells: const ['cell-a', 'cell-b'],
    );
    final judgment = AnubisJudgment(
      id: 'judgment-1',
      triggerDates: [
        DateTime(2024, 1, 1),
        DateTime(2024, 1, 2),
        DateTime(2024, 1, 3)
      ],
      issuedAt: DateTime.utc(2024, 1, 4),
    );
    final snapshot = GameSnapshot(
      trackingState: tracking,
      transactions: [
        ScarabTransaction(
          id: 'ledger-1',
          amount: 10,
          reason: 'Exploration reward',
          completedAt: DateTime.utc(2024, 1, 1),
          idempotencyKey: 'ledger-1',
        ),
      ],
    );
    await tester.pumpWidget(_testApp(_ports(
      snapshot: snapshot,
      judgment: JudgmentRestorationState(
        latestJudgment: judgment,
        heartWeightCount: 0,
      ),
      journey: const JourneyProgressView(
        stageId: 'nile-1',
        completedProgress: 12,
        remainingProgress: 88,
        isAvailable: true,
      ),
    )));
    await tester.pumpAndSettle();

    expect(find.textContaining('2 territory cells discovered'), findsWidgets);
    await _openScreen(tester, 'Journey');
    expect(find.textContaining('Journey progress:'), findsOneWidget);
    expect(find.textContaining('Remaining 88'), findsWidgets);
    await _openScreen(tester, 'Scarab ledger');
    expect(find.textContaining('Scarab balance:'), findsOneWidget);
    expect(find.textContaining('10 Scarabs'), findsWidgets);
    await _openScreen(tester, 'Anubis judgment');
    expect(find.textContaining('Anubis judgment state:'), findsOneWidget);
    expect(find.textContaining('2024-01-01, 2024-01-02, 2024-01-03'),
        findsWidgets);
  });

  testWidgets('avatar customizer updates the displayed player style',
      (tester) async {
    await tester.pumpWidget(_testApp(_ports(snapshot: GameSnapshot())));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Avatar');
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is PixelCharacter &&
            widget.label == 'Your customized explorer avatar, Front view',
      ),
      findsOneWidget,
    );
    expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Lapis'))
            .selected,
        isTrue);

    final linenChip = find.widgetWithText(ChoiceChip, 'Linen');
    await tester.scrollUntilVisible(linenChip, 200);
    await tester.tap(linenChip);
    await tester.pump();
    expect(tester.widget<ChoiceChip>(linenChip).selected, isTrue);
    expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Lapis'))
            .selected,
        isFalse);
  });

  testWidgets('avatar view tabs and reset change the rendered direction',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AvatarScreen(
            avatarStyle: AvatarStyle.defaults,
            onStyleChanged: (_) {},
          ),
        ),
      ),
    );

    await tester.tap(find.text('Side'));
    await tester.pump();
    expect(
      tester.widget<PixelCharacter>(find.byType(PixelCharacter)).avatarView,
      AvatarView.side,
    );

    await tester.tap(find.byTooltip('Reset avatar view to front'));
    await tester.pump();
    expect(
      tester.widget<PixelCharacter>(find.byType(PixelCharacter)).avatarView,
      AvatarView.front,
    );
  });
  testWidgets('exploration map exposes location and territory controls',
      (tester) async {
    final location = ValidLocationSample(
      timestamp: DateTime.utc(2024),
      latitude: 30.0444,
      longitude: 31.2357,
      accuracyMeters: 8,
      speedKph: 4,
    );
    final snapshot = GameSnapshot(
      trackingState: TrackingStateSnapshot(
        sessionId: 'session-1',
        territoryProgress: 'territory:3479:3504',
        journeyStageId: 'nile-1',
        journeyProgress: 0,
        dailyStepTotalDate: DateTime.utc(2024),
        dailyStepTotal: 0,
        latestValidLocation: location,
        discoveredTerritoryCells: const ['territory:3479:3504'],
      ),
    );
    final controller = PresentationController(_ports(snapshot: snapshot));
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ExplorationScreen(
            state: PresentationState.initial().copyWith(snapshot: snapshot),
            controller: controller,
          ),
        ),
      ),
    );

    expect(find.byTooltip('Zoom in'), findsOneWidget);
    expect(find.byTooltip('Zoom out'), findsOneWidget);
    expect(find.byTooltip('Center on my location'), findsOneWidget);
    expect(find.text('Territories'), findsOneWidget);
  });
  testWidgets(
      'Anubis transition renders as an immediate state change with reduced motion',
      (tester) async {
    final state = PresentationState.initial();
    await tester.pumpWidget(MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child:
          MaterialApp(home: Scaffold(body: AnubisJudgmentScreen(state: state))),
    ));

    expect(find.byType(AnimatedSwitcher), findsNothing);
    expect(find.byType(TweenAnimationBuilder<double>), findsNothing);
    await tester.scrollUntilVisible(
      find.textContaining('Anubis judgment state:'),
      200,
    );
    expect(find.textContaining('Anubis judgment state:'), findsOneWidget);
  });

  testWidgets(
      'icon, dialog, and choice controls expose state and touch targets',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Column(children: [
          AccessibleIconButton(
            label: 'Refresh saved game state',
            stateDescription: 'Loads committed state',
            icon: Icons.refresh,
            onPressed: () {},
          ),
          AccessibleDialogActionButton(
            label: 'Confirm action',
            stateDescription: 'Ready to confirm',
            onPressed: () {},
          ),
        ]),
      ),
    ));

    expect(
      tester
          .getSemantics(find.bySemanticsLabel('Refresh saved game state'))
          .value,
      'Loads committed state',
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Confirm action')).value,
      'Ready to confirm',
    );
    expect(
      tester.getSize(find.byType(IconButton)).height,
      greaterThanOrEqualTo(44),
    );
    expect(
      tester
          .getSize(find.widgetWithText(FilledButton, 'Confirm action'))
          .height,
      greaterThanOrEqualTo(44),
    );

    await tester.pumpWidget(_testApp(_ports(snapshot: GameSnapshot())));
    await tester.pumpAndSettle();
    await _openScreen(tester, 'Avatar');
    final lapisChip = find.widgetWithText(ChoiceChip, 'Lapis');
    await tester.scrollUntilVisible(lapisChip, 200);
    expect(tester.getSemantics(find.bySemanticsLabel('Robe: Lapis')).value,
        'Selected');
    expect(tester.getSize(lapisChip).height, greaterThanOrEqualTo(44));
  });

  testWidgets('case files render player-safe evidence, rewards, and archive',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final caseFile = _caseFile();
    final mysteryCase = MysteryCasePresentation.fromState(
      offer: MysteryCaseOfferPresentation.fallback(),
      activeCase: ActiveCase(
        caseFile: caseFile,
        startedAt: DateTime.utc(2026),
        distanceBaselineMeters: 0,
        completedStepIds: const ['clue-one', 'clue-two'],
        evidenceIds: const ['evidence-one', 'evidence-two'],
        xpAwards: [
          CaseXpAward(
            idempotencyKey: 'xp-one',
            tier: CaseXpTier.smallClue,
            completedAt: DateTime.utc(2026),
          ),
          CaseXpAward(
            idempotencyKey: 'xp-two',
            tier: CaseXpTier.mediumClue,
            completedAt: DateTime.utc(2026),
          ),
        ],
      ),
    );
    final archive = MysteryCaseArchivePresentation([
      ResolvedCaseFile(
        caseFile: caseFile,
        completedEvidenceIds: const ['evidence-one', 'evidence-two'],
        finalResolution: FinalResolution('The stolen heart was returned.'),
        xpAwards: [
          CaseXpAward(
            idempotencyKey: 'xp-completion',
            tier: CaseXpTier.caseCompletion,
            completedAt: DateTime.utc(2026),
          ),
        ],
        appliedScarabRewardIds: const ['scarab-completion'],
        scarabRewardReceipts: [
          CaseScarabRewardReceipt(
            idempotencyKey: 'scarab-completion',
            amount: 7,
            completedAt: DateTime.utc(2026),
          ),
        ],
        resolvedAt: DateTime.utc(2026),
      ),
    ]);
    var abandonCalls = 0;
    await tester.pumpWidget(_testApp(_ports(
      snapshot: GameSnapshot(),
      mysteryCase: mysteryCase,
      archive: archive,
      onAbandon: () async {
        abandonCalls++;
        return MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.abandoned,
          presentation: MysteryCasePresentation.empty(),
        );
      },
    )));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Case files');
    final openArchive = find.bySemanticsLabel('Open case archive');
    await tester.scrollUntilVisible(openArchive, 200);
    await tester.tap(openArchive);
    await tester.pumpAndSettle();
    expect(find.text('Source: Anubis · Lost soul investigation'),
        findsNWidgets(2));
    expect(find.text('Duration: 15 minutes'), findsNWidgets(2));
    expect(find.text('Clue 1: Completed.'), findsOneWidget);
    expect(find.text('Instruction: Inspect a nearby public walkway.'),
        findsOneWidget);
    expect(find.text('Evidence: A papyrus seal.'), findsOneWidget);
    expect(find.text('Clue 2: Completed.'), findsOneWidget);
    expect(find.text('Instruction: Review the public path notes.'),
        findsOneWidget);
    expect(find.text('Evidence: Jackal tracks.'), findsOneWidget);
    expect(find.text('THEORIES'), findsOneWidget);
    expect(find.text('Case XP: 150'), findsOneWidget);
    expect(find.text('Final resolution: The stolen heart was returned.'),
        findsOneWidget);
    expect(find.text('Case XP: 500'), findsOneWidget);
    expect(find.text('Recorded Scarab rewards: 7 Scarabs'), findsOneWidget);

    final abandon = find.bySemanticsLabel('Abandon case case-archive-test');
    await tester.scrollUntilVisible(abandon, 200);
    await tester.tap(abandon);
    await tester.pump();
    expect(find.text('Abandon case case-archive-test?'), findsOneWidget);
    expect(find.textContaining('No final resolution or completion reward'),
        findsOneWidget);
    final confirm =
        find.bySemanticsLabel('Confirm abandon case case-archive-test');
    await tester.scrollUntilVisible(confirm, 200);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(abandonCalls, 1);
  });

  testWidgets(
      'case files render ordered clue state and investigate only available clues',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final caseFile = _orderedClueCase();
    final mysteryCase = MysteryCasePresentation.fromState(
      offer: MysteryCaseOfferPresentation.fallback(),
      activeCase: ActiveCase(
        caseFile: caseFile,
        startedAt: DateTime.utc(2026),
        distanceBaselineMeters: 0,
        completedStepIds: const ['clue-three'],
        evidenceIds: const ['evidence-three'],
      ),
      clueDistance: CaseDistanceObservation(
        hasActiveExplorationSession: false,
        acceptedDistanceMeters: 0,
      ),
    );
    String? investigatedId;
    await tester.pumpWidget(_testApp(_ports(
      snapshot: GameSnapshot(),
      mysteryCase: mysteryCase,
      onInvestigate: (stepId) async {
        investigatedId = stepId;
        return MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.stepCompleted,
          presentation: mysteryCase,
        );
      },
    )));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Case files');
    final unavailable = find.text(
        'Clue 1: Unavailable. Continue safe exploration before investigating.');
    final available = find.text('Clue 2: Available to investigate.');
    final completed = find.text('Clue 3: Completed.');
    await tester.scrollUntilVisible(completed, 200);
    expect(unavailable, findsOneWidget);
    expect(available, findsOneWidget);
    expect(completed, findsOneWidget);
    expect(
      tester.getTopLeft(unavailable).dy,
      lessThan(tester.getTopLeft(available).dy),
    );
    expect(
      tester.getTopLeft(available).dy,
      lessThan(tester.getTopLeft(completed).dy),
    );
    expect(find.text('Instruction: Inspect a generic public trail.'),
        findsOneWidget);
    expect(find.text('Evidence: A recovered feather.'), findsOneWidget);
    expect(find.bySemanticsLabel('Investigate clue 2'), findsOneWidget);
    expect(find.bySemanticsLabel('Investigate clue 1'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Investigate clue 2'));
    await tester.pumpAndSettle();
    expect(investigatedId, 'clue-two');
  });
}

MysteryCase _orderedClueCase() => MysteryCase(
      id: 'case-ordered-clues',
      source: CaseSource.anubisLostSoulInvestigation,
      category: CaseCategory('lost-souls'),
      difficulty: CaseDifficulty(2),
      durationMinutes: 15,
      discoverySteps: [
        DiscoveryStep(
          id: 'clue-three',
          ordinal: 3,
          instruction: 'Review a generic public marker.',
          evidence: EvidenceItem(
            id: 'evidence-three',
            fact: 'A recovered feather.',
          ),
          xpTier: CaseXpTier.smallClue,
          scarabReward: 3,
        ),
        DiscoveryStep(
          id: 'clue-one',
          ordinal: 1,
          instruction: 'Inspect a generic public trail.',
          evidence: EvidenceItem(id: 'evidence-one', fact: 'A sealed note.'),
          xpTier: CaseXpTier.smallClue,
          scarabReward: 3,
          trackedDistanceThresholdMeters: 100,
        ),
        DiscoveryStep(
          id: 'clue-two',
          ordinal: 2,
          instruction: 'Examine a generic public walkway.',
          evidence: EvidenceItem(id: 'evidence-two', fact: 'A reed fragment.'),
          xpTier: CaseXpTier.mediumClue,
          scarabReward: 4,
        ),
      ],
      theoryChoices: [
        TheoryChoice(id: 'theory-one', label: 'The scribe lied.')
      ],
      correctTheoryChoiceId: 'theory-one',
      finalResolution: FinalResolution('The stolen heart was returned.'),
      rewards: CaseRewardConfiguration(completionScarabReward: 7),
      contentVersion: '1',
    );

MysteryCase _caseFile() => MysteryCase(
      id: 'case-archive-test',
      source: CaseSource.anubisLostSoulInvestigation,
      category: CaseCategory('lost-souls'),
      difficulty: CaseDifficulty(2),
      durationMinutes: 15,
      discoverySteps: [
        DiscoveryStep(
          id: 'clue-one',
          ordinal: 1,
          instruction: 'Inspect a nearby public walkway.',
          evidence: EvidenceItem(id: 'evidence-one', fact: 'A papyrus seal.'),
          xpTier: CaseXpTier.smallClue,
          scarabReward: 3,
        ),
        DiscoveryStep(
          id: 'clue-two',
          ordinal: 2,
          instruction: 'Review the public path notes.',
          evidence: EvidenceItem(id: 'evidence-two', fact: 'Jackal tracks.'),
          xpTier: CaseXpTier.mediumClue,
          scarabReward: 4,
        ),
      ],
      theoryChoices: [
        TheoryChoice(id: 'theory-one', label: 'The scribe lied.')
      ],
      correctTheoryChoiceId: 'theory-one',
      finalResolution: FinalResolution('The stolen heart was returned.'),
      rewards: CaseRewardConfiguration(completionScarabReward: 7),
      contentVersion: '1',
    );

Widget _testApp(PresentationPorts ports) => ProviderScope(
      overrides: [presentationPortsProvider.overrideWithValue(ports)],
      child: const ChronosApp(),
    );

PresentationPorts _ports({
  required GameSnapshot snapshot,
  JudgmentRestorationState? judgment,
  JourneyProgressView? journey,
  MysteryCasePresentation? mysteryCase,
  MysteryCaseArchivePresentation? archive,
  Future<MysteryCaseCommandResult> Function()? onAbandon,
  Future<MysteryCaseCommandResult> Function(String stepId)? onInvestigate,
  Future<SessionStartResult> Function(String sessionId)? onStart,
}) =>
    PresentationPorts(
      readSnapshot: () async => snapshot,
      readQuest: () async => QuestPresentation.fallback(),
      selectQuestChoice: (_) async => QuestSelectionResult(
        outcome: QuestSelectionOutcome.questUnavailable,
        presentation: QuestPresentation.fallback(),
      ),
      requestQuest: () async => QuestPresentation.fallback(),
      readMysteryCase: () async =>
          mysteryCase ?? MysteryCasePresentation.empty(),
      requestMysteryCase: () async => MysteryCaseRequestResult(
        presentation: MysteryCasePresentation.empty(),
      ),
      startMysteryCase: (_) async => MysteryCaseCommandResult(
        outcome: MysteryCaseCommandOutcome.noActiveCase,
        presentation: MysteryCasePresentation.empty(),
      ),
      investigateMysteryCaseStep: onInvestigate ??
          (_) async => MysteryCaseCommandResult(
                outcome: MysteryCaseCommandOutcome.noActiveCase,
                presentation: MysteryCasePresentation.empty(),
              ),
      selectMysteryCaseTheory: (_) async => MysteryCaseCommandResult(
        outcome: MysteryCaseCommandOutcome.noActiveCase,
        presentation: MysteryCasePresentation.empty(),
      ),
      abandonMysteryCase: onAbandon ??
          () async => MysteryCaseCommandResult(
                outcome: MysteryCaseCommandOutcome.noActiveCase,
                presentation: MysteryCasePresentation.empty(),
              ),
      readMysteryCaseArchive: () async =>
          archive ?? MysteryCaseArchivePresentation(const []),
      recordSteps: (_) async => null,
      recordExercise: (_) async => null,
      purchase: (_) async => ScarabPurchaseReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: ScarabLedgerView.fromSnapshot(snapshot),
      ),
      tithe: (_) async => ScarabTitheReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: ScarabLedgerView.fromSnapshot(snapshot),
      ),
      readSensitiveData: (_) async => const [],
      prepareShare: (
              {required categories, required recipient, required purpose}) =>
          SensitiveDataShareConfirmation(
        categories: categories,
        recipient: recipient,
        purpose: purpose,
      ),
      confirmShare: (confirmation) async =>
          PrivacyShareResult.declined(confirmation),
      declineShare: (confirmation) async =>
          PrivacyShareResult.declined(confirmation),
      deleteSelectedData: (_) async =>
          SensitiveDataDeletionResult(deleted: const []),
      presentConsentScreen: () => chronosConsentDisclosure,
      readJudgment: () async =>
          judgment ??
          const JudgmentRestorationState(
            latestJudgment: null,
            heartWeightCount: 0,
          ),
      readLocalOnly: () async => true,
      projectJourney: (_) => journey ?? const JourneyProgressView.unavailable(),
      recordSharingDecision: (_) async {},
      requestPermissions: () async => const PermissionRequestResult.blocked(
        PermissionRequestBlockReason.consentDisclosureRequired,
      ),
      evaluateTrackingCapability: () async =>
          const TrackingCapability(locationPermissionGranted: false),
      requestBackgroundTrackingPermission: () async =>
          const BackgroundTrackingPermissionRequestResult(
        capability: TrackingCapability(locationPermissionGranted: false),
      ),
      startSession: onStart ??
          (_) async => const SessionStartResult.blocked(
                SessionStartBlockReason.consentDisclosureRequired,
              ),
      endSession: (_) async => const SessionEndResult(
        didEnd: false,
        reason: SessionEndReason.playerEnded,
      ),
      backgroundInterruptions:
          const Stream<BackgroundCapabilityInterruption>.empty(),
      committedChanges: const Stream<void>.empty(),
    );

Future<void> _openScreen(WidgetTester tester, String label) async {
  await tester.tap(find.byIcon(Icons.menu));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}
