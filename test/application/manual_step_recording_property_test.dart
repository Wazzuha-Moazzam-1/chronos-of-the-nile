import 'package:chronos_of_the_nile/application/exploration_controller.dart';
import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

void main() {
  // Feature: chronos-of-the-nile, Property 7: A positive manual step entry
  // creates one activity and applies its configured progress exactly once.
  // Validates: Requirements 3.1, 3.2, 3.3, 3.4
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('a positive recorded count is committed once to its local date',
      (dateSeed, amountSeed) async {
    final amount = amountSeed.abs() % 1000000 + 1;
    final recordedAt =
        DateTime(2026, 1, 1, 12).add(Duration(days: dateSeed % 300));
    final localDate = localCalendarDate(recordedAt);
    final initial = TrackingStateSnapshot(
      sessionId: 'manual-steps-$dateSeed-$amountSeed',
      territoryProgress: 'delta',
      journeyStageId: 'delta',
      journeyProgress: 10,
      dailyStepTotalDate: DateTime(2025, 12, 31),
      dailyStepTotal: 7,
      dailyStepTotals: const {'2025-12-31': 7},
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        sessions: [
          ExplorationSession(
            id: initial.sessionId,
            status: SessionStatus.active,
            startedAt: recordedAt.toUtc(),
          ),
        ],
        trackingState: initial,
      ),
    );
    final controller = ExplorationController(
      store: store,
      reducer: ExplorationReducer(journeyPolicy: _journeyPolicy),
      activityIdFactory: () => 'manual-step-$dateSeed-$amountSeed',
    );

    await controller.recordSteps(
      initial.sessionId,
      amount,
      recordedAt: recordedAt,
    );
    await controller.recordSteps(
      initial.sessionId,
      amount,
      recordedAt: recordedAt,
    );

    final result = (await store.readSnapshot()).trackingState!;
    final expected = _journeyPolicy.awardSteps(initial, amount);
    final localDateKey = localDateKeyFor(localDate);
    expect(result.dailyStepTotals[localDateKey], amount);
    expect(result.dailyStepTotalDate, localDate);
    expect(result.dailyStepTotal, amount);
    expect(result.journeyStageId, expected.journeyStageId);
    expect(result.journeyProgress, expected.journeyProgress);
    expect(result.completedJourneyStageIds, expected.completedJourneyStageIds);
    await store.dispose();
  });
}

final _journeyPolicy = JourneyPolicy(
  stages: const [
    JourneyStage(id: 'delta', ordinal: 0, requiredProgress: 2000000),
  ],
  conversions: const JourneyConversionConfig(
    distanceProgressAward: 1,
    stepProgressPerStep: 1,
    exerciseProgressAward: 10,
  ),
);
