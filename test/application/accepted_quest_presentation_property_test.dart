import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

int _positiveModulo(int value, int modulus) {
  final remainder = value % modulus;
  return remainder < 0 ? remainder + modulus : remainder;
}

GeneratedQuestPayload _acceptedPayload({
  required int contentSeed,
  required int choiceCountSeed,
  required int rewardSeed,
}) {
  final choiceCount = _positiveModulo(choiceCountSeed, 3) + 2;
  final choices = List<QuestChoice>.generate(
    choiceCount,
    (index) => QuestChoice(
      id: 'choice-$contentSeed-$index',
      label: 'Choice $contentSeed-$index',
      objective: 'Complete objective $contentSeed-$index.',
    ),
  );
  final rewards = <String, int>{
    for (var index = 0; index < choiceCount; index++)
      choices[index].id: _positiveModulo(rewardSeed + index * 211, 1000) + 1,
  };

  return GeneratedQuestPayload(
    title: 'Encounter $contentSeed',
    narrative: 'Narrative for encounter $contentSeed.',
    choices: choices,
    rewards: rewards,
    rewardMultiplier: _positiveModulo(contentSeed, 50) / 10 + 0.1,
    contentVersion: 'v${_positiveModulo(rewardSeed, 1000) + 1}',
  );
}

void main() {
  // Feature: chronos-of-the-nile, Property 14: Accepted quest presentation
  // preserves contract data.
  // Validates: Requirements 5.6
  Glados3<int, int, int>(
    any.int,
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test(
    'an accepted quest presentation preserves every payload field',
    (contentSeed, choiceCountSeed, rewardSeed) {
      final payload = _acceptedPayload(
        contentSeed: contentSeed,
        choiceCountSeed: choiceCountSeed,
        rewardSeed: rewardSeed,
      );
      final presentation = QuestPresentation.fromCache(
        QuestCacheEntry.accepted(id: 'quest-$contentSeed', payload: payload),
      );

      expect(presentation.availability, QuestAvailability.available);
      expect(presentation.title, payload.title);
      expect(presentation.narrative, payload.narrative);
      expect(presentation.rewardMultiplier, payload.rewardMultiplier);
      expect(presentation.contentVersion, payload.contentVersion);
      expect(presentation.choices, hasLength(payload.choices.length));

      for (var index = 0; index < payload.choices.length; index++) {
        final expectedChoice = payload.choices[index];
        final displayedChoice = presentation.choices[index];
        expect(displayedChoice.id, expectedChoice.id);
        expect(displayedChoice.label, expectedChoice.label);
        expect(displayedChoice.objective, expectedChoice.objective);
        expect(displayedChoice.reward, payload.rewards[expectedChoice.id]);
      }
    },
  );
}
