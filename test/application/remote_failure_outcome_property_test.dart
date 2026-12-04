import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/quest_gateway_port.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

class _FailingQuestGateway implements QuestGatewayPort {
  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) =>
      throw StateError('gateway failure');
}

void main() {
  // Feature: chronos-of-the-nile, Property 30: Remote failures select safe,
  // deduplicated local outcomes.
  // Validates: Requirements 10.2, 10.3
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'failed quest requests use a safe fallback and one pending request',
    (seed) async {
      final store = FakeGameStore();
      final quest = QuestController(
        gateway: _FailingQuestGateway(),
        store: store,
        idGenerator: () => 'quest-$seed',
      );
      final context = QuestContext(
        generalizedLocation: GeneralizedLocationContext.fromStoredCellId(
          'grid1-${'a' * 64}',
        ),
        journeyStageId: 'stage-$seed',
        journeyProgress: 0,
      );

      final questResults = await Future.wait([
        quest.requestQuest(context, networkAvailable: true),
        quest.requestQuest(context, networkAvailable: true),
      ]);
      final pending = (await store.readSnapshot()).pendingSync.values;

      expect(questResults.every((result) => result.isFallback), isTrue);
      expect(pending.where((item) => item.kind == PendingSyncKind.quest),
          hasLength(1));
      await store.dispose();
    },
  );
}
