import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect, test;

const _distanceProgressAward = 10;
const _stageRequirement = 1000;

ValidLocationSample _sample({
  required DateTime timestamp,
  required double latitude,
  required double longitude,
}) =>
    ValidLocationSample(
      timestamp: timestamp,
      latitude: latitude,
      longitude: longitude,
      accuracyMeters: 10,
      speedKph: 5,
    );

TrackingStateSnapshot _stateWithAnchor({
  required ValidLocationSample anchor,
  required int journeyProgress,
  required int acceptedGpsDistanceMeters,
}) =>
    TrackingStateSnapshot(
      sessionId: 'active-session',
      territoryProgress: 'territory:0:0',
      journeyStageId: 'nile',
      journeyProgress: journeyProgress,
      acceptedGpsDistanceMeters: acceptedGpsDistanceMeters,
      distanceAnchor: anchor,
      processedLocationKeys: const {'anchor-key'},
      dailyStepTotalDate: DateTime.utc(2026, 1, 1),
      dailyStepTotal: 0,
    );

void main() {
  final journeyPolicy = JourneyPolicy(
    stages: const [
      JourneyStage(id: 'nile', ordinal: 0, requiredProgress: _stageRequirement),
      JourneyStage(
          id: 'desert', ordinal: 1, requiredProgress: _stageRequirement),
    ],
    conversions: const JourneyConversionConfig(
      distanceProgressAward: _distanceProgressAward,
      stepProgressPerStep: 1,
      exerciseProgressAward: 1,
    ),
  );
  final reducer = ExplorationReducer(journeyPolicy: journeyPolicy);

  // Feature: chronos-of-the-nile, Property 2: Eligible GPS distance awards once and advances the anchor.
  // Validates: Requirements 2.3, 2.4
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test(
      'each eligible GPS sample receives one award and becomes the distance anchor',
      (
    coordinateSeed,
    progressSeed,
  ) {
    final latitude = (coordinateSeed % 160000) / 1000 - 80;
    final longitude = (coordinateSeed % 358000) / 1000 - 179;
    final timestamp = DateTime.utc(2026, 1, 1).add(
      Duration(microseconds: coordinateSeed % 1000000),
    );
    final anchor = _sample(
      timestamp: timestamp,
      latitude: latitude,
      longitude: longitude,
    );
    final laterSample = _sample(
      timestamp: timestamp.add(const Duration(seconds: 1)),
      latitude: latitude + 0.0005,
      longitude: longitude,
    );
    final startingDistance = progressSeed.abs() % 1000000;
    final initialState = _stateWithAnchor(
      anchor: anchor,
      journeyProgress:
          progressSeed % (_stageRequirement - _distanceProgressAward),
      acceptedGpsDistanceMeters: startingDistance,
    );
    final acceptedDistance =
        geographicDistanceMeters(anchor, laterSample).floor();

    expect(acceptedDistance, greaterThanOrEqualTo(50));

    final transition = reducer.applyLocation(
      state: initialState,
      sample: laterSample,
      duplicateKey: 'later-$coordinateSeed-$progressSeed',
    );

    expect(transition.locationAccepted, isTrue);
    expect(
      transition.state.journeyProgress,
      initialState.journeyProgress + _distanceProgressAward,
    );
    expect(
      transition.state.acceptedGpsDistanceMeters,
      startingDistance + acceptedDistance,
    );
    expect(transition.state.distanceAnchor, same(laterSample));
  });

  test('eligible GPS distance remains after a journey stage reset', () {
    final anchor = _sample(
      timestamp: DateTime.utc(2026, 1, 1),
      latitude: 30,
      longitude: 31,
    );
    final laterSample = _sample(
      timestamp: anchor.timestamp.add(const Duration(seconds: 1)),
      latitude: 30.0005,
      longitude: 31,
    );
    final initialState = _stateWithAnchor(
      anchor: anchor,
      journeyProgress: _stageRequirement - _distanceProgressAward,
      acceptedGpsDistanceMeters: 1200,
    );

    final transition = reducer.applyLocation(
      state: initialState,
      sample: laterSample,
      duplicateKey: 'stage-transition-distance',
    );

    expect(transition.state.journeyStageId, 'desert');
    expect(transition.state.journeyProgress, 0);
    expect(transition.state.completedJourneyStageIds, contains('nile'));
    expect(
      transition.state.acceptedGpsDistanceMeters,
      initialState.acceptedGpsDistanceMeters +
          geographicDistanceMeters(anchor, laterSample).floor(),
    );
  });
}
