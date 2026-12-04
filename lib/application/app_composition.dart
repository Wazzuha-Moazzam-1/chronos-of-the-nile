import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../data/isar_game_store.dart';
import '../data/game_store.dart';
import '../data/key_material.dart';
import '../data/sensitive_data_protector.dart';
import '../domain/exploration_reducer.dart';
import '../domain/game_types.dart';
import '../domain/journey_policy.dart';
import '../domain/mystery_case.dart';
import '../domain/quest_generation.dart';
import '../platform/health_connect_platform_port.dart';
import '../platform/local_midnight_scheduler.dart';
import '../platform/tracking_platform_port.dart';
import '../presentation/presentation_ports.dart';
import '../remote/cloudflare_case_gateway.dart';
import '../remote/cloudflare_quest_gateway.dart';
import '../remote/pending_sync_remote_port.dart';
import 'consent_controller.dart';
import 'exploration_controller.dart';
import 'health_step_sync_controller.dart';
import 'judgment_controller.dart';
import 'mystery_case_controller.dart';
import 'privacy_controller.dart';
import 'quest_controller.dart';
import 'scarab_ledger.dart';
import 'sync_coordinator.dart';
import 'tracking_lifecycle.dart';

/// Builds and owns the production dependency graph.
class AppComposition {
  AppComposition._(this.ports, this._runtime);

  final PresentationPorts ports;
  final _ApplicationRuntime _runtime;

  static Future<AppComposition> create() async {
    final protector =
        SensitiveDataProtector(SecureStorageKeyMaterialProvider());
    final store = await IsarGameStore.open(protector: protector);
    final tracking = _trackingPortForCurrentPlatform();
    final healthConnect = _healthConnectPortForCurrentPlatform();
    final journeyPolicy = JourneyPolicy(
      stages: const [
        JourneyStage(id: 'nile-1', ordinal: 1, requiredProgress: 100),
      ],
      conversions: const JourneyConversionConfig(
        distanceProgressAward: 1,
        stepProgressPerStep: 1,
        exerciseProgressAward: 10,
      ),
    );
    final exploration = ExplorationController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: journeyPolicy),
    );
    final healthStepSync = HealthStepSyncController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: journeyPolicy),
      healthConnect: healthConnect,
    );
    final consent =
        ConsentController(gameStore: store, trackingPlatform: tracking);
    final questGateway = CloudflareQuestGateway();
    final quest = QuestController(gateway: questGateway, store: store);
    final caseGateway = CloudflareCaseGateway();
    final mysteryCases = MysteryCaseController(
      gateway: caseGateway,
      store: store,
    );
    final judgment = JudgmentController(
      gameStore: store,
      outposts: const [
        NileOutpost(id: 'Memphis', latitude: 29.8719, longitude: 31.2230)
      ],
    );
    final privacy = PrivacyController(
      gameStore: store,
      transmissionPort: const _LocalOnlyTransmissionPort(),
    );
    late final _ApplicationRuntime runtime;
    final lifecycle = TrackingLifecycle(
      store: store,
      explorationController: exploration,
      consentController: consent,
      trackingPlatform: tracking,
      onCommitted: () => runtime.notifyCommitted(),
    );
    final midnight = LocalMidnightScheduler(
      judgmentController: judgment,
      onEvaluation: (_) => runtime.notifyCommitted(),
    );
    runtime = _ApplicationRuntime(
      store: store,
      quest: quest,
      mysteryCases: mysteryCases,
      exploration: exploration,
      healthStepSync: healthStepSync,
      trackingLifecycle: lifecycle,
      midnightScheduler: midnight,
      syncCoordinator: SyncCoordinator(
        store: store,
        remotePort: ProductionPendingSyncRemotePort(
          questGateway: questGateway,
          caseGateway: caseGateway,
        ),
      ),
    );
    final ports = PresentationPorts.fromControllers(
      store: store,
      questController: quest,
      judgmentController: judgment,
      privacyController: privacy,
      consentController: consent,
      trackingPlatform: tracking,
      journeyPolicy: journeyPolicy,
      requestQuest: runtime.requestQuest,
      readMysteryCase: runtime.readMysteryCase,
      requestMysteryCase: runtime.requestMysteryCase,
      startMysteryCase: runtime.startMysteryCase,
      investigateMysteryCaseStep: runtime.investigateMysteryCaseStep,
      selectMysteryCaseTheory: runtime.selectMysteryCaseTheory,
      abandonMysteryCase: runtime.abandonMysteryCase,
      readMysteryCaseArchive: runtime.readMysteryCaseArchive,
      recordSteps: runtime.recordSteps,
      syncHealthSteps: runtime.syncHealthSteps,
      recordExercise: runtime.recordExercise,
      scarabLedger: ScarabLedger(store: store),
      committedChanges: runtime.committedChanges,
    );
    await runtime.start();
    return AppComposition._(ports, runtime);
  }

  Future<void> dispose() => _runtime.dispose();

  static TrackingPlatformPort _trackingPortForCurrentPlatform() {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return IosTrackingPlatformPort();
    }
    return AndroidTrackingPlatformPort();
  }

  static HealthConnectPlatformPort _healthConnectPortForCurrentPlatform() =>
      defaultTargetPlatform == TargetPlatform.android
          ? const AndroidHealthConnectPlatformPort()
          : const UnavailableHealthConnectPlatformPort();
}

/// Builds the privacy-safe context for a case request from locally committed
/// state. It deliberately excludes any active-case content and raw readings.
Future<CaseGenerationContext?> buildMysteryCaseGenerationContext({
  required GameSnapshot snapshot,
}) async {
  final tracking = snapshot.trackingState;
  final location = tracking?.latestValidLocation ?? tracking?.distanceAnchor;
  if (tracking == null || location == null) return null;

  final categories = _recentCaseCategories(snapshot.closedCaseMetadata);
  return CaseGenerationContext(
    questContext: QuestContext(
      generalizedLocation:
          await GeneralizedLocationContext.fromPermittedLocation(location),
      journeyStageId: tracking.journeyStageId,
      journeyProgress: tracking.journeyProgress,
    ),
    personalization: PersonalizationProfile.fromClosedCases(
      closedCases: snapshot.closedCaseMetadata,
      configuredCategories: categories,
      // Case difficulty progression has no separate policy yet. Keep the
      // initial bounded level local until that policy is introduced.
      difficulty: CaseDifficulty(1),
    ),
  );
}

List<CaseCategory> _recentCaseCategories(
  Iterable<ClosedCaseMetadata> closedCases,
) {
  final newestFirst = closedCases.toList()
    ..sort((first, second) => second.closedAt.compareTo(first.closedAt));
  final values = <String>{};
  return [
    for (final closedCase in newestFirst.take(10))
      if (values.add(closedCase.category.value)) closedCase.category,
  ];
}

class _ApplicationRuntime {
  _ApplicationRuntime({
    required this.store,
    required this.quest,
    required this.mysteryCases,
    required this.exploration,
    required this.healthStepSync,
    required this.trackingLifecycle,
    required this.midnightScheduler,
    required this.syncCoordinator,
    Connectivity? connectivity,
  }) : _connectivity = connectivity ?? Connectivity();

  final GameStore store;
  final QuestController quest;
  final MysteryCaseController mysteryCases;
  final ExplorationController exploration;
  final HealthStepSyncController healthStepSync;
  final TrackingLifecycle trackingLifecycle;
  final LocalMidnightScheduler midnightScheduler;
  final SyncCoordinator syncCoordinator;
  final Connectivity _connectivity;
  final StreamController<void> _commits = StreamController<void>.broadcast();
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;
  bool _networkAvailable = false;

  Stream<void> get committedChanges => _commits.stream;

  void notifyCommitted() {
    if (!_commits.isClosed) _commits.add(null);
  }

  Future<void> start() async {
    trackingLifecycle.start();
    midnightScheduler.start();
    final connectivity = await _connectivity.checkConnectivity();
    _networkAvailable = connectivity != ConnectivityResult.none;
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _onConnectivityChanged,
      onError: (_, __) {},
    );
  }

  Future<void> _onConnectivityChanged(ConnectivityResult result) async {
    final wasOffline = !_networkAvailable;
    _networkAvailable = result != ConnectivityResult.none;
    if (wasOffline && _networkAvailable) {
      await syncCoordinator.retryOnConnectivityRestored(networkAvailable: true);
      _commits.add(null);
    }
  }

  Future<QuestPresentation> requestQuest() async {
    final snapshot = await store.readSnapshot();
    final location = snapshot.trackingState?.latestValidLocation ??
        snapshot.trackingState?.distanceAnchor;
    final tracking = snapshot.trackingState;
    if (location == null || tracking == null) {
      return QuestPresentation.fallback();
    }
    final context = QuestContext(
      generalizedLocation:
          await GeneralizedLocationContext.fromPermittedLocation(location),
      journeyStageId: tracking.journeyStageId,
      journeyProgress: tracking.journeyProgress,
    );
    final result = await quest.requestQuest(
      context,
      networkAvailable: _networkAvailable,
    );
    _commits.add(null);
    return result;
  }

  Future<MysteryCaseRequestResult> requestMysteryCase() async {
    final snapshot = await store.readSnapshot();
    final context = await buildMysteryCaseGenerationContext(
      snapshot: snapshot,
    );
    if (context == null) {
      return MysteryCaseRequestResult(
        presentation: MysteryCasePresentation.fromState(
          offer: MysteryCaseOfferPresentation.fallback(),
          activeCase: snapshot.activeCase,
        ),
      );
    }

    // A local active case is never displaced by an offer request. The
    // controller records recoverable fallback work when connectivity is absent.
    return mysteryCases.request(
      context,
      networkAvailable: _networkAvailable,
    );
  }

  Future<MysteryCasePresentation> readMysteryCase() => mysteryCases.restore();

  Future<MysteryCaseCommandResult> startMysteryCase(String caseId) async {
    final current = await mysteryCases.restore();
    if (current.hasActiveCase) {
      return MysteryCaseCommandResult(
        outcome: MysteryCaseCommandOutcome.activeCaseExists,
        presentation: current,
      );
    }
    final offered = (await store.readCaseGenerationCacheEntry())?.offeredCase;
    if (offered == null || offered.id != caseId) {
      return MysteryCaseCommandResult(
        outcome: MysteryCaseCommandOutcome.noActiveCase,
        presentation: current,
      );
    }
    final result = await mysteryCases.start(offered);
    if (result.outcome == MysteryCaseCommandOutcome.started) notifyCommitted();
    return result;
  }

  Future<MysteryCaseCommandResult> investigateMysteryCaseStep(
    String stepId,
  ) async {
    final result = await mysteryCases.investigate(stepId);
    if (result.outcome == MysteryCaseCommandOutcome.stepCompleted) {
      notifyCommitted();
    }
    return result;
  }

  /// A player selects a theory once. An incorrect selection leaves the case
  /// open; only the accepted correct theory closes it.
  Future<MysteryCaseCommandResult> selectMysteryCaseTheory(
    String theoryChoiceId,
  ) async {
    final result = await mysteryCases.resolve(theoryChoiceId);
    if (result.outcome == MysteryCaseCommandOutcome.resolved) {
      notifyCommitted();
    }
    return result;
  }

  Future<MysteryCaseCommandResult> abandonMysteryCase() async {
    final result = await mysteryCases.abandon();
    if (result.outcome == MysteryCaseCommandOutcome.abandoned) {
      notifyCommitted();
    }
    return result;
  }

  Future<MysteryCaseArchivePresentation> readMysteryCaseArchive() =>
      mysteryCases.readArchive();

  Future<TrackingStateSnapshot?> recordSteps(int amount) async {
    final snapshot = await store.readSnapshot();
    final session = snapshot.activeSession;
    if (session == null || amount <= 0) return null;
    final result = await exploration.recordSteps(
      session.id,
      amount,
      recordedAt: DateTime.now(),
    );
    if (result != null) _commits.add(null);
    return result;
  }

  Future<HealthStepSyncResult> syncHealthSteps() async {
    final result = await healthStepSync.syncActiveSession();
    if (result.outcome == HealthStepSyncOutcome.synchronized &&
        result.creditedSteps > 0) {
      _commits.add(null);
    }
    return result;
  }

  Future<TrackingStateSnapshot?> recordExercise(Duration duration) async {
    final snapshot = await store.readSnapshot();
    final session = snapshot.activeSession;
    if (session == null || duration <= Duration.zero) return null;
    final result = await exploration.recordExercise(
      session.id,
      exerciseId: const Uuid().v4(),
      duration: duration,
      completedAt: DateTime.now(),
    );
    if (result != null) _commits.add(null);
    return result;
  }

  Future<void> dispose() async {
    await _connectivitySubscription?.cancel();
    await trackingLifecycle.dispose();
    midnightScheduler.stop();
    await _commits.close();
  }
}

class _LocalOnlyTransmissionPort implements SensitiveDataTransmissionPort {
  const _LocalOnlyTransmissionPort();
  @override
  Future<void> transmit(SensitiveDataTransmission transmission) =>
      Future.error(StateError('External sharing is not configured.'));
}
