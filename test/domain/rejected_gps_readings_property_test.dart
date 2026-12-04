import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

final _baseTimestamp = DateTime.utc(2026, 1, 1, 12);

int _positiveModulo(int value, int modulus) {
  final remainder = value % modulus;
  return remainder < 0 ? remainder + modulus : remainder;
}

ValidLocationSample _validSample(int seed, {int offsetSeconds = 0}) {
  return ValidLocationSample(
    timestamp: _baseTimestamp.add(Duration(seconds: offsetSeconds)),
    latitude: -80 + _positiveModulo(seed, 160000) / 1000,
    longitude: -170 + _positiveModulo(seed, 340000) / 1000,
    accuracyMeters: _positiveModulo(seed, 51).toDouble(),
    speedKph: _positiveModulo(seed, 21).toDouble(),
  );
}

TrackingStateSnapshot _completeState({
  required ValidLocationSample anchor,
  required int seed,
  required String processedLocationKey,
}) {
  final journeyProgress = _positiveModulo(seed, 999);
  return TrackingStateSnapshot(
    sessionId: 'rejected-gps-session',
    territoryProgress: 'territory:committed:${_positiveModulo(seed, 1000)}',
    journeyStageId: 'delta',
    journeyProgress: journeyProgress,
    acceptedGpsDistanceMeters: _positiveModulo(seed, 1000000),
    distanceAnchor: anchor,
    latestValidLocation: anchor,
    discoveredTerritoryCells: {
      'territory:committed:${_positiveModulo(seed, 1000)}',
      'territory:prior:${_positiveModulo(seed, 1000)}',
    },
    processedLocationKeys: {
      'prior-location-$seed',
      processedLocationKey,
    },
    completedJourneyStageIds: const {'river-source'},
    dailyStepTotals: {
      '2025-12-31': _positiveModulo(seed, 1000),
      '2026-01-01': _positiveModulo(seed + 1, 1000),
    },
    dailyStepTotalDate: _baseTimestamp,
    dailyStepTotal: _positiveModulo(seed + 1, 1000),
    recordedExerciseIds: {'exercise-$seed'},
  );
}

void _expectStateUnchanged(
  TrackingStateSnapshot original,
  ExplorationTransition transition,
) {
  final result = transition.state;

  expect(transition.locationAccepted, isFalse);
  expect(transition.discoveredCell, isNull);
  expect(transition.stepActivity, isNull);
  expect(transition.exerciseActivity, isNull);
  expect(result.sessionId, original.sessionId);
  expect(result.territoryProgress, original.territoryProgress);
  expect(result.journeyStageId, original.journeyStageId);
  expect(result.journeyProgress, original.journeyProgress);
  expect(
    result.acceptedGpsDistanceMeters,
    original.acceptedGpsDistanceMeters,
  );
  expect(result.distanceAnchor, same(original.distanceAnchor));
  expect(result.latestValidLocation, same(original.latestValidLocation));
  expect(result.discoveredTerritoryCells, original.discoveredTerritoryCells);
  expect(result.processedLocationKeys, original.processedLocationKeys);
  expect(result.completedJourneyStageIds, original.completedJourneyStageIds);
  expect(result.dailyStepTotals, original.dailyStepTotals);
  expect(result.dailyStepTotalDate, original.dailyStepTotalDate);
  expect(result.dailyStepTotal, original.dailyStepTotal);
  expect(result.recordedExerciseIds, original.recordedExerciseIds);
}

void main() {
  final reducer = ExplorationReducer(
    journeyPolicy: JourneyPolicy(
      stages: const [
        JourneyStage(id: 'delta', ordinal: 0, requiredProgress: 1000),
        JourneyStage(id: 'desert', ordinal: 1, requiredProgress: 1000),
      ],
      conversions: const JourneyConversionConfig(
        distanceProgressAward: 10,
        stepProgressPerStep: 1,
        exerciseProgressAward: 25,
      ),
    ),
  );

  // Feature: chronos-of-the-nile, Property 4: Rejected GPS readings are state preserving.
  // Validates: Requirements 2.8, 2.9
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test(
    'a duplicate valid sample preserves every tracking-state field',
    (stateSeed, sampleSeed) {
      final sample = _validSample(sampleSeed, offsetSeconds: 1);
      final duplicateKey = 'duplicate-$stateSeed-$sampleSeed';
      final state = _completeState(
        anchor: _validSample(stateSeed),
        seed: stateSeed,
        processedLocationKey: duplicateKey,
      );

      expect(sample.isValid, isTrue);
      expect(state.processedLocationKeys, contains(duplicateKey));

      final transition = reducer.applyLocation(
        state: state,
        sample: sample,
        duplicateKey: duplicateKey,
      );

      _expectStateUnchanged(state, transition);
    },
  );

  // Feature: chronos-of-the-nile, Property 4: Rejected GPS readings are state preserving.
  // Validates: Requirements 2.8, 2.9
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test(
    'an out-of-bounds GPS sample preserves every tracking-state field',
    (stateSeed, invalidKindSeed) {
      final invalidSample = ValidLocationSample(
        timestamp: _baseTimestamp.add(const Duration(seconds: 1)),
        latitude: invalidKindSeed.isEven ? 91 : 30,
        longitude: invalidKindSeed.isEven ? 31 : 181,
        accuracyMeters: 10,
        speedKph: 5,
      );
      final state = _completeState(
        anchor: _validSample(stateSeed),
        seed: stateSeed,
        processedLocationKey: 'processed-$stateSeed',
      );

      expect(invalidSample.isValid, isFalse);

      final transition = reducer.applyLocation(
        state: state,
        sample: invalidSample,
        duplicateKey: 'unprocessed-invalid-$stateSeed-$invalidKindSeed',
      );

      _expectStateUnchanged(state, transition);
    },
  );
}
