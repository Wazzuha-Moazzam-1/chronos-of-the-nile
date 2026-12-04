import 'package:chronos_of_the_nile/data/game_store.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_game_store.dart';

void main() {
  test('a failed fake transaction does not expose staged state', () async {
    final store = FakeGameStore();
    final entry = ScarabTransaction(
      id: 'reward-1',
      amount: 10,
      reason: 'quest',
      completedAt: DateTime.utc(2025),
      idempotencyKey: 'reward-1',
    );

    await expectLater(
      store.writeTxn((transaction) async {
        await transaction.appendScarabTransaction(entry);
        throw StateError('rollback');
      }),
      throwsStateError,
    );

    expect((await store.readSnapshot()).scarabBalance.value, 0);
    await store.dispose();
  });

  test('pending synchronization is deduplicated within a transaction',
      () async {
    final store = FakeGameStore();
    final pending = PendingSync(
      id: 'quest-1',
      kind: PendingSyncKind.quest,
      deduplicationKey: 'latest-quest',
      requestBody: const {'journeyStageId': 'memphis', 'journeyProgress': 1},
      createdAt: DateTime.utc(2025),
    );

    final inserted = await store.writeTxn((transaction) async {
      final first = await transaction.enqueuePendingSyncOnce(pending);
      final second = await transaction.enqueuePendingSyncOnce(pending);
      return [first, second];
    });

    expect(inserted, [true, false]);
    expect((await store.readSnapshot()).pendingSync, hasLength(1));
    await store.dispose();
  });

  test('an unrelated transaction retains typed mystery-case snapshot state',
      () async {
    final caseFile = _caseFile();
    final activeCase = ActiveCase(
      caseFile: caseFile,
      startedAt: DateTime.utc(2025),
      distanceBaselineMeters: 0,
    );
    final caseCacheEntry = CaseGenerationCacheEntry.fallback(
      id: 'case-cache',
    );
    final closedCase = ClosedCaseMetadata(
      source: CaseSource.anubisLostSoulInvestigation,
      category: CaseCategory('lost-soul'),
      difficulty: CaseDifficulty(2),
      closureKind: CaseClosureKind.resolved,
      closedAt: DateTime.utc(2025),
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: activeCase,
        caseGenerationCacheEntry: caseCacheEntry,
        closedCaseMetadata: [closedCase],
      ),
    );

    await store.writeTxn((transaction) => transaction.appendScarabTransaction(
          ScarabTransaction(
            id: 'unrelated-reward',
            amount: 10,
            reason: 'quest',
            completedAt: DateTime.utc(2025),
            idempotencyKey: 'unrelated-reward',
          ),
        ));

    final snapshot = await store.readSnapshot();
    expect(snapshot.activeCase, same(activeCase));
    expect(snapshot.caseGenerationCacheEntry, same(caseCacheEntry));
    expect(snapshot.closedCaseMetadata, [closedCase]);
    await store.dispose();
  });

  test('case storage operations expose only typed case state', () async {
    final fake = FakeGameStore();
    final GameStore store = fake;
    final caseFile = _caseFile();
    final firstActive = ActiveCase(
      caseFile: caseFile,
      startedAt: DateTime.utc(2025),
      distanceBaselineMeters: 10,
    );
    final replacementActive = ActiveCase(
      caseFile: caseFile,
      startedAt: DateTime.utc(2025, 1, 2),
      distanceBaselineMeters: 20,
    );
    final cacheEntry = CaseGenerationCacheEntry.fallback(id: 'case-cache');
    final closedCase = ClosedCaseMetadata(
      source: caseFile.source,
      category: caseFile.category,
      difficulty: caseFile.difficulty,
      closureKind: CaseClosureKind.resolved,
      closedAt: DateTime.utc(2025, 1, 3),
    );
    final resolvedCase = _resolvedCaseFile(caseFile);

    await store.writeTxn((transaction) async {
      expect(await transaction.readActiveCase(), isNull);
      await transaction.saveActiveCase(firstActive);
      await transaction.saveActiveCase(replacementActive);
      expect(await transaction.readActiveCase(), same(replacementActive));

      await transaction.saveCaseGenerationCacheEntry(cacheEntry);
      expect(
          await transaction.readCaseGenerationCacheEntry(), same(cacheEntry));

      expect(await transaction.saveResolvedCaseFileIfNew(resolvedCase), isTrue);
      expect(
          await transaction.saveResolvedCaseFileIfNew(resolvedCase), isFalse);
      await transaction.appendClosedCaseMetadata(closedCase);
      expect(await transaction.readResolvedCaseFiles(), [resolvedCase]);
      expect(await transaction.readClosedCaseMetadata(), [closedCase]);
    });

    expect(await store.readActiveCase(), same(replacementActive));
    expect(await store.readCaseGenerationCacheEntry(), same(cacheEntry));
    expect(await store.readResolvedCaseFiles(), [resolvedCase]);
    expect(await store.readClosedCaseMetadata(), [closedCase]);
    await fake.dispose();
  });

  test('case pending promotion atomically replaces only a matching fallback',
      () async {
    final caseFile = _caseFile();
    final pending = PendingSync(
      id: 'case-pending',
      kind: PendingSyncKind.mysteryCase,
      deduplicationKey: 'case-request',
      requestBody: const {'generalizedLocationCell': 'cell-1'},
      createdAt: DateTime.utc(2025),
    );
    final fallback = CaseGenerationCacheEntry.fallback(id: 'case-cache');
    final offered = CaseGenerationCacheEntry.offered(
      id: 'case-offer',
      offeredCase: caseFile,
    );
    final fake = FakeGameStore(
      initial: GameSnapshot(
        pendingSync: [pending],
        caseGenerationCacheEntry: fallback,
      ),
    );
    final GameStore store = fake;

    fake.abortNextTransaction = true;
    await expectLater(
      store.writeTxn((transaction) => transaction.promotePendingCaseOffer(
            pendingSync: pending,
            offeredCaseEntry: offered,
          )),
      throwsStateError,
    );
    expect(await store.readCaseGenerationCacheEntry(), same(fallback));
    expect((await store.readSnapshot()).pendingSync, hasLength(1));
    expect(await store.readActiveCase(), isNull);

    final promoted = await store.writeTxn(
      (transaction) => transaction.promotePendingCaseOffer(
        pendingSync: pending,
        offeredCaseEntry: offered,
      ),
    );

    expect(promoted, isTrue);
    expect(await store.readCaseGenerationCacheEntry(), same(offered));
    expect((await store.readSnapshot()).pendingSync, isEmpty);
    expect(await store.readActiveCase(), isNull);

    final stalePending = PendingSync(
      id: 'case-pending-2',
      kind: PendingSyncKind.mysteryCase,
      deduplicationKey: 'case-request-2',
      requestBody: const {'generalizedLocationCell': 'cell-2'},
      createdAt: DateTime.utc(2025, 1, 2),
    );
    final promotedOverOffer = await store.writeTxn((transaction) async {
      await transaction.enqueuePendingSyncOnce(stalePending);
      return transaction.promotePendingCaseOffer(
        pendingSync: stalePending,
        offeredCaseEntry: offered,
      );
    });

    expect(promotedOverOffer, isFalse);
    expect(await store.readCaseGenerationCacheEntry(), same(offered));
    expect((await store.readSnapshot()).pendingSync, hasLength(1));
    await fake.dispose();
  });
}

ResolvedCaseFile _resolvedCaseFile(MysteryCase caseFile) => ResolvedCaseFile(
      caseFile: caseFile,
      completedEvidenceIds:
          caseFile.discoverySteps.map((step) => step.evidence.id).toSet(),
      finalResolution: caseFile.finalResolution,
      xpAwards: [
        CaseXpAward(
          idempotencyKey: 'case:${caseFile.id}:completion:xp',
          tier: CaseXpTier.caseCompletion,
          completedAt: DateTime.utc(2025, 1, 3),
        ),
      ],
      appliedScarabRewardIds: {'case:${caseFile.id}:completion:scarabs'},
      scarabRewardReceipts: [
        CaseScarabRewardReceipt(
          idempotencyKey: 'case:${caseFile.id}:completion:scarabs',
          amount: caseFile.rewards.completionScarabReward,
          completedAt: DateTime.utc(2025, 1, 3),
        ),
      ],
      resolvedAt: DateTime.utc(2025, 1, 3),
    );

MysteryCase _caseFile() => MysteryCase(
      id: 'case-1',
      source: CaseSource.anubisLostSoulInvestigation,
      category: CaseCategory('lost-soul'),
      difficulty: CaseDifficulty(2),
      durationMinutes: 15,
      discoverySteps: [
        DiscoveryStep(
          id: 'observe',
          ordinal: 1,
          instruction: 'Inspect a nearby public path for Anubis.',
          evidence: EvidenceItem(
            id: 'mark',
            fact: 'Anubis left a jackal mark in the Duat.',
          ),
          xpTier: CaseXpTier.smallClue,
          scarabReward: 50,
        ),
        DiscoveryStep(
          id: 'investigate',
          ordinal: 2,
          instruction: 'Inspect a nearby public path for Anubis.',
          evidence: EvidenceItem(
            id: 'trail',
            fact: 'Anubis followed the lost soul through the Duat.',
          ),
          xpTier: CaseXpTier.majorDiscovery,
          scarabReward: 100,
        ),
      ],
      theoryChoices: [TheoryChoice(id: 'theory-a', label: 'Anubis found it.')],
      correctTheoryChoiceId: 'theory-a',
      finalResolution: FinalResolution('Anubis resolved the case.'),
      rewards: CaseRewardConfiguration(completionScarabReward: 500),
      contentVersion: 'v1',
    );
