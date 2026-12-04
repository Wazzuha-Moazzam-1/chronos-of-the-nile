import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/quest_gateway_port.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_game_store.dart';

void main() {
  late QuestContext context;

  setUp(() async {
    context = QuestContext(
      generalizedLocation:
          await GeneralizedLocationContext.fromPermittedLocation(
        ValidLocationSample(
          timestamp: DateTime.utc(2026, 1, 2),
          latitude: 30.0444,
          longitude: 31.2357,
          accuracyMeters: 5,
          speedKph: 3,
        ),
      ),
      journeyStageId: 'delta',
      journeyProgress: 10,
    );
  });

  test(
    'Requirement 5.6: accepted quest presentation preserves every payload field',
    () async {
      final store = FakeGameStore();
      final controller = QuestController(
        gateway: _FakeQuestGateway(_payload()),
        store: store,
      );
      addTearDown(store.dispose);

      final presentation =
          await controller.requestQuest(context, networkAvailable: true);

      expect(presentation.availability, QuestAvailability.available);
      expect(presentation.title, 'The Delta Door');
      expect(presentation.narrative, 'A temple door opens beside the river.');
      expect(presentation.choices, hasLength(2));
      expect(presentation.choices.first.objective, 'Read the river marker');
      expect(presentation.choices.first.reward, 25);
      expect(presentation.rewardMultiplier, 1.5);
      expect(presentation.contentVersion, 'v1');
    },
  );

  test(
    'Requirements 5.7 and 5.8: a choice persists with one reward and restores without replay',
    () async {
      final store = FakeGameStore();
      final controller = QuestController(
        gateway: _FakeQuestGateway(_payload()),
        store: store,
        transactionIdGenerator: () => 'reward-transaction',
      );
      addTearDown(store.dispose);

      await controller.requestQuest(context, networkAvailable: true);
      final selection = await controller.selectChoice('observe');
      final afterSelection = await store.readSnapshot();
      final restored = await QuestController(
        gateway: _FakeQuestGateway(_payload()),
        store: store,
      ).restoreQuest();
      final afterRestore = await store.readSnapshot();

      expect(selection.outcome, QuestSelectionOutcome.selected);
      expect(selection.rewardAmount, 25);
      expect(afterSelection.transactions, hasLength(1));
      expect(afterSelection.transactions.single.amount, 25);
      expect(restored.selectedChoiceId, 'observe');
      expect(afterRestore.transactions, hasLength(1));
      expect(afterRestore.transactions.single.idempotencyKey,
          'quest:current-quest:choice:observe');
    },
  );

  test(
    'Requirement 5.11: an unknown choice leaves cache and rewards unchanged',
    () async {
      final store = FakeGameStore();
      final controller = QuestController(
        gateway: _FakeQuestGateway(_payload()),
        store: store,
      );
      addTearDown(store.dispose);

      await controller.requestQuest(context, networkAvailable: true);
      final result = await controller.selectChoice('absent');
      final cache = await store.readQuestCacheEntry();
      final snapshot = await store.readSnapshot();

      expect(result.outcome, QuestSelectionOutcome.invalidChoice);
      expect(cache!.selectedChoiceId, isNull);
      expect(cache.rewardApplicationId, isNull);
      expect(snapshot.transactions, isEmpty);
    },
  );

  test(
    'Requirements 9.4 and 10.3: an offline request presents and stores a safe fallback',
    () async {
      final store = FakeGameStore();
      final gateway = _FakeQuestGateway(_payload());
      final controller = QuestController(gateway: gateway, store: store);
      addTearDown(store.dispose);

      final presentation =
          await controller.requestQuest(context, networkAvailable: false);
      final cache = await store.readQuestCacheEntry();
      final snapshot = await store.readSnapshot();

      expect(presentation.isFallback, isTrue);
      expect(cache!.isFallback, isTrue);
      expect(gateway.callCount, 0);
      expect(snapshot.pendingSync.values.single.kind, PendingSyncKind.quest);
    },
  );
}

Map<String, Object?> _payload() => {
      'title': 'The Delta Door',
      'narrative': 'A temple door opens beside the river.',
      'choices': [
        {
          'id': 'observe',
          'label': 'Observe',
          'objective': 'Read the river marker',
          'requiresOutdoorPhysicalActivity': false,
        },
        {
          'id': 'rest',
          'label': 'Rest',
          'objective': 'Reflect beside the shrine',
          'requiresOutdoorPhysicalActivity': false,
        },
      ],
      'rewards': {'observe': 25, 'rest': 10},
      'rewardMultiplier': 1.5,
      'contentVersion': 'v1',
    };

class _FakeQuestGateway implements QuestGatewayPort {
  _FakeQuestGateway(this.response);

  final Object? response;
  int callCount = 0;

  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) async {
    callCount++;
    return response;
  }
}
