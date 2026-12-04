import 'game_types.dart';

class JourneyStage {
  const JourneyStage({
    required this.id,
    required this.ordinal,
    required this.requiredProgress,
  })  : assert(id != ''),
        assert(requiredProgress > 0);

  final String id;
  final int ordinal;
  final int requiredProgress;
}

/// Conversion settings are intentionally explicit and injected from local
/// configuration rather than being coupled to platform sensor units.
class JourneyConversionConfig {
  const JourneyConversionConfig({
    required this.distanceProgressAward,
    required this.stepProgressPerStep,
    required this.exerciseProgressAward,
  })  : assert(distanceProgressAward >= 0),
        assert(stepProgressPerStep >= 0),
        assert(exerciseProgressAward >= 0);

  final int distanceProgressAward;
  final int stepProgressPerStep;
  final int exerciseProgressAward;
}

/// Pure journey conversion and stage-transition rules.
class JourneyPolicy {
  JourneyPolicy({
    required Iterable<JourneyStage> stages,
    required this.conversions,
  }) : stages = List.unmodifiable(
            [...stages]..sort((a, b) => a.ordinal.compareTo(b.ordinal))) {
    if (this.stages.isEmpty) {
      throw ArgumentError.value(
          stages, 'stages', 'At least one journey stage is required.');
    }
    if (this.stages.map((stage) => stage.id).toSet().length !=
            this.stages.length ||
        this.stages.map((stage) => stage.ordinal).toSet().length !=
            this.stages.length ||
        this.stages.any((stage) => stage.requiredProgress <= 0)) {
      throw ArgumentError.value(stages, 'stages',
          'Stages need unique ids, unique ordinals, and positive requirements.');
    }
  }

  final List<JourneyStage> stages;
  final JourneyConversionConfig conversions;

  int remainingProgress(TrackingStateSnapshot state) {
    if (state.completedJourneyStageIds.contains(state.journeyStageId)) {
      return 0;
    }
    final stage = _stageFor(state.journeyStageId);
    final remaining = stage.requiredProgress - state.journeyProgress;
    return remaining < 0 ? 0 : remaining;
  }

  TrackingStateSnapshot awardDistance(TrackingStateSnapshot state) =>
      awardProgress(state, conversions.distanceProgressAward);

  TrackingStateSnapshot awardSteps(
      TrackingStateSnapshot state, int stepAmount) {
    if (stepAmount <= 0) {
      return state;
    }
    return awardProgress(state, stepAmount * conversions.stepProgressPerStep);
  }

  TrackingStateSnapshot awardExercise(TrackingStateSnapshot state) =>
      awardProgress(state, conversions.exerciseProgressAward);

  /// Completes at most the current stage per physical activity award. Any
  /// excess is intentionally discarded, never transferred to the next stage.
  TrackingStateSnapshot awardProgress(TrackingStateSnapshot state, int amount) {
    if (amount <= 0 ||
        state.completedJourneyStageIds.contains(state.journeyStageId)) {
      return state;
    }

    final current = _stageFor(state.journeyStageId);
    final nextProgress = state.journeyProgress + amount;
    if (nextProgress < current.requiredProgress) {
      return state.copyWith(journeyProgress: nextProgress);
    }

    final completed = {...state.completedJourneyStageIds, current.id};
    final next = stages.cast<JourneyStage?>().firstWhere(
          (stage) => stage != null && !completed.contains(stage.id),
          orElse: () => null,
        );
    return state.copyWith(
      journeyStageId: next?.id ?? current.id,
      journeyProgress: 0,
      completedJourneyStageIds: completed,
    );
  }

  JourneyStage _stageFor(String id) {
    for (final stage in stages) {
      if (stage.id == id) {
        return stage;
      }
    }
    throw ArgumentError.value(id, 'journeyStageId', 'Unknown journey stage.');
  }
}
