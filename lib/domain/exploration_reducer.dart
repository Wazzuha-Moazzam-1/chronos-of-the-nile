import 'dart:math' as math;

import 'game_types.dart';
import 'journey_policy.dart';

class TerritoryCellQuantizer {
  const TerritoryCellQuantizer({this.cellSizeMeters = 1000});

  final int cellSizeMeters;

  /// Returns a stable local Web-Mercator meter-grid cell identifier.
  String cellFor(ValidLocationSample sample) {
    if (!sample.isValid) {
      throw ArgumentError.value(
          sample, 'sample', 'A territory cell requires a valid location.');
    }
    const earthRadiusMeters = 6378137.0;
    const maxMercatorLatitude = 85.05112878;
    final latitude = sample.latitude
        .clamp(-maxMercatorLatitude, maxMercatorLatitude)
        .toDouble();
    final latitudeRadians = latitude * math.pi / 180;
    final longitudeRadians = sample.longitude * math.pi / 180;
    final x = earthRadiusMeters * longitudeRadians;
    final y = earthRadiusMeters *
        math.log(math.tan(math.pi / 4 + latitudeRadians / 2));
    return 'territory:${(x / cellSizeMeters).floor()}:${(y / cellSizeMeters).floor()}';
  }
}

class ExplorationTransition {
  const ExplorationTransition({
    required this.state,
    this.discoveredCell,
    this.stepActivity,
    this.exerciseActivity,
    this.locationAccepted = false,
  });

  final TrackingStateSnapshot state;
  final String? discoveredCell;
  final StepActivity? stepActivity;
  final ExerciseActivity? exerciseActivity;
  final bool locationAccepted;
}

/// Deterministic rules for GPS, player-recorded steps, and exercise inputs.
class ExplorationReducer {
  ExplorationReducer({
    required this.journeyPolicy,
    this.territoryCells = const TerritoryCellQuantizer(),
  });

  final JourneyPolicy journeyPolicy;
  final TerritoryCellQuantizer territoryCells;

  ExplorationTransition applyLocation({
    required TrackingStateSnapshot state,
    required ValidLocationSample sample,
    required String duplicateKey,
  }) {
    if (!sample.isValid || state.processedLocationKeys.contains(duplicateKey)) {
      return ExplorationTransition(state: state);
    }

    final cell = territoryCells.cellFor(sample);
    final discovered =
        state.discoveredTerritoryCells.contains(cell) ? null : cell;
    var next = state.copyWith(
      territoryProgress: cell,
      latestValidLocation: sample,
      processedLocationKeys: {...state.processedLocationKeys, duplicateKey},
      discoveredTerritoryCells: {...state.discoveredTerritoryCells, cell},
    );

    if (next.distanceAnchor == null) {
      return ExplorationTransition(
        state: next.copyWith(distanceAnchor: sample),
        discoveredCell: discovered,
        locationAccepted: true,
      );
    }

    final distance = geographicDistanceMeters(next.distanceAnchor!, sample);
    if (distance < 50) {
      return ExplorationTransition(
        state: next,
        discoveredCell: discovered,
        locationAccepted: true,
      );
    }

    next = journeyPolicy.awardDistance(next).copyWith(
          acceptedGpsDistanceMeters:
              next.acceptedGpsDistanceMeters + distance.floor(),
          distanceAnchor: sample,
        );
    return ExplorationTransition(
      state: next,
      discoveredCell: discovered,
      locationAccepted: true,
    );
  }

  ExplorationTransition recordSteps({
    required TrackingStateSnapshot state,
    required int amount,
    required DateTime recordedAt,
    required String activityId,
  }) {
    if (amount <= 0) {
      return ExplorationTransition(state: state);
    }

    final localDate = localCalendarDate(recordedAt);
    final localDateKey = localDateKeyFor(localDate);
    final totals = Map<String, int>.of(state.dailyStepTotals);
    totals[localDateKey] = (totals[localDateKey] ?? 0) + amount;
    final activity = StepActivity(
      id: activityId,
      localDate: localDate,
      amount: amount,
      createdAt: recordedAt,
    );
    final progressed = journeyPolicy.awardSteps(state, amount);
    return ExplorationTransition(
      state: progressed.copyWith(
        dailyStepTotals: totals,
        dailyStepTotalDate: localDate,
        dailyStepTotal: totals[localDateKey],
      ),
      stepActivity: activity,
    );
  }

  ExplorationTransition recordExercise({
    required TrackingStateSnapshot state,
    required String activityId,
    required Duration duration,
    required DateTime completedAt,
  }) {
    if (duration <= Duration.zero ||
        state.recordedExerciseIds.contains(activityId)) {
      return ExplorationTransition(state: state);
    }
    final progressed = journeyPolicy.awardExercise(state);
    final activity = ExerciseActivity(
      id: activityId,
      localDate: localCalendarDate(completedAt),
      duration: duration,
      createdAt: completedAt,
      progressAwarded: journeyPolicy.conversions.exerciseProgressAward,
    );
    return ExplorationTransition(
      state: progressed.copyWith(
        recordedExerciseIds: {...state.recordedExerciseIds, activityId},
      ),
      exerciseActivity: activity,
    );
  }
}

/// Great-circle distance in meters, sufficient for the 50-meter rule.
double geographicDistanceMeters(
    ValidLocationSample start, ValidLocationSample end) {
  const earthRadiusMeters = 6371000.0;
  final latitudeDelta = (end.latitude - start.latitude) * math.pi / 180;
  final longitudeDelta = (end.longitude - start.longitude) * math.pi / 180;
  final startLatitude = start.latitude * math.pi / 180;
  final endLatitude = end.latitude * math.pi / 180;
  final a = math.pow(math.sin(latitudeDelta / 2), 2) +
      math.cos(startLatitude) *
          math.cos(endLatitude) *
          math.pow(math.sin(longitudeDelta / 2), 2);
  return earthRadiusMeters * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
}
