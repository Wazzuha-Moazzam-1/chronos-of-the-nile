import 'package:chronos_of_the_nile/application/offline_read_policy.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

void main() {
  // Feature: chronos-of-the-nile, Property 34: Offline views expose exactly
  // available local data.
  // Validates: Requirements 9.3
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'each offline view reports availability exactly for its locally stored data',
    (seed) async {
      final hasTracking = seed & 1 != 0;
      final hasQuest = seed & 2 != 0;
      final hasLedger = seed & 4 != 0;
      final hasHearts = seed & 8 != 0;
      final hasJudgments = seed & 16 != 0;
      final tracking = TrackingStateSnapshot(
        sessionId: 'session-$seed',
        territoryProgress: 'territory-$seed',
        journeyStageId: 'stage-$seed',
        journeyProgress: 1,
        dailyStepTotalDate: DateTime.utc(2026),
        dailyStepTotal: 0,
        discoveredTerritoryCells: {'cell-$seed'},
      );
      final ledgerEntry = ScarabTransaction(
        id: 'ledger-$seed',
        amount: 1,
        reason: 'Reward',
        completedAt: DateTime.utc(2026),
        idempotencyKey: 'ledger-$seed',
      );
      final heart = HeartWeight(
        localDate: DateTime(2026, 1, 1),
        createdAt: DateTime.utc(2026),
      );
      final judgment = AnubisJudgment(
        id: 'judgment-$seed',
        triggerDates: [
          DateTime(2025, 12, 30),
          DateTime(2025, 12, 31),
          DateTime(2026),
        ],
        issuedAt: DateTime.utc(2026),
      );
      final localQuest =
          hasQuest ? QuestCacheEntry.fallback(id: 'quest-$seed') : null;
      final store = FakeGameStore(
        initial: GameSnapshot(
          trackingState: hasTracking ? tracking : null,
          transactions: hasLedger ? [ledgerEntry] : const [],
          heartWeights: hasHearts ? [heart] : const [],
          judgments: hasJudgments ? [judgment] : const [],
        ),
        questCacheEntry: localQuest,
      );
      final policy = OfflineReadPolicy(store);

      final journey = await policy.readJourney();
      final territories = await policy.readTerritories();
      final quest = await policy.readQuest();
      final ledger = await policy.readLedger();
      final hearts = await policy.readHeartWeights();
      final judgments = await policy.readJudgments();

      expect(journey.isAvailable, hasTracking);
      expect(territories.isAvailable, hasTracking);
      expect(quest.isAvailable, hasQuest);
      expect(ledger.isAvailable, hasLedger);
      expect(hearts.isAvailable, hasHearts);
      expect(judgments.isAvailable, hasJudgments);
      if (hasTracking) {
        expect(journey.value, tracking);
        expect(territories.value, tracking.discoveredTerritoryCells);
      }
      if (hasQuest) expect(quest.value, same(localQuest));
      if (hasLedger) expect(ledger.value, [ledgerEntry]);
      if (hasHearts) expect(hearts.value, [heart]);
      if (hasJudgments) expect(judgments.value, [judgment]);
      await store.dispose();
    },
  );
}
