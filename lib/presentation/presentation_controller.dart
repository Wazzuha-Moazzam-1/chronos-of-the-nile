import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/consent_controller.dart';
import '../application/health_step_sync_controller.dart';
import '../application/judgment_controller.dart';
import '../application/mystery_case_controller.dart';
import '../application/privacy_controller.dart';
import '../application/quest_controller.dart';
import '../application/scarab_ledger.dart';
import '../domain/game_types.dart';
import '../platform/tracking_platform_port.dart';
import 'presentation_ports.dart';

final presentationPortsProvider = Provider<PresentationPorts>(
  (ref) => PresentationPorts.unconfigured(),
);

final presentationControllerProvider =
    StateNotifierProvider<PresentationController, PresentationState>((ref) {
  final controller =
      PresentationController(ref.watch(presentationPortsProvider));
  unawaited(controller.load());
  return controller;
});

/// Immutable screen state. Rendering reads this state only, never a gateway,
/// sensor, or storage transaction that could be in progress.
class PresentationState {
  const PresentationState({
    required this.snapshot,
    required this.quest,
    required this.mysteryCase,
    required this.mysteryCaseArchive,
    required this.judgment,
    required this.journey,
    required this.isLocalOnly,
    required this.isLoading,
    required this.safetyReminderVisible,
    required this.isStartingSession,
    required this.backgroundTrackingCapability,
    this.sensitiveRecords = const [],
    this.mysteryCaseAbandonmentConfirmationVisible = false,
    this.interruption,
    this.featureMessage,
  });

  factory PresentationState.initial() => PresentationState(
        snapshot: GameSnapshot(),
        quest: QuestPresentation.fallback(),
        mysteryCase: MysteryCasePresentation.empty(),
        mysteryCaseArchive: MysteryCaseArchivePresentation(const []),
        judgment: const JudgmentRestorationState(
          latestJudgment: null,
          heartWeightCount: 0,
        ),
        journey: const JourneyProgressView.unavailable(),
        isLocalOnly: true,
        isLoading: true,
        safetyReminderVisible: false,
        isStartingSession: false,
        backgroundTrackingCapability:
            const TrackingCapability(locationPermissionGranted: false),
      );

  final GameSnapshot snapshot;
  final QuestPresentation quest;

  /// The only case lifecycle state exposed to widgets. It contains accepted,
  /// player-safe case projections, never case storage, profile, GPS, or
  /// gateway payload models.
  final MysteryCasePresentation mysteryCase;
  final MysteryCaseArchivePresentation mysteryCaseArchive;
  final JudgmentRestorationState judgment;
  final JourneyProgressView journey;
  final bool isLocalOnly;
  final bool isLoading;
  final bool safetyReminderVisible;
  final bool isStartingSession;
  final TrackingCapability backgroundTrackingCapability;
  final List<SensitiveDataRecord> sensitiveRecords;

  /// The explicit player-controlled gate before abandoning an active case.
  final bool mysteryCaseAbandonmentConfirmationVisible;
  final BackgroundCapabilityInterruption? interruption;

  /// Always player-safe. It identifies a feature, never an exception source.
  final String? featureMessage;

  PresentationState copyWith({
    GameSnapshot? snapshot,
    QuestPresentation? quest,
    MysteryCasePresentation? mysteryCase,
    MysteryCaseArchivePresentation? mysteryCaseArchive,
    JudgmentRestorationState? judgment,
    JourneyProgressView? journey,
    bool? isLocalOnly,
    bool? isLoading,
    bool? safetyReminderVisible,
    bool? isStartingSession,
    TrackingCapability? backgroundTrackingCapability,
    List<SensitiveDataRecord>? sensitiveRecords,
    bool? mysteryCaseAbandonmentConfirmationVisible,
    BackgroundCapabilityInterruption? interruption,
    bool clearInterruption = false,
    String? featureMessage,
    bool clearFeatureMessage = false,
  }) =>
      PresentationState(
        snapshot: snapshot ?? this.snapshot,
        quest: quest ?? this.quest,
        mysteryCase: mysteryCase ?? this.mysteryCase,
        mysteryCaseArchive: mysteryCaseArchive ?? this.mysteryCaseArchive,
        judgment: judgment ?? this.judgment,
        journey: journey ?? this.journey,
        isLocalOnly: isLocalOnly ?? this.isLocalOnly,
        isLoading: isLoading ?? this.isLoading,
        safetyReminderVisible:
            safetyReminderVisible ?? this.safetyReminderVisible,
        isStartingSession: isStartingSession ?? this.isStartingSession,
        backgroundTrackingCapability:
            backgroundTrackingCapability ?? this.backgroundTrackingCapability,
        sensitiveRecords: sensitiveRecords ?? this.sensitiveRecords,
        mysteryCaseAbandonmentConfirmationVisible:
            mysteryCaseAbandonmentConfirmationVisible ??
                this.mysteryCaseAbandonmentConfirmationVisible,
        interruption:
            clearInterruption ? null : interruption ?? this.interruption,
        featureMessage:
            clearFeatureMessage ? null : featureMessage ?? this.featureMessage,
      );
}

/// Loads committed local views and owns small presentation-only interaction
/// states, including the mandatory safety acknowledgement before a session is
/// started. It deliberately has no quest refresh command.
class PresentationController extends StateNotifier<PresentationState> {
  PresentationController(this._ports) : super(PresentationState.initial()) {
    _interruptionSubscription = _ports.backgroundInterruptions.listen(
      _onBackgroundInterruption,
      onError: (_, __) {
        if (mounted) {
          state = state.copyWith(
            featureMessage:
                'Background tracking status is unavailable. Existing progress is preserved.',
          );
        }
      },
    );
    _committedChangesSubscription = _ports.committedChanges.listen(
      (_) => unawaited(load()),
      onError: (_, __) {},
    );
  }

  final PresentationPorts _ports;
  late final StreamSubscription<BackgroundCapabilityInterruption>
      _interruptionSubscription;
  late final StreamSubscription<void> _committedChangesSubscription;
  bool _isLoadingCommittedState = false;
  bool _reloadQueued = false;

  /// Coalesces bursts of committed updates so rendering always reads a complete
  /// snapshot without starting parallel database reads for each GPS event.
  Future<void> load() async {
    if (_isLoadingCommittedState) {
      _reloadQueued = true;
      return;
    }
    _isLoadingCommittedState = true;
    try {
      final values = await Future.wait<Object>([
        _ports.readSnapshot(),
        _ports.readQuest(),
        _ports.readMysteryCase(),
        _ports.readJudgment(),
        _ports.readLocalOnly(),
        _ports.evaluateTrackingCapability(),
      ]);
      if (!mounted) return;
      final snapshot = values[0] as GameSnapshot;
      if (snapshot.consentRecord == null) {
        _ports.presentConsentScreen();
      }
      state = state.copyWith(
        snapshot: snapshot,
        quest: values[1] as QuestPresentation,
        mysteryCase: values[2] as MysteryCasePresentation,
        judgment: values[3] as JudgmentRestorationState,
        isLocalOnly: values[4] as bool,
        backgroundTrackingCapability: values[5] as TrackingCapability,
        journey: _ports.projectJourney(snapshot.trackingState),
        isLoading: false,
        clearFeatureMessage: true,
      );
    } on Object {
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        featureMessage:
            'Saved game information is unavailable right now. Please try again.',
      );
    } finally {
      _isLoadingCommittedState = false;
      if (_reloadQueued && mounted) {
        _reloadQueued = false;
        unawaited(load());
      }
    }
  }

  /// Shows the safety instruction before the action that activates tracking.
  void requestSessionStart() {
    state = state.copyWith(
      safetyReminderVisible: true,
      clearFeatureMessage: true,
    );
  }

  void dismissSafetyReminder() {
    state = state.copyWith(safetyReminderVisible: false);
  }

  Future<void> confirmSafetyAndStart() async {
    if (state.isStartingSession) return;
    state = state.copyWith(isStartingSession: true);
    try {
      final result = await _ports.startSession(_newSessionId());
      if (!mounted) return;
      state = state.copyWith(
        isStartingSession: false,
        safetyReminderVisible: !result.didStart,
        featureMessage: result.didStart
            ? 'Exploration session started. Stay aware of your surroundings.'
            : _sessionBlockMessage(result.blockReason),
      );
      if (result.didStart) await load();
    } on Object {
      if (!mounted) return;
      state = state.copyWith(
        isStartingSession: false,
        featureMessage:
            'Tracking could not start. Your saved journey remains unchanged.',
      );
    }
  }

  Future<void> chooseSharingDecision(SharingDecision decision) async {
    try {
      await _ports.recordSharingDecision(decision);
      if (!mounted) return;
      state = state.copyWith(
        isLocalOnly: decision != SharingDecision.allowed,
        featureMessage: decision == SharingDecision.allowed
            ? 'Sharing preference saved. Confirm each transmission before data leaves this device.'
            : 'Local-only preference saved. Sensitive data remains on this device.',
      );
      await load();
    } on Object {
      if (!mounted) return;
      state = state.copyWith(
        featureMessage:
            'Privacy preference could not be saved. No data was shared.',
      );
    }
  }

  Future<void> requestPermissions() async {
    try {
      final result = await _ports.requestPermissions();
      if (!mounted) return;
      state = state.copyWith(
        backgroundTrackingCapability:
            result.capability ?? state.backgroundTrackingCapability,
        featureMessage: result.wasRequested
            ? 'Permission status updated. You can start exploration when required permissions are granted.'
            : 'Review and save the consent disclosure before requesting permissions.',
      );
    } on Object {
      if (!mounted) return;
      state = state.copyWith(
        featureMessage:
            'Permission status could not be checked. No tracking was started.',
      );
    }
  }

  /// Refreshes the optional background location state after the Player returns
  /// from Android application settings, without changing a saved session.
  Future<void> refreshBackgroundTrackingCapability() async {
    try {
      final capability = await _ports.evaluateTrackingCapability();
      if (!mounted) return;
      state = state.copyWith(
        backgroundTrackingCapability: capability,
        featureMessage: capability.backgroundTrackingAvailable
            ? 'Background tracking is available for player-started exploration sessions.'
            : 'Background tracking is unavailable. Exploration progress already saved is preserved.',
      );
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Background tracking status is unavailable. Existing progress is preserved.',
        );
      }
    }
  }

  /// Starts the optional Android background-location opt-in. Foreground
  /// location remains a separate prerequisite and is never requested here.
  Future<void> requestBackgroundTrackingPermission() async {
    try {
      final result = await _ports.requestBackgroundTrackingPermission();
      if (!mounted) return;
      state = state.copyWith(
        backgroundTrackingCapability: result.capability,
        featureMessage: !result.capability.locationPermissionGranted
            ? 'Allow foreground location before enabling optional background tracking.'
            : result.openedApplicationSettings
                ? 'Android settings opened. Choose background location access, then return to review its status.'
                : result.capability.backgroundTrackingAvailable
                    ? 'Background tracking is available for player-started exploration sessions.'
                    : 'Background tracking remains off. Your saved progress is preserved.',
      );
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Background tracking could not be enabled. Existing progress is preserved.',
        );
      }
    }
  }

  Future<void> selectQuestChoice(String choiceId) async {
    try {
      final result = await _ports.selectQuestChoice(choiceId);
      if (!mounted) return;
      state = state.copyWith(
        quest: result.presentation,
        featureMessage: _questSelectionMessage(result),
      );
    } on Object {
      if (!mounted) return;
      state = state.copyWith(
        featureMessage:
            'Quest choice could not be saved. Your Scarabs remain unchanged.',
      );
    }
  }

  Future<void> requestNewQuest() async {
    try {
      final quest = await _ports.requestQuest();
      if (!mounted) return;
      state = state.copyWith(
        quest: quest,
        featureMessage: quest.isFallback
            ? 'A new quest is unavailable. A safe local outcome is shown.'
            : 'A new quest is ready.',
      );
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'A new quest could not be requested. Your saved journey remains available.',
        );
      }
    }
  }

  Future<void> requestMysteryCase() async {
    try {
      final result = await _ports.requestMysteryCase();
      if (!mounted) return;
      state = state.copyWith(
        mysteryCase: result.presentation,
        featureMessage: result.accepted
            ? 'A new case file is ready.'
            : 'Case content is unavailable.',
      );
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Case content is unavailable. Your active case remains unchanged.',
        );
      }
    }
  }

  Future<void> startMysteryCase(String caseId) async {
    try {
      final result = await _ports.startMysteryCase(caseId);
      if (!mounted) return;
      state = state.copyWith(
        mysteryCase: result.presentation,
        featureMessage: _mysteryCaseCommandMessage(result),
      );
      if (result.outcome == MysteryCaseCommandOutcome.started) await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'The case could not start. Your last committed case remains unchanged.',
        );
      }
    }
  }

  Future<void> investigateMysteryCaseStep(String stepId) async {
    try {
      final result = await _ports.investigateMysteryCaseStep(stepId);
      if (!mounted) return;
      state = state.copyWith(
        mysteryCase: result.presentation,
        featureMessage: _mysteryCaseCommandMessage(result),
      );
      if (result.outcome == MysteryCaseCommandOutcome.stepCompleted) {
        await load();
      }
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'The clue could not be recorded. Your last committed case and rewards remain unchanged.',
        );
      }
    }
  }

  /// Selects a theory through the port, which resolves an accepted theory or
  /// safely retains the active case when the selection cannot resolve it.
  Future<void> selectMysteryCaseTheory(String theoryChoiceId) async {
    try {
      final result = await _ports.selectMysteryCaseTheory(theoryChoiceId);
      if (!mounted) return;
      state = state.copyWith(
        mysteryCase: result.presentation,
        featureMessage: _mysteryCaseCommandMessage(result),
      );
      if (result.outcome == MysteryCaseCommandOutcome.resolved) {
        await loadMysteryCaseArchive();
        await load();
      }
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'The theory could not be recorded. Your last committed case and rewards remain unchanged.',
        );
      }
    }
  }

  /// Opens a presentation-only confirmation. No case state changes until
  /// [confirmMysteryCaseAbandonment] runs.
  void requestMysteryCaseAbandonment() {
    if (!state.mysteryCase.hasActiveCase) {
      state =
          state.copyWith(featureMessage: 'There is no active case to abandon.');
      return;
    }
    state = state.copyWith(
      mysteryCaseAbandonmentConfirmationVisible: true,
      clearFeatureMessage: true,
    );
  }

  void dismissMysteryCaseAbandonment() {
    state = state.copyWith(mysteryCaseAbandonmentConfirmationVisible: false);
  }

  Future<void> confirmMysteryCaseAbandonment() async {
    if (!state.mysteryCaseAbandonmentConfirmationVisible) return;
    try {
      final result = await _ports.abandonMysteryCase();
      if (!mounted) return;
      state = state.copyWith(
        mysteryCase: result.presentation,
        mysteryCaseAbandonmentConfirmationVisible: false,
        featureMessage: _mysteryCaseCommandMessage(result),
      );
      if (result.outcome == MysteryCaseCommandOutcome.abandoned) await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          mysteryCaseAbandonmentConfirmationVisible: false,
          featureMessage:
              'The case could not be abandoned. Your last committed case and rewards remain unchanged.',
        );
      }
    }
  }

  Future<void> loadMysteryCaseArchive() async {
    try {
      final archive = await _ports.readMysteryCaseArchive();
      if (!mounted) return;
      state = state.copyWith(mysteryCaseArchive: archive);
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'The case archive is unavailable. Your last committed cases remain unchanged.',
        );
      }
    }
  }

  Future<void> recordSteps(int amount) async {
    if (amount <= 0) {
      state = state.copyWith(
        featureMessage: 'Enter a positive whole-number step count.',
      );
      return;
    }
    try {
      final updated = await _ports.recordSteps(amount);
      if (!mounted) return;
      state = state.copyWith(
        featureMessage: updated == null
            ? 'Steps need an active exploration session.'
            : 'Steps recorded. Journey progress has been updated.',
      );
      if (updated != null) await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Steps could not be recorded. Your saved journey remains unchanged.',
        );
      }
    }
  }

  Future<void> syncHealthSteps() async {
    if (state.snapshot.activeSession == null) return;
    try {
      final result = await _ports.syncHealthSteps();
      if (!mounted) return;
      state = state.copyWith(featureMessage: _healthStepSyncMessage(result));
      if (result.outcome == HealthStepSyncOutcome.synchronized) await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Health Connect steps could not be synchronized. Your saved journey remains unchanged.',
        );
      }
    }
  }

  Future<void> recordExercise(Duration duration) async {
    try {
      final updated = await _ports.recordExercise(duration);
      if (!mounted) return;
      state = state.copyWith(
        featureMessage: updated == null
            ? 'Exercise needs an active exploration session and a positive duration.'
            : 'Exercise recorded. Journey progress has been updated.',
      );
      if (updated != null) await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Exercise could not be recorded. Your saved journey remains unchanged.',
        );
      }
    }
  }

  Future<void> purchase(RewardCatalogItem item) async {
    try {
      final receipt = await _ports.purchase(item);
      if (!mounted) return;
      state = state.copyWith(featureMessage: _purchaseMessage(receipt));
      await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Purchase could not be completed. Your Scarabs remain unchanged.',
        );
      }
    }
  }

  Future<void> tithe(num amount) async {
    try {
      final receipt = await _ports.tithe(amount);
      if (!mounted) return;
      state = state.copyWith(featureMessage: _titheMessage(receipt));
      await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Tithe could not be completed. Your Scarabs remain unchanged.',
        );
      }
    }
  }

  Future<void> loadSensitiveRecords() async {
    try {
      final records = await _ports.readSensitiveData(
        Set<SensitiveDataCategory>.of(SensitiveDataCategory.values),
      );
      if (mounted) state = state.copyWith(sensitiveRecords: records);
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Stored sensitive data could not be loaded. No data was shared or deleted.',
        );
      }
    }
  }

  SensitiveDataShareConfirmation prepareShare({
    required Iterable<SensitiveDataCategory> categories,
    required String recipient,
    required String purpose,
  }) =>
      _ports.prepareShare(
        categories: categories,
        recipient: recipient,
        purpose: purpose,
      );

  Future<void> confirmShare(SensitiveDataShareConfirmation confirmation) async {
    try {
      final result = await _ports.confirmShare(confirmation);
      if (!mounted) return;
      state = state.copyWith(
        isLocalOnly: result.outcome != PrivacyShareOutcome.transmitted,
        featureMessage: result.outcome == PrivacyShareOutcome.transmitted
            ? 'Confirmed data categories were shared with ${result.confirmation.recipient}.'
            : 'Data sharing was declined. Sensitive data remains on this device.',
      );
      await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Sharing could not be completed. No data was transmitted.',
        );
      }
    }
  }

  Future<void> declineShare(SensitiveDataShareConfirmation confirmation) async {
    await _ports.declineShare(confirmation);
    if (!mounted) return;
    state = state.copyWith(
      isLocalOnly: true,
      featureMessage:
          'Data sharing was declined. Sensitive data remains on this device.',
    );
  }

  Future<void> deleteSelectedData(
    Iterable<SensitiveDataRecordReference> selected,
  ) async {
    try {
      final result = await _ports.deleteSelectedData(selected);
      if (!mounted) return;
      final deletedIds = result.deleted.map((item) => item.id).toSet();
      state = state.copyWith(
        sensitiveRecords: state.sensitiveRecords
            .where((record) => !deletedIds.contains(record.reference.id))
            .toList(),
        featureMessage:
            'Deleted ${result.deleted.length} selected local data record(s).',
      );
      await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Selected data could not be deleted. Other saved data was preserved.',
        );
      }
    }
  }

  Future<void> endSession() async {
    final session = state.snapshot.activeSession;
    if (session == null) return;
    try {
      final result = await _ports.endSession(session.id);
      if (!mounted) return;
      state = state.copyWith(
        featureMessage: result.didEnd
            ? 'Exploration session ended. Your recorded progress is preserved.'
            : 'Exploration session could not be ended. Please try again.',
      );
      if (result.didEnd) await load();
    } on Object {
      if (mounted) {
        state = state.copyWith(
          featureMessage:
              'Exploration session could not be ended. Your progress is preserved.',
        );
      }
    }
  }

  void clearInterruption() => state = state.copyWith(clearInterruption: true);

  void _onBackgroundInterruption(
      BackgroundCapabilityInterruption interruption) {
    if (!mounted) return;
    state = state.copyWith(
      interruption: interruption,
      featureMessage:
          'Background tracking was interrupted. Previously recorded progress is preserved.',
    );
  }

  static String _newSessionId() =>
      'presentation-session-${DateTime.now().toUtc().microsecondsSinceEpoch}';

  static String _sessionBlockMessage(SessionStartBlockReason? reason) {
    switch (reason) {
      case SessionStartBlockReason.requiredPermissionMissing:
        return 'Location permission is required before tracking can start.';
      case SessionStartBlockReason.sessionAlreadyActive:
        return 'An exploration session is already active.';
      case SessionStartBlockReason.consentDisclosureRequired:
      case null:
        return 'Review and save the consent disclosure before tracking can start.';
    }
  }

  static String _healthStepSyncMessage(HealthStepSyncResult result) {
    switch (result.outcome) {
      case HealthStepSyncOutcome.unavailable:
        return 'Health Connect is unavailable. You can continue exploring and record steps manually.';
      case HealthStepSyncOutcome.permissionNeeded:
        return 'Health Connect permission is needed before steps can be synchronized.';
      case HealthStepSyncOutcome.noData:
        return 'Health Connect has no steps for this exploration session yet.';
      case HealthStepSyncOutcome.synchronized:
        return result.creditedSteps > 0
            ? 'Health Connect synchronized ${result.creditedSteps} new steps for this session.'
            : 'Health Connect is synchronized. No new session steps were available.';
      case HealthStepSyncOutcome.noActiveSession:
        return 'Health Connect sync needs an active exploration session.';
    }
  }

  static String _mysteryCaseCommandMessage(MysteryCaseCommandResult result) {
    switch (result.outcome) {
      case MysteryCaseCommandOutcome.started:
        return 'Case investigation started.';
      case MysteryCaseCommandOutcome.activeCaseExists:
        return 'Resolve or abandon the active case first.';
      case MysteryCaseCommandOutcome.noActiveCase:
        return result.presentation.offer.isFallback
            ? 'Case content is unavailable.'
            : 'There is no active case to update.';
      case MysteryCaseCommandOutcome.stepCompleted:
        return 'Clue recorded. Case progress and rewards have been updated.';
      case MysteryCaseCommandOutcome.unknownStep:
      case MysteryCaseCommandOutcome.stepAlreadyCompleted:
        return 'That clue is unavailable. Your active case remains unchanged.';
      case MysteryCaseCommandOutcome.stepUnavailable:
        return 'Continue a safe exploration session before investigating this clue.';
      case MysteryCaseCommandOutcome.theoryUnavailable:
      case MysteryCaseCommandOutcome.unknownTheory:
        return 'Collect every required evidence item first.';
      case MysteryCaseCommandOutcome.theorySelected:
        return 'Theory saved. Continue the investigation to resolve the case.';
      case MysteryCaseCommandOutcome.incorrectTheory:
        return 'That theory does not resolve the case. Your active case remains open.';
      case MysteryCaseCommandOutcome.resolved:
        return 'Case resolved. The final resolution and case rewards were recorded.';
      case MysteryCaseCommandOutcome.abandoned:
        return 'Case abandoned without a resolution or completion reward.';
    }
  }

  static String _questSelectionMessage(QuestSelectionResult result) {
    switch (result.outcome) {
      case QuestSelectionOutcome.selected:
        return 'Quest choice saved. ${result.rewardAmount ?? 0} Scarabs awarded.';
      case QuestSelectionOutcome.alreadySelected:
        return 'A quest choice was already saved. No additional reward was applied.';
      case QuestSelectionOutcome.invalidChoice:
        return 'That quest choice is unavailable. No reward was applied.';
      case QuestSelectionOutcome.questUnavailable:
        return 'A quest is unavailable. Your journey remains safely stored.';
    }
  }

  static String _purchaseMessage(ScarabPurchaseReceiptView receipt) {
    switch (receipt.outcome) {
      case ScarabLedgerOperationOutcome.completed:
        return '${receipt.purchasedItem!.name} purchased. Balance: ${receipt.ledger.balance.value} Scarabs.';
      case ScarabLedgerOperationOutcome.insufficientFunds:
        return 'Purchase was not completed because you do not have enough Scarabs.';
      case ScarabLedgerOperationOutcome.alreadyOwned:
        return 'You already own this catalog item.';
      case ScarabLedgerOperationOutcome.alreadyApplied:
        return 'This purchase was already applied.';
      case ScarabLedgerOperationOutcome.invalidRequest:
        return 'Purchase was not completed because the catalog item is invalid.';
    }
  }

  static String _titheMessage(ScarabTitheReceiptView receipt) {
    switch (receipt.outcome) {
      case ScarabLedgerOperationOutcome.completed:
        return 'Tithe accepted. Balance: ${receipt.ledger.balance.value} Scarabs.';
      case ScarabLedgerOperationOutcome.insufficientFunds:
        return 'Tithe was not completed because you do not have enough Scarabs.';
      case ScarabLedgerOperationOutcome.alreadyApplied:
        return 'This tithe was already applied.';
      case ScarabLedgerOperationOutcome.invalidRequest:
        return 'Tithe was not completed. Enter a positive whole number of Scarabs.';
      case ScarabLedgerOperationOutcome.alreadyOwned:
        return 'Tithe was not completed.';
    }
  }

  @override
  void dispose() {
    _interruptionSubscription.cancel();
    _committedChangesSubscription.cancel();
    super.dispose();
  }
}
