import 'package:chronos_of_the_nile/application/judgment_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

TrackingStateSnapshot _trackingFor(DateTime day, int steps) =>
    TrackingStateSnapshot(
      sessionId: 'session',
      territoryProgress: 'delta',
      journeyStageId: 'stage',
      journeyProgress: 40,
      dailyStepTotalDate: day,
      dailyStepTotal: steps,
      dailyStepTotals: {localDateKeyFor(day): steps},
      latestValidLocation: ValidLocationSample(
        timestamp: day,
        latitude: 30,
        longitude: 31,
        accuracyMeters: 1,
        speedKph: 0,
      ),
    );

void main() {
  // Feature: chronos-of-the-nile, Property 20: Low-step daily evaluation is
  // date-idempotent.
  // Validates: Requirements 7.2, 7.3, 7.4
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('repeated low-step evaluation creates exactly one heart weight',
      (daySeed, stepSeed) async {
    final day = DateTime(2026, 1, 1).add(Duration(days: daySeed % 300));
    final steps = (stepSeed % 500).abs();
    final store = FakeGameStore(
      initial: GameSnapshot(trackingState: _trackingFor(day, steps)),
    );
    final controller = JudgmentController(
      gameStore: store,
      outposts: const [NileOutpost(id: 'outpost', latitude: 30, longitude: 31)],
      clock: () => DateTime.utc(2026, 12, 1),
    );

    final first = await controller.evaluateLocalDate(day);
    final second = await controller.evaluateLocalDate(day);
    final snapshot = await store.readSnapshot();

    expect(first.heartWeightCreated, isTrue);
    expect(second.heartWeightCreated, isFalse);
    expect(first.heartWeightCount, 1);
    expect(second.heartWeightCount, 1);
    expect(snapshot.heartWeights.map((weight) => weight.localDateKey),
        [localDateKeyFor(day)]);
    expect(snapshot.judgments, isEmpty);
    await store.dispose();
  });
}
