import 'package:chronos_of_the_nile/application/exploration_controller.dart';
import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_game_store.dart';

ValidLocationSample _sample({
  required DateTime timestamp,
  required double latitude,
}) =>
    ValidLocationSample(
      timestamp: timestamp,
      latitude: latitude,
      longitude: 31,
      accuracyMeters: 10,
      speedKph: 5,
    );

void main() {
  test('the controller commits accepted GPS distance once after eligibility',
      () async {
    final timestamp = DateTime.utc(2026, 1, 1);
    final anchor = _sample(timestamp: timestamp, latitude: 30);
    final eligibleSample = _sample(
      timestamp: timestamp.add(const Duration(seconds: 1)),
      latitude: 30.0005,
    );
    final initial = TrackingStateSnapshot(
      sessionId: 'gps-distance-session',
      territoryProgress: 'territory:anchor',
      journeyStageId: 'delta',
      journeyProgress: 10,
      acceptedGpsDistanceMeters: 700,
      dailyStepTotalDate: timestamp,
      dailyStepTotal: 0,
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        sessions: [
          ExplorationSession(
            id: initial.sessionId,
            status: SessionStatus.active,
            startedAt: timestamp,
          ),
        ],
        trackingState: initial,
      ),
    );
    final controller = ExplorationController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: _journeyPolicy),
    );

    await controller.onLocation(initial.sessionId, anchor);
    await controller.onLocation(initial.sessionId, eligibleSample);
    await controller.onLocation(initial.sessionId, eligibleSample);
    await controller.onLocation(
      initial.sessionId,
      ValidLocationSample(
        timestamp: timestamp.add(const Duration(seconds: 2)),
        latitude: 91,
        longitude: 31,
        accuracyMeters: 10,
        speedKph: 5,
      ),
    );

    final result = (await store.readSnapshot()).trackingState!;
    expect(
      result.acceptedGpsDistanceMeters,
      initial.acceptedGpsDistanceMeters +
          geographicDistanceMeters(anchor, eligibleSample).floor(),
    );
    await store.dispose();
  });
}

final _journeyPolicy = JourneyPolicy(
  stages: const [
    JourneyStage(id: 'delta', ordinal: 0, requiredProgress: 1000),
  ],
  conversions: const JourneyConversionConfig(
    distanceProgressAward: 10,
    stepProgressPerStep: 1,
    exerciseProgressAward: 10,
  ),
);
