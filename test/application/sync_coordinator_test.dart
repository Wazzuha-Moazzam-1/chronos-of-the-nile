import 'package:chronos_of_the_nile/application/offline_read_policy.dart';
import 'package:chronos_of_the_nile/application/sync_coordinator.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:test/test.dart';
import 'package:glados/glados.dart' hide expect, test;

import '../fakes/fake_game_store.dart';

class _RemotePort implements PendingSyncRemotePort {
  _RemotePort({this.response, this.throws = false});

  final PendingSyncRemoteResult? response;
  final bool throws;
  final List<PendingSync> requests = [];

  @override
  Future<PendingSyncRemoteResult> complete(
    PendingSync pendingSync, {
    required Duration timeout,
  }) async {
    requests.add(pendingSync);
    if (throws) throw StateError('provider credential: secret-token');
    return response ?? const PendingSyncRemoteFailure();
  }
}

PendingSync _pending(PendingSyncKind kind, String key) => PendingSync(
      id: '${kind.name}-$key',
      kind: kind,
      deduplicationKey: key,
      requestBody: {'request': key},
      createdAt: DateTime.utc(2026, 1, 2),
    );

TrackingStateSnapshot _tracking() => TrackingStateSnapshot(
      sessionId: 'session',
      territoryProgress: 'nile',
      journeyStageId: 'stage-1',
      journeyProgress: 20,
      dailyStepTotalDate: DateTime(2026, 1, 2),
      dailyStepTotal: 100,
      discoveredTerritoryCells: const {'territory-1'},
    );

void main() {
  test(
      'successful quest synchronization atomically promotes its cache and removes work',
      () async {
    final pending = _pending(PendingSyncKind.quest, 'cairo');
    final store = FakeGameStore(initial: GameSnapshot(pendingSync: [pending]));
    final quest = QuestCacheEntry.fallback(id: 'current-quest');
    final remote = _RemotePort(response: PendingQuestSyncSuccess(quest));
    final coordinator = SyncCoordinator(store: store, remotePort: remote);

    final result = await coordinator.retryOnConnectivityRestored(
      networkAvailable: true,
    );

    expect(result.completedCount, 1);
    expect((await store.readSnapshot()).pendingSync, isEmpty);
    expect((await store.readQuestCacheEntry())!.id, quest.id);
    expect(remote.requests, [pending]);
    await store.dispose();
  });

  test('failed retries retain the same request and only report safe details',
      () async {
    final pending = _pending(PendingSyncKind.quest, 'quest-context');
    final store = FakeGameStore(initial: GameSnapshot(pendingSync: [pending]));
    final remote = _RemotePort(throws: true);
    final coordinator = SyncCoordinator(store: store, remotePort: remote);

    final first =
        await coordinator.retryOnConnectivityRestored(networkAvailable: true);
    final retained = (await store.readSnapshot()).pendingSync.values.single;
    // A newly constructed coordinator has no in-memory retry state and must
    // restore the identical request from local persistence.
    final restartedCoordinator =
        SyncCoordinator(store: store, remotePort: remote);
    final second = await restartedCoordinator.retryOnConnectivityRestored(
      networkAvailable: true,
    );

    expect(first.retainedCount, 1);
    expect(second.retainedCount, 1);
    expect(retained.id, pending.id);
    expect(retained.requestBody, pending.requestBody);
    expect(remote.requests, [pending, pending]);
    final failure = first.attempts.single.failure!;
    expect(failure.feature, RemoteFeature.quest);
    expect(failure.title, contains('quest'));
    expect(failure.message, isNot(contains('secret-token')));
    expect(failure.message, isNot(contains('credential')));
    await store.dispose();
  });

  test('case synchronization atomically promotes its fallback offer', () async {
    final pending = _pending(PendingSyncKind.mysteryCase, 'case-context');
    final fallback = CaseGenerationCacheEntry.fallback(id: 'case-cache');
    final active = ActiveCase(
      caseFile: _caseOffer().offeredCase!,
      startedAt: DateTime.utc(2026, 1, 2),
      distanceBaselineMeters: 0,
    );
    final offer = _caseOffer();
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: active,
        pendingSync: [pending],
        caseGenerationCacheEntry: fallback,
      ),
    );
    final remote = _RemotePort(response: PendingCaseSyncSuccess(offer));
    final coordinator = SyncCoordinator(store: store, remotePort: remote);

    final result = await coordinator.retryOnConnectivityRestored(
      networkAvailable: true,
    );

    expect(result.completedCount, 1);
    expect((await store.readSnapshot()).pendingSync, isEmpty);
    expect(await store.readCaseGenerationCacheEntry(), same(offer));
    expect((await store.readCaseGenerationCacheEntry())!.offeredCase!.id,
        'recovered-case');
    expect((await store.readActiveCase())!.caseFile.id, 'recovered-case');
    await store.dispose();
  });

  test('failed case retries retain their fallback, request, and active case',
      () async {
    final pending = _pending(PendingSyncKind.mysteryCase, 'case-context');
    final fallback = CaseGenerationCacheEntry.fallback(id: 'case-cache');
    final active = ActiveCase(
      caseFile: _caseOffer().offeredCase!,
      startedAt: DateTime.utc(2026, 1, 2),
      distanceBaselineMeters: 0,
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: active,
        pendingSync: [pending],
        caseGenerationCacheEntry: fallback,
      ),
    );
    final remote = _RemotePort();
    final coordinator = SyncCoordinator(store: store, remotePort: remote);

    final result = await coordinator.retryOnConnectivityRestored(
      networkAvailable: true,
    );
    final snapshot = await store.readSnapshot();

    expect(result.retainedCount, 1);
    expect(snapshot.pendingSync.values.single, same(pending));
    expect(snapshot.caseGenerationCacheEntry, same(fallback));
    expect(snapshot.activeCase, same(active));
    await store.dispose();
  });

  test('offline read policy returns only corresponding locally stored records',
      () async {
    final quest = QuestCacheEntry.fallback(id: 'current-quest');
    final transaction = ScarabTransaction(
      id: 'reward-1',
      amount: 15,
      reason: 'Quest reward',
      completedAt: DateTime.utc(2026),
      idempotencyKey: 'reward-1',
    );
    final heartWeight = HeartWeight(
      localDate: DateTime(2026, 1, 1),
      createdAt: DateTime.utc(2026, 1, 2),
    );
    final judgment = AnubisJudgment(
      id: 'judgment',
      triggerDates: [
        DateTime(2025, 12, 30),
        DateTime(2025, 12, 31),
        DateTime(2026)
      ],
      issuedAt: DateTime.utc(2026, 1, 2),
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        trackingState: _tracking(),
        transactions: [transaction],
        heartWeights: [heartWeight],
        judgments: [judgment],
      ),
      questCacheEntry: quest,
    );
    final policy = OfflineReadPolicy(store);

    final journey = await policy.readJourney();
    final territories = await policy.readTerritories();
    expect(journey.isAvailable, isTrue);
    expect(journey.value!.journeyStageId, 'stage-1');
    expect(journey.value!.journeyProgress, 20);
    expect(territories.value, {'territory-1'});
    expect((await policy.readQuest()).value, quest);
    expect((await policy.readLedger()).value, [transaction]);
    expect((await policy.readHeartWeights()).value, [heartWeight]);
    expect((await policy.readJudgments()).value, [judgment]);
    await store.dispose();
  });

  test(
      'offline read policy never fabricates absent records or reaches a remote port',
      () async {
    final store = FakeGameStore();
    final policy = OfflineReadPolicy(store);

    expect((await policy.readJourney()).isAvailable, isFalse);
    expect((await policy.readTerritories()).isAvailable, isFalse);
    expect((await policy.readQuest()).isAvailable, isFalse);
    expect((await policy.readLedger()).isAvailable, isFalse);
    expect((await policy.readHeartWeights()).isAvailable, isFalse);
    expect((await policy.readJudgments()).isAvailable, isFalse);
    await store.dispose();
  });

  // Feature: chronos-of-the-nile, Property 26: Offline request enqueueing
  // deduplicates by request.
  // Validates: Requirements 9.5, 9.6
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'pending work retains the first stable request for one kind and key',
    (seed) async {
      final key = 'request-${seed.abs()}';
      final first = _pending(PendingSyncKind.quest, key);
      final second = PendingSync(
        id: 'new-id',
        kind: PendingSyncKind.quest,
        deduplicationKey: key,
        requestBody: const {'request': 'replacement'},
        createdAt: DateTime.utc(2030),
      );
      final store = FakeGameStore();

      final inserted = await store.writeTxn((transaction) async => [
            await transaction.enqueuePendingSyncOnce(first),
            await transaction.enqueuePendingSyncOnce(second),
          ]);
      final retained = (await store.readSnapshot()).pendingSync.values.single;

      expect(inserted, [true, false]);
      expect(retained.id, first.id);
      expect(retained.requestBody, first.requestBody);
      await store.dispose();
    },
  );

  // Feature: chronos-of-the-nile, Property 27: Connectivity restoration
  // attempts each pending request once.
  // Validates: Requirements 9.7, 9.9
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'a restoration pass attempts each retained request exactly once',
    (seed) async {
      final count = (seed.abs() % 8) + 1;
      final pending = List.generate(
        count,
        (index) => _pending(PendingSyncKind.quest, 'context-$index'),
      );
      final store = FakeGameStore(initial: GameSnapshot(pendingSync: pending));
      final remote = _RemotePort();
      final coordinator = SyncCoordinator(store: store, remotePort: remote);

      final result =
          await coordinator.retryOnConnectivityRestored(networkAvailable: true);

      expect(result.retainedCount, count);
      expect(remote.requests.map((request) => request.uniqueKey).toSet(),
          pending.map((request) => request.uniqueKey).toSet());
      expect(remote.requests, hasLength(count));
      expect((await store.readSnapshot()).pendingSync.keys,
          pending.map((request) => request.uniqueKey).toSet());
      await store.dispose();
    },
  );
}

CaseGenerationCacheEntry _caseOffer() => CaseGenerationCacheEntry.offered(
      id: 'current-mystery-case-offer',
      offeredCase: MysteryCase(
        id: 'recovered-case',
        source: CaseSource.anubisLostSoulInvestigation,
        category: CaseCategory('lost-soul'),
        difficulty: CaseDifficulty(1),
        durationMinutes: 10,
        discoverySteps: [
          DiscoveryStep(
            id: 'clue-one',
            ordinal: 1,
            instruction: 'Inspect the nearby public walkway for Anubis.',
            evidence: EvidenceItem(id: 'evidence-one', fact: 'Anubis mark.'),
            xpTier: CaseXpTier.smallClue,
            scarabReward: 10,
          ),
          DiscoveryStep(
            id: 'clue-two',
            ordinal: 2,
            instruction: 'Inspect the nearby public square for a jackal.',
            evidence: EvidenceItem(id: 'evidence-two', fact: 'Jackal mark.'),
            xpTier: CaseXpTier.mediumClue,
            scarabReward: 20,
          ),
        ],
        theoryChoices: [TheoryChoice(id: 'theory', label: 'Anubis clue')],
        correctTheoryChoiceId: 'theory',
        finalResolution: FinalResolution('Anubis resolved the case.'),
        rewards: CaseRewardConfiguration(completionScarabReward: 30),
        contentVersion: 'v1',
      ),
    );
