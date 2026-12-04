import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/quest_gateway_port.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

class _QuestScenario {
  const _QuestScenario({
    required this.cacheEntry,
    required this.unknownChoiceId,
  });

  final QuestCacheEntry cacheEntry;
  final String unknownChoiceId;
}

class _UnusedQuestGateway implements QuestGatewayPort {
  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) {
    throw StateError(
        'Selecting a cached quest choice must not call the gateway.');
  }
}

_QuestScenario _scenarioFromSeeds(int choiceCountSeed, int selectionSeed) {
  final choiceCount = 2 + choiceCountSeed.remainder(3).abs();
  final choices = List.generate(
    choiceCount,
    (index) => QuestChoice(
      id: 'choice-$choiceCountSeed-$index',
      label: 'Choice $index',
      objective: 'Complete objective $choiceCountSeed-$index',
    ),
  );
  final rewards = Map<String, int>.fromEntries(
    choices.map(
      (choice) => MapEntry(choice.id, selectionSeed.remainder(1000).abs() + 1),
    ),
  );
  final payload = GeneratedQuestPayload(
    title: 'Generated quest $choiceCountSeed',
    narrative: 'A safe generated quest for property testing.',
    choices: choices,
    rewards: rewards,
    rewardMultiplier: 1,
    contentVersion: 'property-test-v1',
  );
  final hasPersistedSelection = selectionSeed.isEven;
  final selectedChoiceId = hasPersistedSelection ? choices.first.id : null;
  final cacheEntry = QuestCacheEntry.accepted(
    id: 'quest-$choiceCountSeed',
    payload: payload,
    selectedChoiceId: selectedChoiceId,
    rewardApplicationId:
        hasPersistedSelection ? 'reward-application-$choiceCountSeed' : null,
  );

  return _QuestScenario(
    cacheEntry: cacheEntry,
    unknownChoiceId: 'unknown-choice-$choiceCountSeed-$selectionSeed',
  );
}

void main() {
  final scenarioGenerator = any.combine2<int, int, _QuestScenario>(
    any.int,
    any.int,
    _scenarioFromSeeds,
  );

  // Feature: chronos-of-the-nile, Property 15: Unknown quest choices leave
  // quest state unchanged.
  // Validates: Requirements 5.11
  Glados<_QuestScenario>(
    scenarioGenerator,
    ExploreConfig(numRuns: 100),
  ).test(
    'an absent choice identifier preserves objectives, rewards, and selection state',
    (scenario) async {
      final store = FakeGameStore(questCacheEntry: scenario.cacheEntry);
      final controller = QuestController(
        gateway: _UnusedQuestGateway(),
        store: store,
      );
      final before = scenario.cacheEntry;
      final beforePayload = before.payload!;
      final beforeObjectives = {
        for (final choice in beforePayload.choices) choice.id: choice.objective,
      };
      final beforeRewards = Map<String, int>.from(beforePayload.rewards);
      final beforeSelectedChoiceId = before.selectedChoiceId;
      final beforeRewardApplicationId = before.rewardApplicationId;

      final result = await controller.selectChoice(scenario.unknownChoiceId);
      final after = await store.readQuestCacheEntry();
      final afterSnapshot = await store.readSnapshot();

      expect(
          beforePayload.choices
              .any((choice) => choice.id == scenario.unknownChoiceId),
          isFalse);
      expect(result.outcome, QuestSelectionOutcome.invalidChoice);
      expect(result.rewardAmount, isNull);
      expect(after, isNotNull);
      expect(
        {
          for (final choice in after!.payload!.choices)
            choice.id: choice.objective,
        },
        beforeObjectives,
      );
      expect(after.payload!.rewards, beforeRewards);
      expect(after.selectedChoiceId, beforeSelectedChoiceId);
      expect(after.rewardApplicationId, beforeRewardApplicationId);
      expect(result.presentation.selectedChoiceId, beforeSelectedChoiceId);
      expect(afterSnapshot.transactions, isEmpty);

      await store.dispose();
    },
  );
}
