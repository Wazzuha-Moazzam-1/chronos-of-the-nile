import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

final _baseTimestamp = DateTime.utc(2026, 1, 1, 12);
const _metersPerLatitudeDegree = 111195.0;

int _positiveModulo(int value, int modulus) {
  final remainder = value % modulus;
  return remainder < 0 ? remainder + modulus : remainder;
}

TrackingStateSnapshot _anchoredState({
  required ValidLocationSample anchor,
  required int journeyProgress,
  required int acceptedGpsDistanceMeters,
}) =>
    TrackingStateSnapshot(
      sessionId: 'short-movement-session',
      territoryProgress: 'territory:anchor',
      journeyStageId: 'delta',
      journeyProgress: journeyProgress,
      acceptedGpsDistanceMeters: acceptedGpsDistanceMeters,
      distanceAnchor: anchor,
      latestValidLocation: anchor,
      dailyStepTotalDate: _baseTimestamp,
      dailyStepTotal: 0,
      processedLocationKeys: const {'anchor-key'},
    );

void main() {
  final reducer = ExplorationReducer(
    journeyPolicy: JourneyPolicy(
      stages: const [
        JourneyStage(id: 'delta', ordinal: 0, requiredProgress: 10000),
      ],
      conversions: const JourneyConversionConfig(
        distanceProgressAward: 25,
        stepProgressPerStep: 1,
        exerciseProgressAward: 25,
      ),
    ),
  );

  // Feature: chronos-of-the-nile, Property 3: Short GPS movement preserves progress and anchor.
  // Validates: Requirements 2.5
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test(
    'a non-duplicate valid sample under 50 meters preserves journey progress and anchor',
    (latitudeSeed, movementSeed) {
      final latitude = 20 + _positiveModulo(latitudeSeed, 100000) / 1000000;
      final movementMeters = 1 + _positiveModulo(movementSeed, 49);
      final anchor = ValidLocationSample(
        timestamp: _baseTimestamp,
        latitude: latitude,
        longitude: 31,
        accuracyMeters: 10,
        speedKph: 5,
      );
      final sample = ValidLocationSample(
        timestamp: _baseTimestamp.add(const Duration(seconds: 1)),
        latitude: latitude + movementMeters / _metersPerLatitudeDegree,
        longitude: 31,
        accuracyMeters: 10,
        speedKph: 5,
      );
      final startingProgress = _positiveModulo(latitudeSeed, 5000);
      final startingDistance = _positiveModulo(movementSeed, 1000000);
      final startingState = _anchoredState(
        anchor: anchor,
        journeyProgress: startingProgress,
        acceptedGpsDistanceMeters: startingDistance,
      );

      expect(geographicDistanceMeters(anchor, sample), lessThan(50));

      final transition = reducer.applyLocation(
        state: startingState,
        sample: sample,
        duplicateKey: 'short-movement-$latitudeSeed-$movementSeed',
      );

      expect(transition.locationAccepted, isTrue);
      expect(transition.state.journeyProgress, startingProgress);
      expect(transition.state.acceptedGpsDistanceMeters, startingDistance);
      expect(transition.state.distanceAnchor, same(anchor));
    },
  );
}
