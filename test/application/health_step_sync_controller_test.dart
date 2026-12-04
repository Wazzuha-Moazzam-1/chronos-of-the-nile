import 'package:chronos_of_the_nile/application/health_step_sync_controller.dart';
import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:chronos_of_the_nile/platform/health_connect_platform_port.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_game_store.dart';

void main() {
  test('credits only new Health Connect session steps on repeated sync',
      () async {
    final startedAt = DateTime.utc(2026, 3, 1, 10);
    final store = FakeGameStore(initial: _snapshot(startedAt));
    final health = _HealthPort(aggregates: [120, 120, 155]);
    final controller = HealthStepSyncController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: _policy),
      healthConnect: health,
      clock: () => startedAt.add(const Duration(minutes: 20)),
    );

    final first = await controller.syncActiveSession();
    final repeat = await controller.syncActiveSession();
    final later = await controller.syncActiveSession();
    final state = (await store.readSnapshot()).trackingState!;

    expect(first.creditedSteps, 120);
    expect(repeat.creditedSteps, 0);
    expect(later.creditedSteps, 35);
    expect(state.dailyStepTotal, 155);
    expect(state.journeyProgress, 155);
    expect(state.healthConnectSyncedStepTotal, 155);
    await store.dispose();
  });

  test('starts a new Health Connect baseline before the second session has GPS',
      () async {
    final firstStartedAt = DateTime.utc(2026, 3, 1, 10);
    final secondStartedAt = firstStartedAt.add(const Duration(hours: 1));
    final store = FakeGameStore(
      initial: GameSnapshot(
        sessions: [
          ExplorationSession(
            id: 'session-1',
            status: SessionStatus.ended,
            startedAt: firstStartedAt,
            endedAt: secondStartedAt,
            endReason: SessionEndReason.playerEnded,
          ),
          ExplorationSession(
            id: 'session-2',
            status: SessionStatus.active,
            startedAt: secondStartedAt,
          ),
        ],
        trackingState: TrackingStateSnapshot(
          sessionId: 'session-1',
          territoryProgress: 'Memphis',
          journeyStageId: 'nile-1',
          journeyProgress: 120,
          dailyStepTotalDate: firstStartedAt,
          dailyStepTotal: 120,
          dailyStepTotals: const {'2026-03-01': 120},
          healthConnectSyncedStepTotal: 120,
        ),
      ),
    );
    final health = _HealthPort(aggregates: [8]);
    final controller = HealthStepSyncController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: _policy),
      healthConnect: health,
      clock: () => secondStartedAt.add(const Duration(minutes: 5)),
    );

    final result = await controller.syncActiveSession();
    final state = (await store.readSnapshot()).trackingState!;

    expect(result.creditedSteps, 8);
    expect(state.sessionId, 'session-2');
    expect(state.healthConnectSyncedStepTotal, 8);
    expect(state.dailyStepTotal, 128);
    expect(state.journeyProgress, 128);
    expect(health.starts, [secondStartedAt]);
    await store.dispose();
  });

  test('uses the exact active session interval and reports unavailable safely',
      () async {
    final startedAt = DateTime.utc(2026, 3, 1, 10);
    final store = FakeGameStore(initial: _snapshot(startedAt));
    final unavailable = _HealthPort(available: false);
    final unavailableController = HealthStepSyncController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: _policy),
      healthConnect: unavailable,
    );
    expect(
      (await unavailableController.syncActiveSession()).outcome,
      HealthStepSyncOutcome.unavailable,
    );

    final health = _HealthPort(aggregates: [4]);
    final controller = HealthStepSyncController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: _policy),
      healthConnect: health,
      clock: () => startedAt.add(const Duration(minutes: 5)),
    );
    await controller.syncActiveSession();
    expect(health.starts.single, startedAt);
    expect(health.ends.single, startedAt.add(const Duration(minutes: 5)));
    await store.dispose();
  });
}

final _policy = JourneyPolicy(
  stages: const [
    JourneyStage(id: 'nile-1', ordinal: 1, requiredProgress: 9999)
  ],
  conversions: const JourneyConversionConfig(
    distanceProgressAward: 1,
    stepProgressPerStep: 1,
    exerciseProgressAward: 10,
  ),
);

GameSnapshot _snapshot(DateTime startedAt) => GameSnapshot(
      sessions: [
        ExplorationSession(
          id: 'session-1',
          status: SessionStatus.active,
          startedAt: startedAt,
        ),
      ],
      trackingState: TrackingStateSnapshot(
        sessionId: 'session-1',
        territoryProgress: 'Memphis',
        journeyStageId: 'nile-1',
        journeyProgress: 0,
        dailyStepTotalDate: startedAt,
        dailyStepTotal: 0,
      ),
    );

class _HealthPort implements HealthConnectPlatformPort {
  _HealthPort({this.available = true, List<int> aggregates = const []})
      : _aggregates = List.of(aggregates);

  final bool available;
  final List<int> _aggregates;
  final List<DateTime> starts = [];
  final List<DateTime> ends = [];

  @override
  Future<HealthConnectAvailability> availability() async => available
      ? HealthConnectAvailability.available
      : HealthConnectAvailability.unavailable;

  @override
  Future<HealthConnectPermissionStatus> permissionStatus() async =>
      HealthConnectPermissionStatus.granted;

  @override
  Future<HealthConnectPermissionStatus> requestReadStepsPermission() async =>
      HealthConnectPermissionStatus.granted;

  @override
  Future<int?> readAggregatedSteps({
    required DateTime start,
    required DateTime end,
  }) async {
    starts.add(start);
    ends.add(end);
    return _aggregates.removeAt(0);
  }
}
