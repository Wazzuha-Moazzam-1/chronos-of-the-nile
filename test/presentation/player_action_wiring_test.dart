import 'package:chronos_of_the_nile/application/consent_controller.dart';
import 'package:chronos_of_the_nile/application/judgment_controller.dart';
import 'package:chronos_of_the_nile/application/mystery_case_controller.dart';
import 'package:chronos_of_the_nile/application/privacy_controller.dart';
import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/scarab_ledger.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/presentation/chronos_app.dart';
import 'package:chronos_of_the_nile/presentation/presentation_controller.dart';
import 'package:chronos_of_the_nile/presentation/presentation_ports.dart';
import 'package:chronos_of_the_nile/platform/tracking_platform_port.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('request new quest invokes the player quest command',
      (tester) async {
    final actions = _PlayerActionSpy();
    await tester.pumpWidget(_testApp(actions.ports()));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Quest');
    await tester.tap(find.bySemanticsLabel('Request new quest'));
    await tester.pumpAndSettle();

    expect(actions.questRequests, 1);
  });

  testWidgets(
      'record steps submits a positive whole-number count to its command',
      (tester) async {
    final actions = _PlayerActionSpy(snapshot: _activeSnapshot());
    await tester.pumpWidget(_testApp(actions.ports()));
    await tester.pumpAndSettle();
    final recordSteps = find.bySemanticsLabel('Record steps');
    await tester.ensureVisible(recordSteps);
    await tester.tap(recordSteps);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '125');
    await tester.tap(find.widgetWithText(FilledButton, 'Record'));
    await tester.pumpAndSettle();
    expect(actions.stepAmounts, [125]);
  });
  testWidgets('record exercise submits the completed minutes to its command',
      (tester) async {
    final actions = _PlayerActionSpy(snapshot: _activeSnapshot());
    final controller = PresentationController(actions.ports());
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ExplorationScreen(
            state: PresentationState.initial().copyWith(
              snapshot: _activeSnapshot(),
            ),
            controller: controller,
          ),
        ),
      ),
    );

    final recordExercise = find.text('Record exercise');
    await tester.scrollUntilVisible(recordExercise, 200);
    await tester.tap(recordExercise);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '45');
    await tester.tap(find.widgetWithText(FilledButton, 'Record'));
    await tester.pumpAndSettle();

    expect(actions.exerciseDurations, [const Duration(minutes: 45)]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('confirmed purchase and tithe submit their selected values',
      (tester) async {
    final actions = _PlayerActionSpy();
    await tester.pumpWidget(_testApp(actions.ports()));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Scarab ledger');
    await tester.tap(
      find.bySemanticsLabel('Buy River map for 25 Scarabs'),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm purchase'));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Offer a Scarab tithe'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '7');
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm tithe'));
    await tester.pumpAndSettle();

    expect(actions.purchasedItems, [
      const RewardCatalogItem(id: 'river-map', name: 'River map', price: 25)
    ]);
    expect(actions.titheAmounts, [7]);
  });

  testWidgets('confirmed sharing submits the selected categories and review',
      (tester) async {
    const location = SensitiveDataRecordReference(
      category: SensitiveDataCategory.preciseLocationSamples,
      id: 'location-1',
    );
    final actions = _PlayerActionSpy(records: [_record(location)]);
    await tester.pumpWidget(_testApp(actions.ports()));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Privacy');
    await tester.tap(find.bySemanticsLabel('Load stored sensitive data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Precise location sample'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Share selected data'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Research team');
    await tester.enterText(find.byType(TextField).at(1), 'Personal backup');
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm share'));
    await tester.pumpAndSettle();

    final confirmation = actions.sharedConfirmation;
    expect(confirmation, isNotNull);
    expect(confirmation!.categories,
        {SensitiveDataCategory.preciseLocationSamples});
    expect(confirmation.recipient, 'Research team');
    expect(confirmation.purpose, 'Personal backup');
  });

  testWidgets('confirmed deletion submits exactly the selected local record',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const activity = SensitiveDataRecordReference(
      category: SensitiveDataCategory.activityReadings,
      id: 'activity-1',
    );
    const unselected = SensitiveDataRecordReference(
      category: SensitiveDataCategory.directIdentityData,
      id: 'identity-1',
    );
    final actions =
        _PlayerActionSpy(records: [_record(activity), _record(unselected)]);
    await tester.pumpWidget(_testApp(actions.ports()));
    await tester.pumpAndSettle();

    await _openScreen(tester, 'Privacy');
    await tester.tap(find.bySemanticsLabel('Load stored sensitive data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Activity reading'));
    await tester.pumpAndSettle();
    final deleteSelected =
        find.widgetWithText(FilledButton, 'Delete selected data');
    await tester.scrollUntilVisible(
      deleteSelected,
      200,
      scrollable: find.descendant(
        of: find.byType(PrivacyScreen),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(deleteSelected);
    await tester.pumpAndSettle();
    final confirmDelete =
        find.widgetWithText(FilledButton, 'Delete selected data').last;
    await tester.ensureVisible(confirmDelete);
    await tester.tap(confirmDelete);
    await tester.pumpAndSettle();

    expect(actions.deletedSelections, [
      <SensitiveDataRecordReference>{activity}
    ]);
  });
}

class _PlayerActionSpy {
  _PlayerActionSpy({GameSnapshot? snapshot, List<SensitiveDataRecord>? records})
      : snapshot = snapshot ?? _snapshot(),
        records = records ?? const [];

  final GameSnapshot snapshot;
  final List<SensitiveDataRecord> records;
  int questRequests = 0;
  final List<int> stepAmounts = [];
  final List<Duration> exerciseDurations = [];
  final List<RewardCatalogItem> purchasedItems = [];
  final List<num> titheAmounts = [];
  SensitiveDataShareConfirmation? sharedConfirmation;
  final List<Set<SensitiveDataRecordReference>> deletedSelections = [];

  PresentationPorts ports() => PresentationPorts(
        readSnapshot: () async => snapshot,
        readQuest: () async => QuestPresentation.fallback(),
        selectQuestChoice: (_) async => _questUnavailable(),
        requestQuest: () async {
          questRequests++;
          return QuestPresentation.fallback();
        },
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
        recordSteps: (amount) async {
          stepAmounts.add(amount);
          return snapshot.trackingState;
        },
        recordExercise: (duration) async {
          exerciseDurations.add(duration);
          return snapshot.trackingState;
        },
        purchase: (item) async {
          purchasedItems.add(item);
          return ScarabPurchaseReceiptView(
            outcome: ScarabLedgerOperationOutcome.invalidRequest,
            ledger: ScarabLedgerView.fromSnapshot(snapshot),
          );
        },
        tithe: (amount) async {
          titheAmounts.add(amount);
          return ScarabTitheReceiptView(
            outcome: ScarabLedgerOperationOutcome.invalidRequest,
            ledger: ScarabLedgerView.fromSnapshot(snapshot),
          );
        },
        readJudgment: () async => const JudgmentRestorationState(
          latestJudgment: null,
          heartWeightCount: 0,
        ),
        readLocalOnly: () async => true,
        readSensitiveData: (_) async => records,
        prepareShare: (
                {required categories, required recipient, required purpose}) =>
            SensitiveDataShareConfirmation(
          categories: categories,
          recipient: recipient,
          purpose: purpose,
        ),
        confirmShare: (confirmation) async {
          sharedConfirmation = confirmation;
          return PrivacyShareResult.declined(confirmation);
        },
        declineShare: (confirmation) async =>
            PrivacyShareResult.declined(confirmation),
        deleteSelectedData: (selected) async {
          final selection = Set<SensitiveDataRecordReference>.of(selected);
          deletedSelections.add(selection);
          return SensitiveDataDeletionResult(deleted: selection);
        },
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
}

QuestSelectionResult _questUnavailable() => QuestSelectionResult(
      outcome: QuestSelectionOutcome.questUnavailable,
      presentation: QuestPresentation.fallback(),
    );

GameSnapshot _snapshot() => GameSnapshot(
      consentRecord: ConsentRecord(
        shownAt: DateTime.utc(2024),
        sharingDecision: SharingDecision.declined,
        sharingDecisionAt: DateTime.utc(2024),
      ),
    );

GameSnapshot _activeSnapshot() => GameSnapshot(
      consentRecord: _snapshot().consentRecord,
      sessions: [
        ExplorationSession(
          id: 'active-session',
          status: SessionStatus.active,
          startedAt: DateTime.utc(2024),
        ),
      ],
      trackingState: TrackingStateSnapshot(
        sessionId: 'active-session',
        territoryProgress: 'Memphis',
        journeyStageId: 'nile-1',
        journeyProgress: 10,
        dailyStepTotalDate: DateTime(2024, 1, 1),
        dailyStepTotal: 0,
      ),
    );

SensitiveDataRecord _record(SensitiveDataRecordReference reference) =>
    SensitiveDataRecord(reference: reference, data: const {'value': 'local'});

Widget _testApp(PresentationPorts ports) => ProviderScope(
      overrides: [presentationPortsProvider.overrideWithValue(ports)],
      child: const ChronosApp(),
    );

Future<void> _openScreen(WidgetTester tester, String label) async {
  await tester.tap(find.bySemanticsLabel('Open navigation menu'));
  await tester.pumpAndSettle();
  final destination = find.text(label);
  await tester.ensureVisible(destination);
  await tester.tap(destination);
  await tester.pumpAndSettle();
}
