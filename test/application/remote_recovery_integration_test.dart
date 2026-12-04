import 'dart:async';

import 'package:chronos_of_the_nile/application/offline_read_policy.dart';
import 'package:chronos_of_the_nile/application/quest_controller.dart';
import 'package:chronos_of_the_nile/application/quest_gateway_port.dart';
import 'package:chronos_of_the_nile/application/sync_coordinator.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_game_store.dart';

final _now = DateTime.utc(2026, 1, 2, 12);
const _timeout = Duration(milliseconds: 10);
const _cell =
    'grid1-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';

void main() {
  test(
    'Requirements 9.1, 9.10, 10.1, 10.2, and 10.3: a timed-out quest request preserves local state through restart and retries once',
    () async {
      final existingTransaction = ScarabTransaction(
        id: 'earned-before-offline',
        amount: 20,
        reason: 'Completed exploration',
        completedAt: _now,
        idempotencyKey: 'earned-before-offline',
      );
      final existingTracking = _trackingState();
      final store = FakeGameStore(
        initial: GameSnapshot(
          trackingState: existingTracking,
          transactions: [existingTransaction],
        ),
      );
      addTearDown(store.dispose);
      final questGateway = _HangingQuestGateway();
      final quest = QuestController(
        gateway: questGateway,
        store: store,
        now: () => _now,
        idGenerator: () => 'quest-pending',
        requestDeadline: _timeout,
      );

      final questResult = await quest.requestQuest(
        _context(),
        networkAvailable: true,
      );
      final beforeRestart = await store.readSnapshot();

      expect(questGateway.timeouts, [_timeout]);
      expect(questResult.isFallback, isTrue);
      expect(beforeRestart.pendingSync.values.map((item) => item.kind).toSet(),
          {PendingSyncKind.quest});

      // A new controller instance represents closing and reopening the app.
      final afterRestartQuest = QuestController(
        gateway: questGateway,
        store: store,
        requestDeadline: _timeout,
      );
      final offline = OfflineReadPolicy(store);

      expect((await afterRestartQuest.restoreQuest()).isFallback, isTrue);
      expect((await offline.readJourney()).value, existingTracking);
      expect((await offline.readLedger()).value, [existingTransaction]);

      final remote = _CompletingRemotePort();
      final retry = SyncCoordinator(
        store: store,
        remotePort: remote,
        requestDeadline: _timeout,
      );
      final retryResult =
          await retry.retryOnConnectivityRestored(networkAvailable: true);

      expect(retryResult.completedCount, 1);
      expect(remote.requests, hasLength(1));
      expect(remote.requests.map((item) => item.kind).toSet(),
          {PendingSyncKind.quest});
      expect((await store.readSnapshot()).pendingSync, isEmpty);
      expect((await store.readQuestCacheEntry())!.payload!.title,
          'Recovered quest');
    },
  );

  test(
    'Requirement 9.3: offline reads expose every corresponding local record and report absent records unavailable',
    () async {
      final transaction = ScarabTransaction(
        id: 'ledger-entry',
        amount: 10,
        reason: 'Quest reward',
        completedAt: _now,
        idempotencyKey: 'ledger-entry',
      );
      final heartWeight = HeartWeight(
        localDate: DateTime.utc(2026, 1, 1),
        createdAt: _now,
      );
      final judgment = AnubisJudgment(
        id: 'judgment',
        triggerDates: [
          DateTime.utc(2025, 12, 30),
          DateTime.utc(2025, 12, 31),
          DateTime.utc(2026, 1, 1),
        ],
        issuedAt: _now,
      );
      final present = FakeGameStore(
        initial: GameSnapshot(
          trackingState: _trackingState(),
          transactions: [transaction],
          heartWeights: [heartWeight],
          judgments: [judgment],
        ),
        questCacheEntry: QuestCacheEntry.fallback(id: 'cached-fallback'),
      );
      final absent = FakeGameStore();
      addTearDown(present.dispose);
      addTearDown(absent.dispose);
      final presentPolicy = OfflineReadPolicy(present);
      final absentPolicy = OfflineReadPolicy(absent);

      expect((await presentPolicy.readJourney()).isAvailable, isTrue);
      expect((await presentPolicy.readTerritories()).value, {'nile-cell'});
      expect((await presentPolicy.readQuest()).value!.isFallback, isTrue);
      expect((await presentPolicy.readLedger()).value, [transaction]);
      expect((await presentPolicy.readHeartWeights()).value, [heartWeight]);
      expect((await presentPolicy.readJudgments()).value, [judgment]);

      expect((await absentPolicy.readJourney()).isAvailable, isFalse);
      expect((await absentPolicy.readTerritories()).isAvailable, isFalse);
      expect((await absentPolicy.readQuest()).isAvailable, isFalse);
      expect((await absentPolicy.readLedger()).isAvailable, isFalse);
      expect((await absentPolicy.readHeartWeights()).isAvailable, isFalse);
      expect((await absentPolicy.readJudgments()).isAvailable, isFalse);
    },
  );

  test(
    'Requirements 5.7 and 5.8: an aborted choice transaction writes neither selection nor reward',
    () async {
      final store = FakeGameStore();
      addTearDown(store.dispose);
      final controller = QuestController(
        gateway: _FixedQuestGateway(_payload()),
        store: store,
        now: () => _now,
        transactionIdGenerator: () => 'reward-transaction',
      );
      await controller.requestQuest(_context(), networkAvailable: true);
      store.abortNextTransaction = true;

      await expectLater(
        controller.selectChoice('restore'),
        throwsA(isA<StateError>()),
      );
      final afterAbort = await store.readQuestCacheEntry();
      expect(afterAbort!.selectedChoiceId, isNull);
      expect(afterAbort.rewardApplicationId, isNull);
      expect((await store.readSnapshot()).transactions, isEmpty);

      final selected = await controller.selectChoice('restore');
      final restored = await QuestController(
        gateway: _FixedQuestGateway(_payload()),
        store: store,
      ).restoreQuest();
      final afterRestore = await store.readSnapshot();

      expect(selected.outcome, QuestSelectionOutcome.selected);
      expect(restored.selectedChoiceId, 'restore');
      expect(afterRestore.transactions, hasLength(1));
      expect(afterRestore.transactions.single.idempotencyKey,
          'quest:current-quest:choice:restore');
    },
  );
}

class _HangingQuestGateway implements QuestGatewayPort {
  final List<Duration> timeouts = [];
  final _response = Completer<Object?>();

  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) {
    timeouts.add(timeout);
    return _response.future;
  }
}

class _FixedQuestGateway implements QuestGatewayPort {
  _FixedQuestGateway(this.response);

  final Object? response;

  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) async =>
      response;
}

class _CompletingRemotePort implements PendingSyncRemotePort {
  final List<PendingSync> requests = [];

  @override
  Future<PendingSyncRemoteResult> complete(
    PendingSync pendingSync, {
    required Duration timeout,
  }) async {
    requests.add(pendingSync);
    return switch (pendingSync.kind) {
      PendingSyncKind.quest => PendingQuestSyncSuccess(
          QuestCacheEntry.accepted(
            id: 'current-quest',
            payload: const QuestPayloadValidator()
                .validateCandidate(_payload())
                .payload!,
          ),
        ),
      PendingSyncKind.mysteryCase => throw StateError('unexpected case sync'),
    };
  }
}

QuestContext _context() => QuestContext(
      generalizedLocation: GeneralizedLocationContext.fromStoredCellId(_cell),
      journeyStageId: 'nile-stage',
      journeyProgress: 12,
    );

TrackingStateSnapshot _trackingState() => TrackingStateSnapshot(
      sessionId: 'offline-session',
      territoryProgress: 'nile-cell',
      journeyStageId: 'nile-stage',
      journeyProgress: 40,
      dailyStepTotalDate: DateTime.utc(2026, 1, 2),
      dailyStepTotal: 250,
      discoveredTerritoryCells: const {'nile-cell'},
    );

Map<String, Object?> _payload() => {
      'title': 'Recovered quest',
      'narrative': 'A quiet temple path opens near the river.',
      'choices': [
        {
          'id': 'restore',
          'label': 'Restore the shrine',
          'objective': 'Complete a quiet reflection.',
          'requiresOutdoorPhysicalActivity': false,
        },
        {
          'id': 'record',
          'label': 'Record the story',
          'objective': 'Write one sentence.',
          'requiresOutdoorPhysicalActivity': false,
        },
      ],
      'rewards': {'restore': 25, 'record': 10},
      'rewardMultiplier': 1.0,
      'contentVersion': 'v1',
    };
