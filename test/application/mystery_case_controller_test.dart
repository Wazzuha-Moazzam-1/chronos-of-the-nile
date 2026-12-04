import 'package:chronos_of_the_nile/application/case_gateway_port.dart';
import 'dart:async';
import 'dart:convert';

import 'package:chronos_of_the_nile/application/mystery_case_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:test/test.dart';

import '../fakes/fake_game_store.dart';

void main() {
  late CaseGenerationContext context;

  setUp(() async {
    context = CaseGenerationContext(
      questContext: QuestContext(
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
      ),
      personalization: PersonalizationProfile(
        sourceCounts: {for (final source in CaseSource.values) source: 0},
        categoryCounts: const {
          'zebra-case': 0,
          'lost-souls': 0,
        },
        difficulty: CaseDifficulty(1),
        resolvedCount: 0,
        abandonedCount: 0,
      ),
    );
  });

  test('request accepts only a locally validated case offer', () async {
    final store = FakeGameStore();
    addTearDown(store.dispose);
    final gateway = _FakeCaseGateway(_candidate());
    final controller = MysteryCaseController(
      gateway: gateway,
      store: store,
      caseIdGenerator: () => 'case-1',
    );

    final result = await controller.request(context, networkAvailable: true);

    expect(gateway.receivedContext, same(context));
    expect(result.accepted, isTrue);
    expect(result.presentation.offer.caseSummary!.caseId, 'case-1');
    expect(result.presentation.offer.caseSummary!.source,
        CaseSource.anubisLostSoulInvestigation);
    expect((await store.readCaseGenerationCacheEntry())!.offeredCase!.id,
        'case-1');
  });

  test('request maps invalid candidates to prose-free fallback', () async {
    final store = FakeGameStore();
    addTearDown(store.dispose);
    final controller = MysteryCaseController(
      gateway: _FakeCaseGateway({'unsafe': 'Provider-only wording'}),
      store: store,
      pendingSyncIdGenerator: () => 'rejected-request',
    );

    final result = await controller.request(context, networkAvailable: true);
    final snapshot = await store.readSnapshot();
    final pending = snapshot.pendingSync.values.single;

    expect(result.accepted, isFalse);
    expect(result.presentation.offer.isFallback, isTrue);
    expect(result.presentation.offer.caseSummary, isNull);
    expect(snapshot.caseGenerationCacheEntry!.isFallback, isTrue);
    expect(snapshot.caseGenerationCacheEntry!.syncState,
        CaseCacheSyncState.pending);
    expect(pending.id, 'rejected-request');
    expect(pending.kind, PendingSyncKind.mysteryCase);
    expect(pending.requestBody, const CaseRequestEncoder().encode(context));
    expect(pending.requestBody.values.whereType<String>(),
        isNot(contains('Provider-only wording')));
  });

  test('offline request saves one canonical fallback and skips the gateway',
      () async {
    final store = FakeGameStore();
    addTearDown(store.dispose);
    var nextRequestId = 0;
    final gateway = _FakeCaseGateway(null);
    final controller = MysteryCaseController(
      gateway: gateway,
      store: store,
      now: () => _time,
      pendingSyncIdGenerator: () => 'pending-${nextRequestId++}',
    );

    await controller.request(context, networkAvailable: false);
    await controller.request(_equivalentContextWithReorderedCategories(context),
        networkAvailable: false);
    final snapshot = await store.readSnapshot();
    final pending = snapshot.pendingSync.values.single;

    expect(gateway.callCount, 0);
    expect(snapshot.caseGenerationCacheEntry!.isFallback, isTrue);
    expect(snapshot.caseGenerationCacheEntry!.syncState,
        CaseCacheSyncState.pending);
    expect(pending.id, 'pending-0');
    expect(pending.requestBody, const CaseRequestEncoder().encode(context));
    expect(pending.deduplicationKey,
        jsonEncode(const CaseRequestEncoder().encode(context)));
  });

  test('callable errors and timeouts retain a fallback retry request',
      () async {
    for (final gateway in [
      _FakeCaseGateway(null, error: StateError('callable failed')),
      _FakeCaseGateway(null, neverCompletes: true),
    ]) {
      final store = FakeGameStore();
      addTearDown(store.dispose);
      final controller = MysteryCaseController(
        gateway: gateway,
        store: store,
        requestDeadline: Duration.zero,
        pendingSyncIdGenerator: () => 'pending-case',
      );

      final result = await controller.request(context, networkAvailable: true);
      final snapshot = await store.readSnapshot();

      expect(result.presentation.offer.isFallback, isTrue);
      expect(snapshot.caseGenerationCacheEntry!.isFallback, isTrue);
      expect(snapshot.pendingSync.values.single.id, 'pending-case');
      expect(snapshot.pendingSync.values.single.requestBody,
          const CaseRequestEncoder().encode(context));
    }
  });

  test('an active case stays local and does not trigger a new-case request',
      () async {
    final active = ActiveCase(
      caseFile: _caseFile('active'),
      startedAt: _time,
      distanceBaselineMeters: 0,
    );
    final store = FakeGameStore(initial: GameSnapshot(activeCase: active));
    addTearDown(store.dispose);
    final gateway = _FakeCaseGateway(_candidate());
    final controller = MysteryCaseController(gateway: gateway, store: store);

    final result = await controller.request(context, networkAvailable: true);

    expect(gateway.callCount, 0);
    expect(result.presentation.activeCase!.caseSummary.caseId, 'active');
    expect((await store.readSnapshot()).pendingSync, isEmpty);
  });

  test('restore keeps the offered case separate from the active case',
      () async {
    final offered = _caseFile('offer');
    final active = ActiveCase(
      caseFile: _caseFile('active'),
      startedAt: _time,
      distanceBaselineMeters: 20,
    );
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: active,
        caseGenerationCacheEntry: CaseGenerationCacheEntry.offered(
          id: 'offer-cache',
          offeredCase: offered,
        ),
      ),
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    final presentation = await controller.restore();

    expect(presentation.activeCase!.caseSummary.caseId, 'active');
    expect(presentation.offer.caseSummary!.caseId, 'offer');
  });

  test('start persists one active case and refuses a second case', () async {
    final firstCase = _caseFile('first-case');
    final store = FakeGameStore(
      initial: GameSnapshot(trackingState: _tracking(120)),
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    final started = await controller.start(firstCase);
    final secondStart = await controller.start(_caseFile('second-case'));
    final active = await store.readActiveCase();

    expect(started.outcome, MysteryCaseCommandOutcome.started);
    expect(active!.caseFile.id, 'first-case');
    expect(active.distanceBaselineMeters, 120);
    expect(secondStart.outcome, MysteryCaseCommandOutcome.activeCaseExists);
    expect(
        secondStart.presentation.activeCase!.caseSummary.caseId, 'first-case');
  });

  test('investigate recomputes distance eligibility and applies one reward',
      () async {
    final caseFile = _caseFile('distance-case', outdoorFirstStep: true);
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: ActiveCase(
          caseFile: caseFile,
          startedAt: _time,
          distanceBaselineMeters: 0,
        ),
        sessions: [_activeSession()],
        trackingState: _tracking(99),
      ),
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    final unavailable = await controller.investigate('clue-1');
    await store.writeTxn(
      (transaction) => transaction.saveTrackingState(_tracking(100)),
    );
    final completed = await controller.investigate('clue-1');
    final replay = await controller.investigate('clue-1');
    final active = await store.readActiveCase();
    final transactions = (await store.readSnapshot()).transactions;

    expect(unavailable.outcome, MysteryCaseCommandOutcome.stepUnavailable);
    expect(completed.outcome, MysteryCaseCommandOutcome.stepCompleted);
    expect(replay.outcome, MysteryCaseCommandOutcome.stepAlreadyCompleted);
    expect(active!.completedStepIds, {'clue-1'});
    expect(active.evidenceIds, {'evidence-1'});
    expect(active.xpAwards.single.idempotencyKey,
        'case:distance-case:step:clue-1:xp');
    expect(active.appliedScarabRewardIds,
        {'case:distance-case:step:clue-1:scarabs'});
    expect(transactions, hasLength(1));
    expect(transactions.single.amount, 10);
    expect(transactions.single.idempotencyKey,
        'case:distance-case:step:clue-1:scarabs');
  });

  test(
      'theory selection persists and correct resolution atomically closes case',
      () async {
    final caseFile = _caseFile('resolved-case');
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: _allEvidenceRecovered(caseFile),
        trackingState: _tracking(400),
      ),
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    final selected = await controller.selectTheory('theory-1');
    expect((await store.readActiveCase())!.selectedTheoryChoiceId, 'theory-1');

    final result = await controller.resolve('theory-1');
    final archive = await store.readResolvedCaseFiles();
    final snapshot = await store.readSnapshot();
    final replay = await controller.resolve('theory-1');

    expect(selected.outcome, MysteryCaseCommandOutcome.theorySelected);
    expect(result.outcome, MysteryCaseCommandOutcome.resolved);
    expect(
        result.resolvedCase!.finalResolution.text, 'Anubis resolved the case.');
    expect(archive, hasLength(1));
    expect(archive.single.caseFile.id, 'resolved-case');
    expect(archive.single.progressXp.value, 650);
    expect(archive.single.scarabRewardReceipts.single.idempotencyKey,
        'case:resolved-case:completion:scarabs');
    expect(snapshot.activeCase, isNull);
    expect(snapshot.closedCaseMetadata, hasLength(1));
    expect(snapshot.closedCaseMetadata.single.closureKind,
        CaseClosureKind.resolved);
    expect(snapshot.transactions, hasLength(1));
    expect(snapshot.transactions.single.idempotencyKey,
        'case:resolved-case:completion:scarabs');
    expect(replay.outcome, MysteryCaseCommandOutcome.noActiveCase);
    expect(await store.readResolvedCaseFiles(), hasLength(1));
    expect((await store.readSnapshot()).closedCaseMetadata, hasLength(1));
    expect((await store.readSnapshot()).transactions, hasLength(1));
  });

  test('abandon clears only the active case and records abandonment metadata',
      () async {
    final active = _allEvidenceRecovered(_caseFile('abandoned-case'));
    final existingArchive = _resolvedCaseFile(_caseFile('archived-case'));
    final offered = CaseGenerationCacheEntry.offered(
      id: 'case-offer',
      offeredCase: _caseFile('offered-case'),
    );
    final existingTransaction = ScarabTransaction(
      id: 'existing-ledger-row',
      amount: 25,
      reason: 'Existing reward',
      completedAt: _time,
      idempotencyKey: 'existing-reward',
    );
    final tracking = _tracking(50);
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: active,
        caseGenerationCacheEntry: offered,
        transactions: [existingTransaction],
        trackingState: tracking,
      ),
      resolvedCaseFiles: [existingArchive],
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    final result = await controller.abandon();
    final snapshot = await store.readSnapshot();

    expect(result.outcome, MysteryCaseCommandOutcome.abandoned);
    expect(snapshot.activeCase, isNull);
    expect(snapshot.closedCaseMetadata, hasLength(1));
    expect(snapshot.closedCaseMetadata.single.closureKind,
        CaseClosureKind.abandoned);
    expect(snapshot.transactions, [existingTransaction]);
    expect(snapshot.caseGenerationCacheEntry, same(offered));
    expect(snapshot.trackingState, same(tracking));
    expect(await store.readResolvedCaseFiles(), [existingArchive]);
  });

  test('aborted investigation leaves evidence, XP, and Scarabs unchanged',
      () async {
    final caseFile = _caseFile('investigate-rollback');
    final store = FakeGameStore(
      initial: GameSnapshot(
        activeCase: ActiveCase(
          caseFile: caseFile,
          startedAt: _time,
          distanceBaselineMeters: 0,
        ),
      ),
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    store.abortNextTransaction = true;
    await expectLater(controller.investigate('clue-1'), throwsStateError);

    var active = await store.readActiveCase();
    expect(active!.completedStepIds, isEmpty);
    expect(active.xpAwards, isEmpty);
    expect(active.appliedScarabRewardIds, isEmpty);
    expect((await store.readSnapshot()).transactions, isEmpty);

    final retry = await controller.investigate('clue-1');
    active = await store.readActiveCase();
    expect(retry.outcome, MysteryCaseCommandOutcome.stepCompleted);
    expect(active!.xpAwards, hasLength(1));
    expect((await store.readSnapshot()).transactions, hasLength(1));
  });

  test('aborted resolution retains the active case and no partial closure',
      () async {
    final caseFile = _caseFile('resolve-rollback');
    final store = FakeGameStore(
      initial: GameSnapshot(activeCase: _allEvidenceRecovered(caseFile)),
    );
    addTearDown(store.dispose);
    final controller = _controller(store);

    store.abortNextTransaction = true;
    await expectLater(controller.resolve('theory-1'), throwsStateError);

    expect((await store.readActiveCase())!.caseFile.id, 'resolve-rollback');
    expect(await store.readResolvedCaseFiles(), isEmpty);
    expect((await store.readSnapshot()).closedCaseMetadata, isEmpty);
    expect((await store.readSnapshot()).transactions, isEmpty);

    final retry = await controller.resolve('theory-1');
    expect(retry.outcome, MysteryCaseCommandOutcome.resolved);
    expect(await store.readActiveCase(), isNull);
    expect(await store.readResolvedCaseFiles(), hasLength(1));
    expect((await store.readSnapshot()).closedCaseMetadata, hasLength(1));
    expect((await store.readSnapshot()).transactions, hasLength(1));
  });
}

final _time = DateTime.utc(2026, 1, 2, 12);

MysteryCaseController _controller(FakeGameStore store) {
  var transactionNumber = 0;
  return MysteryCaseController(
    gateway: _FakeCaseGateway(null),
    store: store,
    now: () => _time,
    transactionIdGenerator: () => 'case-ledger-${transactionNumber++}',
  );
}

TrackingStateSnapshot _tracking(int acceptedDistanceMeters) =>
    TrackingStateSnapshot(
      sessionId: 'session',
      territoryProgress: '0',
      journeyStageId: 'delta',
      journeyProgress: 10,
      acceptedGpsDistanceMeters: acceptedDistanceMeters,
      dailyStepTotalDate: _time,
      dailyStepTotal: 0,
    );

ExplorationSession _activeSession() => ExplorationSession(
      id: 'session',
      status: SessionStatus.active,
      startedAt: _time,
    );

ActiveCase _allEvidenceRecovered(MysteryCase caseFile) => ActiveCase(
      caseFile: caseFile,
      startedAt: _time,
      distanceBaselineMeters: 0,
      completedStepIds: caseFile.discoverySteps.map((step) => step.id),
      evidenceIds: caseFile.discoverySteps.map((step) => step.evidence.id),
      xpAwards: [
        for (final step in caseFile.discoverySteps)
          CaseXpAward(
            idempotencyKey:
                MysteryCaseReducer.stepXpAwardId(caseFile.id, step.id),
            tier: step.xpTier,
            completedAt: _time,
          ),
      ],
      appliedScarabRewardIds: [
        for (final step in caseFile.discoverySteps)
          MysteryCaseReducer.stepScarabRewardId(caseFile.id, step.id),
      ],
    );

CaseGenerationContext _equivalentContextWithReorderedCategories(
  CaseGenerationContext original,
) =>
    CaseGenerationContext(
      questContext: original.questContext,
      personalization: PersonalizationProfile(
        sourceCounts: {
          for (final source in CaseSource.values)
            source: original.personalization.sourceCounts[source]!,
        },
        categoryCounts: const {
          'lost-souls': 0,
          'zebra-case': 0,
        },
        difficulty: original.personalization.difficulty,
        resolvedCount: original.personalization.resolvedCount,
        abandonedCount: original.personalization.abandonedCount,
      ),
    );

ResolvedCaseFile _resolvedCaseFile(MysteryCase caseFile) => ResolvedCaseFile(
      caseFile: caseFile,
      completedEvidenceIds:
          caseFile.discoverySteps.map((step) => step.evidence.id),
      finalResolution: caseFile.finalResolution,
      xpAwards: const [],
      appliedScarabRewardIds: const [],
      scarabRewardReceipts: const [],
      resolvedAt: _time,
    );

Map<String, Object?> _candidate() => {
      'caseSource': 'anubisLostSoulInvestigation',
      'caseCategory': 'lost-souls',
      'caseDifficulty': 1,
      'durationMinutes': 10,
      'contentVersion': 'v1',
      'discoverySteps': [
        {
          'id': 'clue-1',
          'ordinal': 1,
          'instruction': 'Examine a nearby public walkway for Anubis signs.',
          'evidence': {'id': 'evidence-1', 'fact': 'Anubis marked the reed.'},
          'xpTier': 'smallClue',
          'scarabReward': 10,
        },
        {
          'id': 'clue-2',
          'ordinal': 2,
          'instruction': 'Study the Duat record in the public square.',
          'evidence': {
            'id': 'evidence-2',
            'fact': 'The lost soul sought Maat.',
          },
          'xpTier': 'mediumClue',
          'scarabReward': 20,
        },
      ],
      'theoryChoices': [
        {'id': 'theory-1', 'label': 'Anubis found the lost soul.'},
      ],
      'correctTheoryChoiceId': 'theory-1',
      'finalResolution': 'Anubis resolved the Duat investigation.',
      'completionScarabReward': 50,
    };

MysteryCase _caseFile(String id, {bool outdoorFirstStep = false}) =>
    MysteryCase(
      id: id,
      source: CaseSource.anubisLostSoulInvestigation,
      category: CaseCategory('lost-souls'),
      difficulty: CaseDifficulty(1),
      durationMinutes: 10,
      discoverySteps: [
        DiscoveryStep(
          id: 'clue-1',
          ordinal: 1,
          instruction: 'Inspect Anubis records indoors.',
          evidence: EvidenceItem(id: 'evidence-1', fact: 'A reed is marked.'),
          xpTier: CaseXpTier.smallClue,
          scarabReward: 10,
          trackedDistanceThresholdMeters: outdoorFirstStep ? 100 : null,
        ),
        DiscoveryStep(
          id: 'clue-2',
          ordinal: 2,
          instruction: 'Inspect the Duat records indoors.',
          evidence: EvidenceItem(id: 'evidence-2', fact: 'Maat is mentioned.'),
          xpTier: CaseXpTier.mediumClue,
          scarabReward: 20,
        ),
      ],
      theoryChoices: [TheoryChoice(id: 'theory-1', label: 'Anubis acted.')],
      correctTheoryChoiceId: 'theory-1',
      finalResolution: FinalResolution('Anubis resolved the case.'),
      rewards: CaseRewardConfiguration(completionScarabReward: 50),
      contentVersion: 'v1',
    );

class _FakeCaseGateway implements CaseGatewayPort {
  _FakeCaseGateway(
    this.response, {
    this.error,
    this.neverCompletes = false,
  });

  final Object? response;
  final Object? error;
  final bool neverCompletes;
  CaseGenerationContext? receivedContext;
  int callCount = 0;

  @override
  Future<Object?> generateMysteryCase(
    CaseGenerationContext context, {
    required Duration timeout,
  }) async {
    callCount++;
    receivedContext = context;
    if (neverCompletes) return Completer<Object?>().future;
    if (error != null) throw error!;
    return response;
  }
}
