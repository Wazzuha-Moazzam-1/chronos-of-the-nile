import 'package:chronos_of_the_nile/application/consent_controller.dart';
import 'package:chronos_of_the_nile/application/judgment_controller.dart';
import 'package:chronos_of_the_nile/application/mystery_case_controller.dart';
import 'package:chronos_of_the_nile/application/privacy_controller.dart';
import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/scarab_ledger.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/presentation/presentation_controller.dart';
import 'package:chronos_of_the_nile/presentation/presentation_ports.dart';
import 'package:chronos_of_the_nile/platform/tracking_platform_port.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('load includes the committed player-safe mystery case projection',
      () async {
    final cases = _activeCasePresentation();
    var caseReads = 0;
    final controller = PresentationController(_ports(
      readMysteryCase: () async {
        caseReads++;
        return cases;
      },
    ));
    addTearDown(controller.dispose);

    await controller.load();

    expect(caseReads, 1);
    expect(controller.state.mysteryCase, same(cases));
    expect(
      controller.state.mysteryCase.activeCase!.caseSummary.caseId,
      'case-1',
    );
  });

  test('case commands use only displayed identifiers and explicit abandon',
      () async {
    final active = _activeCasePresentation();
    final archive = MysteryCaseArchivePresentation(const []);
    final command = MysteryCaseCommandResult(
      outcome: MysteryCaseCommandOutcome.stepCompleted,
      presentation: active,
    );
    var requested = 0;
    String? startedId;
    String? investigatedId;
    String? theoryId;
    var abandoned = 0;
    var archiveReads = 0;
    final controller = PresentationController(_ports(
      requestMysteryCase: () async {
        requested++;
        return MysteryCaseRequestResult(presentation: active);
      },
      startMysteryCase: (caseId) async {
        startedId = caseId;
        return MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.started,
          presentation: active,
        );
      },
      investigateMysteryCaseStep: (stepId) async {
        investigatedId = stepId;
        return command;
      },
      selectMysteryCaseTheory: (choiceId) async {
        theoryId = choiceId;
        return MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.incorrectTheory,
          presentation: active,
        );
      },
      abandonMysteryCase: () async {
        abandoned++;
        return MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.abandoned,
          presentation: MysteryCasePresentation.empty(),
        );
      },
      readMysteryCaseArchive: () async {
        archiveReads++;
        return archive;
      },
    ));
    addTearDown(controller.dispose);

    await controller.requestMysteryCase();
    await controller.startMysteryCase('case-1');
    await controller.investigateMysteryCaseStep('clue-1');
    await controller.selectMysteryCaseTheory('theory-1');
    expect(requested, 1);
    expect(startedId, 'case-1');
    expect(investigatedId, 'clue-1');
    expect(theoryId, 'theory-1');

    await controller.confirmMysteryCaseAbandonment();
    expect(abandoned, 0);
    controller.requestMysteryCaseAbandonment();
    expect(controller.state.mysteryCaseAbandonmentConfirmationVisible, isTrue);
    await controller.confirmMysteryCaseAbandonment();
    expect(abandoned, 1);
    expect(controller.state.mysteryCaseAbandonmentConfirmationVisible, isFalse);

    await controller.loadMysteryCaseArchive();
    expect(archiveReads, 1);
    expect(controller.state.mysteryCaseArchive, same(archive));
  });
}

PresentationPorts _ports({
  Future<MysteryCasePresentation> Function()? readMysteryCase,
  Future<MysteryCaseRequestResult> Function()? requestMysteryCase,
  Future<MysteryCaseCommandResult> Function(String caseId)? startMysteryCase,
  Future<MysteryCaseCommandResult> Function(String stepId)?
      investigateMysteryCaseStep,
  Future<MysteryCaseCommandResult> Function(String theoryChoiceId)?
      selectMysteryCaseTheory,
  Future<MysteryCaseCommandResult> Function()? abandonMysteryCase,
  Future<MysteryCaseArchivePresentation> Function()? readMysteryCaseArchive,
}) =>
    PresentationPorts(
      readSnapshot: () async => GameSnapshot(
        consentRecord: ConsentRecord(
          shownAt: DateTime.utc(2026),
          sharingDecision: SharingDecision.declined,
          sharingDecisionAt: DateTime.utc(2026),
        ),
      ),
      readQuest: () async => QuestPresentation.fallback(),
      selectQuestChoice: (_) async => QuestSelectionResult(
        outcome: QuestSelectionOutcome.questUnavailable,
        presentation: QuestPresentation.fallback(),
      ),
      requestQuest: () async => QuestPresentation.fallback(),
      readMysteryCase: readMysteryCase ?? () async => _activeCasePresentation(),
      requestMysteryCase: requestMysteryCase ??
          () async => MysteryCaseRequestResult(
                presentation: MysteryCasePresentation.empty(),
              ),
      startMysteryCase: startMysteryCase ??
          (_) async => MysteryCaseCommandResult(
                outcome: MysteryCaseCommandOutcome.noActiveCase,
                presentation: MysteryCasePresentation.empty(),
              ),
      investigateMysteryCaseStep: investigateMysteryCaseStep ??
          (_) async => MysteryCaseCommandResult(
                outcome: MysteryCaseCommandOutcome.noActiveCase,
                presentation: MysteryCasePresentation.empty(),
              ),
      selectMysteryCaseTheory: selectMysteryCaseTheory ??
          (_) async => MysteryCaseCommandResult(
                outcome: MysteryCaseCommandOutcome.noActiveCase,
                presentation: MysteryCasePresentation.empty(),
              ),
      abandonMysteryCase: abandonMysteryCase ??
          () async => MysteryCaseCommandResult(
                outcome: MysteryCaseCommandOutcome.noActiveCase,
                presentation: MysteryCasePresentation.empty(),
              ),
      readMysteryCaseArchive: readMysteryCaseArchive ??
          () async => MysteryCaseArchivePresentation(const []),
      recordSteps: (_) async => null,
      recordExercise: (_) async => null,
      purchase: (_) async => ScarabPurchaseReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: ScarabLedgerView.fromSnapshot(GameSnapshot()),
      ),
      tithe: (_) async => ScarabTitheReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: ScarabLedgerView.fromSnapshot(GameSnapshot()),
      ),
      readJudgment: () async => const JudgmentRestorationState(
        latestJudgment: null,
        heartWeightCount: 0,
      ),
      readLocalOnly: () async => true,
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
      projectJourney: (_) => const JourneyProgressView.unavailable(),
      presentConsentScreen: () => chronosConsentDisclosure,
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
      startSession: (_) async => const SessionStartResult.blocked(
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

MysteryCasePresentation _activeCasePresentation() {
  final caseFile = MysteryCase(
    id: 'case-1',
    source: CaseSource.anubisLostSoulInvestigation,
    category: CaseCategory('lost-souls'),
    difficulty: CaseDifficulty(1),
    durationMinutes: 5,
    discoverySteps: [
      DiscoveryStep(
        id: 'clue-1',
        ordinal: 1,
        instruction: 'Examine a nearby public path.',
        evidence: EvidenceItem(id: 'evidence-1', fact: 'A safe clue.'),
        xpTier: CaseXpTier.smallClue,
        scarabReward: 1,
      ),
      DiscoveryStep(
        id: 'clue-2',
        ordinal: 2,
        instruction: 'Review the field notes.',
        evidence: EvidenceItem(id: 'evidence-2', fact: 'A second safe clue.'),
        xpTier: CaseXpTier.mediumClue,
        scarabReward: 1,
      ),
    ],
    theoryChoices: [TheoryChoice(id: 'theory-1', label: 'Anubis knows.')],
    correctTheoryChoiceId: 'theory-1',
    finalResolution: FinalResolution('The case is resolved.'),
    rewards: CaseRewardConfiguration(completionScarabReward: 1),
    contentVersion: '1',
  );
  return MysteryCasePresentation.fromState(
    offer: MysteryCaseOfferPresentation.fallback(),
    activeCase: ActiveCase(
      caseFile: caseFile,
      startedAt: DateTime.utc(2026),
      distanceBaselineMeters: 0,
    ),
  );
}
