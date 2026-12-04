import 'package:chronos_of_the_nile/application/judgment_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

void main() {
  // Feature: chronos-of-the-nile, Property 22: The third heart weight causes
  // one complete judgment reset.
  // Validates: Requirements 7.6, 7.7, 7.8, 7.9, 7.10
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('the third distinct low-step date issues one preserving judgment',
      (progressSeed, balanceSeed) async {
    final day = DateTime(2026, 1, 3);
    final progress = (progressSeed % 1000000).abs() + 1;
    final balance = (balanceSeed % 1000000).abs() + 1;
    final location = ValidLocationSample(
      timestamp: day,
      latitude: 30,
      longitude: 31,
      accuracyMeters: 1,
      speedKph: 0,
    );
    final state = TrackingStateSnapshot(
      sessionId: 'session',
      territoryProgress: 'old-territory',
      journeyStageId: 'stage',
      journeyProgress: progress,
      dailyStepTotalDate: day,
      dailyStepTotal: 0,
      dailyStepTotals: {localDateKeyFor(day): 0},
      latestValidLocation: location,
      discoveredTerritoryCells: const {'kept-cell'},
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        trackingState: state,
        transactions: [
          ScarabTransaction(
            id: 'reward',
            amount: balance,
            reason: 'Reward',
            completedAt: DateTime.utc(2026),
            idempotencyKey: 'reward',
          ),
        ],
        heartWeights: [
          HeartWeight(localDate: DateTime(2026, 1, 1), createdAt: day),
          HeartWeight(localDate: DateTime(2026, 1, 2), createdAt: day),
        ],
      ),
    );
    final controller = JudgmentController(
      gameStore: store,
      outposts: const [NileOutpost(id: 'nearest', latitude: 30, longitude: 31)],
      judgmentIdFactory: () => 'judgment-$progressSeed-$balanceSeed',
    );

    final result = await controller.evaluateLocalDate(day);
    final snapshot = await store.readSnapshot();
    final tracking = snapshot.trackingState!;

    expect(result.judgmentIssued, isTrue);
    expect(snapshot.judgments, hasLength(1));
    expect(snapshot.judgments.single.triggerDates.map(localDateKeyFor),
        ['2026-01-01', '2026-01-02', '2026-01-03']);
    expect(snapshot.heartWeightCount, 0);
    expect(tracking.territoryProgress, 'nearest');
    expect(tracking.journeyProgress, 0);
    expect(tracking.discoveredTerritoryCells, {'kept-cell'});
    expect(snapshot.scarabBalance.value, balance);
    await store.dispose();
  });
}
