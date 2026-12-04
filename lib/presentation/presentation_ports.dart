import '../application/consent_controller.dart';
import '../application/health_step_sync_controller.dart';
import '../application/judgment_controller.dart';
import '../application/mystery_case_controller.dart';
import '../application/privacy_controller.dart';
import '../application/quest_controller.dart';
import '../application/scarab_ledger.dart';
import '../data/game_store.dart';
import '../domain/game_types.dart';
import '../domain/journey_policy.dart';
import '../platform/tracking_platform_port.dart';

/// A display-ready projection of the configured, committed journey state.
class JourneyProgressView {
  const JourneyProgressView({
    required this.stageId,
    required this.completedProgress,
    required this.remainingProgress,
    required this.isAvailable,
  });

  const JourneyProgressView.unavailable()
      : stageId = null,
        completedProgress = 0,
        remainingProgress = 0,
        isAvailable = false;

  final String? stageId;
  final int completedProgress;
  final int remainingProgress;
  final bool isAvailable;

  factory JourneyProgressView.fromTrackingState(
    TrackingStateSnapshot? state,
    JourneyPolicy policy,
  ) {
    if (state == null) return const JourneyProgressView.unavailable();
    return JourneyProgressView(
      stageId: state.journeyStageId,
      completedProgress: state.journeyProgress,
      remainingProgress: policy.remainingProgress(state),
      isAvailable: true,
    );
  }
}

/// Presentation-only dependency boundary. It exposes committed state and
/// player-confirmed commands, keeping widgets independent of persistence,
/// platform channels, and remote services.
class PresentationPorts {
  PresentationPorts({
    required this.readSnapshot,
    required this.readQuest,
    required this.selectQuestChoice,
    required this.requestQuest,
    required this.readMysteryCase,
    required this.requestMysteryCase,
    required this.startMysteryCase,
    required this.investigateMysteryCaseStep,
    required this.selectMysteryCaseTheory,
    required this.abandonMysteryCase,
    required this.readMysteryCaseArchive,
    required this.recordSteps,
    Future<HealthStepSyncResult> Function()? syncHealthSteps,
    required this.recordExercise,
    required this.purchase,
    required this.tithe,
    required this.readJudgment,
    required this.readLocalOnly,
    required this.readSensitiveData,
    required this.prepareShare,
    required this.confirmShare,
    required this.declineShare,
    required this.deleteSelectedData,
    required this.projectJourney,
    required this.presentConsentScreen,
    required this.recordSharingDecision,
    required this.requestPermissions,
    required this.evaluateTrackingCapability,
    required this.requestBackgroundTrackingPermission,
    required this.startSession,
    required this.endSession,
    required this.backgroundInterruptions,
    required this.committedChanges,
  }) : syncHealthSteps = syncHealthSteps ??
            (() async => const HealthStepSyncResult(
                  HealthStepSyncOutcome.unavailable,
                ));

  final Future<GameSnapshot> Function() readSnapshot;
  final Future<QuestPresentation> Function() readQuest;
  final Future<QuestSelectionResult> Function(String choiceId)
      selectQuestChoice;
  final Future<QuestPresentation> Function() requestQuest;

  /// Reads the locally committed, player-safe case projection.
  final Future<MysteryCasePresentation> Function() readMysteryCase;

  /// Requests an offer without exposing generation context or gateway data.
  final Future<MysteryCaseRequestResult> Function() requestMysteryCase;

  /// Starts only the locally offered case identified by its displayed ID.
  final Future<MysteryCaseCommandResult> Function(String caseId)
      startMysteryCase;
  final Future<MysteryCaseCommandResult> Function(String stepId)
      investigateMysteryCaseStep;
  final Future<MysteryCaseCommandResult> Function(String theoryChoiceId)
      selectMysteryCaseTheory;

  /// Runs only after the player explicitly confirms abandonment.
  final Future<MysteryCaseCommandResult> Function() abandonMysteryCase;
  final Future<MysteryCaseArchivePresentation> Function()
      readMysteryCaseArchive;
  final Future<TrackingStateSnapshot?> Function(int amount) recordSteps;
  final Future<HealthStepSyncResult> Function() syncHealthSteps;
  final Future<TrackingStateSnapshot?> Function(Duration duration)
      recordExercise;
  final Future<ScarabPurchaseReceiptView> Function(RewardCatalogItem item)
      purchase;
  final Future<ScarabTitheReceiptView> Function(num amount) tithe;
  final Future<JudgmentRestorationState> Function() readJudgment;
  final Future<bool> Function() readLocalOnly;
  final Future<List<SensitiveDataRecord>> Function(
    Set<SensitiveDataCategory> categories,
  ) readSensitiveData;
  final SensitiveDataShareConfirmation Function({
    required Iterable<SensitiveDataCategory> categories,
    required String recipient,
    required String purpose,
  }) prepareShare;
  final Future<PrivacyShareResult> Function(SensitiveDataShareConfirmation)
      confirmShare;
  final Future<PrivacyShareResult> Function(SensitiveDataShareConfirmation)
      declineShare;
  final Future<SensitiveDataDeletionResult> Function(
    Iterable<SensitiveDataRecordReference> selected,
  ) deleteSelectedData;
  final JourneyProgressView Function(TrackingStateSnapshot? state)
      projectJourney;
  final ConsentDisclosure Function() presentConsentScreen;
  final Future<void> Function(SharingDecision decision) recordSharingDecision;
  final Future<PermissionRequestResult> Function() requestPermissions;
  final Future<TrackingCapability> Function() evaluateTrackingCapability;
  final Future<BackgroundTrackingPermissionRequestResult> Function()
      requestBackgroundTrackingPermission;
  final Future<SessionStartResult> Function(String sessionId) startSession;
  final Future<SessionEndResult> Function(String sessionId) endSession;
  final Stream<BackgroundCapabilityInterruption> backgroundInterruptions;

  /// A notification emitted only after a local transaction has committed. It is
  /// intentionally payload-free.
  final Stream<void> committedChanges;

  factory PresentationPorts.unconfigured() => PresentationPorts(
        readSnapshot: () async => GameSnapshot(),
        readQuest: () async => QuestPresentation.fallback(),
        selectQuestChoice: (_) async => QuestSelectionResult(
          outcome: QuestSelectionOutcome.questUnavailable,
          presentation: QuestPresentation.fallback(),
        ),
        requestQuest: () async => QuestPresentation.fallback(),
        readMysteryCase: () async => MysteryCasePresentation.empty(),
        requestMysteryCase: () async => MysteryCaseRequestResult(
          presentation: MysteryCasePresentation.empty(),
        ),
        startMysteryCase: (_) async => MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.noActiveCase,
          presentation: MysteryCasePresentation.empty(),
        ),
        investigateMysteryCaseStep: (_) async => MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.noActiveCase,
          presentation: MysteryCasePresentation.empty(),
        ),
        selectMysteryCaseTheory: (_) async => MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.noActiveCase,
          presentation: MysteryCasePresentation.empty(),
        ),
        abandonMysteryCase: () async => MysteryCaseCommandResult(
          outcome: MysteryCaseCommandOutcome.noActiveCase,
          presentation: MysteryCasePresentation.empty(),
        ),
        readMysteryCaseArchive: () async =>
            MysteryCaseArchivePresentation(const []),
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
        evaluateTrackingCapability: () async => const TrackingCapability(
          locationPermissionGranted: false,
        ),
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

  factory PresentationPorts.fromControllers({
    required GameStore store,
    required QuestController questController,
    required JudgmentController judgmentController,
    required PrivacyController privacyController,
    required ConsentController consentController,
    required TrackingPlatformPort trackingPlatform,
    required JourneyPolicy journeyPolicy,
    required Future<QuestPresentation> Function() requestQuest,
    required Future<MysteryCasePresentation> Function() readMysteryCase,
    required Future<MysteryCaseRequestResult> Function() requestMysteryCase,
    required Future<MysteryCaseCommandResult> Function(String caseId)
        startMysteryCase,
    required Future<MysteryCaseCommandResult> Function(String stepId)
        investigateMysteryCaseStep,
    required Future<MysteryCaseCommandResult> Function(String theoryChoiceId)
        selectMysteryCaseTheory,
    required Future<MysteryCaseCommandResult> Function() abandonMysteryCase,
    required Future<MysteryCaseArchivePresentation> Function()
        readMysteryCaseArchive,
    required Future<TrackingStateSnapshot?> Function(int amount) recordSteps,
    required Future<HealthStepSyncResult> Function() syncHealthSteps,
    required Future<TrackingStateSnapshot?> Function(Duration duration)
        recordExercise,
    required ScarabLedger scarabLedger,
    required Stream<void> committedChanges,
  }) =>
      PresentationPorts(
        readSnapshot: store.readSnapshot,
        readQuest: questController.restoreQuest,
        selectQuestChoice: questController.selectChoice,
        requestQuest: requestQuest,
        readMysteryCase: readMysteryCase,
        requestMysteryCase: requestMysteryCase,
        startMysteryCase: startMysteryCase,
        investigateMysteryCaseStep: investigateMysteryCaseStep,
        selectMysteryCaseTheory: selectMysteryCaseTheory,
        abandonMysteryCase: abandonMysteryCase,
        readMysteryCaseArchive: readMysteryCaseArchive,
        recordSteps: recordSteps,
        syncHealthSteps: syncHealthSteps,
        recordExercise: recordExercise,
        purchase: (item) => scarabLedger.purchase(
          item: item,
          purchaseId: 'player-${DateTime.now().toUtc().microsecondsSinceEpoch}',
        ),
        tithe: (amount) => scarabLedger.tithe(
          amount: amount,
          titheId: 'player-${DateTime.now().toUtc().microsecondsSinceEpoch}',
        ),
        readJudgment: judgmentController.restoreState,
        readLocalOnly: privacyController.isLocalOnly,
        readSensitiveData: store.readSensitiveData,
        prepareShare: privacyController.prepareShare,
        confirmShare: privacyController.confirmShare,
        declineShare: privacyController.declineShare,
        deleteSelectedData: privacyController.deleteSelectedData,
        projectJourney: (state) =>
            JourneyProgressView.fromTrackingState(state, journeyPolicy),
        presentConsentScreen: consentController.presentConsentScreen,
        recordSharingDecision: consentController.recordSharingDecision,
        requestPermissions: consentController.requestSessionPermissions,
        evaluateTrackingCapability: trackingPlatform.evaluateCapability,
        requestBackgroundTrackingPermission:
            consentController.requestBackgroundTrackingPermission,
        startSession: (sessionId) =>
            consentController.startSession(sessionId: sessionId),
        endSession: (sessionId) => consentController.endSession(
          sessionId: sessionId,
          reason: SessionEndReason.playerEnded,
        ),
        backgroundInterruptions: trackingPlatform.backgroundInterruptions(),
        committedChanges: committedChanges,
      );
}
