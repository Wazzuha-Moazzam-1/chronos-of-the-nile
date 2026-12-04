import 'package:chronos_of_the_nile/application/judgment_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

void main() {
  // Feature: chronos-of-the-nile, Property 21: Sufficient daily steps never
  // create a heart weight.
  // Validates: Requirements 7.5
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('a 500-or-greater daily total records no heart weight',
      (daySeed, stepsSeed) async {
    final day = DateTime(2026, 1, 1).add(Duration(days: daySeed % 300));
    final steps = 500 + (stepsSeed % 1000000).abs();
    final state = TrackingStateSnapshot(
      sessionId: 'session',
      territoryProgress: 'delta',
      journeyStageId: 'stage',
      journeyProgress: 40,
      dailyStepTotalDate: day,
      dailyStepTotal: steps,
      dailyStepTotals: {localDateKeyFor(day): steps},
    );
    final store = FakeGameStore(initial: GameSnapshot(trackingState: state));
    final controller = JudgmentController(
      gameStore: store,
      outposts: const [NileOutpost(id: 'outpost', latitude: 30, longitude: 31)],
    );

    final result = await controller.evaluateLocalDate(day);
    final snapshot = await store.readSnapshot();

    expect(result.dailyStepTotal, steps);
    expect(result.heartWeightCreated, isFalse);
    expect(result.heartWeightCount, 0);
    expect(snapshot.heartWeights, isEmpty);
    expect(snapshot.judgments, isEmpty);
    await store.dispose();
  });
}
