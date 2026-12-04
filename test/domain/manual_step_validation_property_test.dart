import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

void main() {
  // Feature: chronos-of-the-nile, Property 6: Non-positive manual step entries
  // create no activity.
  // Validates: Requirements 3.4
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'a zero or negative recorded count leaves tracking state unchanged',
    (seed) {
      final amount = -seed.abs();
      final state = TrackingStateSnapshot(
        sessionId: 'manual-step-validation-$seed',
        territoryProgress: 'delta',
        journeyStageId: 'delta',
        journeyProgress: seed.abs() % 100,
        dailyStepTotalDate: DateTime(2026, 1, 1),
        dailyStepTotal: seed.abs() % 1000,
        dailyStepTotals: {'2026-01-01': seed.abs() % 1000},
      );
      final transition = _reducer.recordSteps(
        state: state,
        amount: amount,
        recordedAt: DateTime(2026, 1, 2),
        activityId: 'manual-step-$seed',
      );

      expect(transition.state, same(state));
      expect(transition.stepActivity, isNull);
    },
  );
}

final _reducer = ExplorationReducer(
  journeyPolicy: JourneyPolicy(
    stages: const [
      JourneyStage(id: 'delta', ordinal: 0, requiredProgress: 100),
    ],
    conversions: const JourneyConversionConfig(
      distanceProgressAward: 1,
      stepProgressPerStep: 1,
      exerciseProgressAward: 10,
    ),
  ),
);
