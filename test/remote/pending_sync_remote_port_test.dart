import 'package:chronos_of_the_nile/application/case_gateway_port.dart';
import 'package:chronos_of_the_nile/application/quest_gateway_port.dart';
import 'package:chronos_of_the_nile/application/sync_coordinator.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:chronos_of_the_nile/remote/pending_sync_remote_port.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const timeout = Duration(seconds: 9);

  test('completes a valid quest from the exact persisted safe context',
      () async {
    const cell =
        'grid1-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
    final gateway = _QuestGateway(response: _candidate());
    final port = ProductionPendingSyncRemotePort(
      questGateway: gateway,
      caseGateway: _CaseGateway(),
    );

    final result = await port.complete(
      _pending(PendingSyncKind.quest, {
        'generalizedLocationCell': cell,
        'journeyStageId': 'nile-2',
        'journeyProgress': 40,
      }),
      timeout: timeout,
    );

    expect(gateway.contexts, hasLength(1));
    final context = gateway.contexts.single;
    expect(context.generalizedLocation.cellId, cell);
    expect(context.journeyStageId, 'nile-2');
    expect(context.journeyProgress, 40);
    expect(gateway.timeouts, [timeout]);
    final success = result as PendingQuestSyncSuccess;
    expect(success.cacheEntry.id, 'current-quest');
    expect(success.cacheEntry.syncState, QuestCacheSyncState.synchronized);
    expect(success.cacheEntry.payload!.title, 'River blessing');
  });

  test('completes a case from the exact persisted safe context', () async {
    const cell =
        'grid1-cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc';
    final gateway = _CaseGateway(response: _caseCandidate());
    final port = ProductionPendingSyncRemotePort(
      questGateway: _QuestGateway(),
      caseGateway: gateway,
    );

    final result = await port.complete(
      _pending(PendingSyncKind.mysteryCase, _caseRequest(cell)),
      timeout: timeout,
    );

    expect(gateway.contexts, hasLength(1));
    final context = gateway.contexts.single;
    expect(context.questContext.generalizedLocation.cellId, cell);
    expect(context.questContext.journeyStageId, 'nile-case-stage');
    expect(context.questContext.journeyProgress, 42);
    expect(
      context.personalization.sourceCounts[CaseSource.thothKnowledgeMystery],
      2,
    );
    expect(context.personalization.categoryCounts, {'lost-soul': 1});
    expect(context.personalization.difficulty.value, 2);
    expect(context.personalization.resolvedCount, 3);
    expect(context.personalization.abandonedCount, 1);
    expect(gateway.timeouts, [timeout]);
    final success = result as PendingCaseSyncSuccess;
    expect(success.offeredCaseEntry.id, 'current-mystery-case-offer');
    expect(success.offeredCaseEntry.syncState, CaseCacheSyncState.synchronized);
    expect(success.offeredCaseEntry.offeredCase!.id, 'mysteryCase-pending');
  });

  test('rejects malformed case work without calling the case gateway',
      () async {
    final gateway = _CaseGateway(response: _caseCandidate());
    final port = ProductionPendingSyncRemotePort(
      questGateway: _QuestGateway(),
      caseGateway: gateway,
    );
    final malformed = _caseRequest(
      'grid1-dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd',
    )..['personalization'] = {
        ...(_caseRequest(
          'grid1-dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd',
        )['personalization'] as Map<String, Object?>),
        'unexpected': 'data',
      };

    final result = await port.complete(
      _pending(PendingSyncKind.mysteryCase, malformed),
      timeout: timeout,
    );

    expect(result, isA<PendingSyncRemoteFailure>());
    expect(gateway.contexts, isEmpty);
  });
}

class _QuestGateway implements QuestGatewayPort {
  _QuestGateway({this.response});

  final Object? response;
  final List<QuestContext> contexts = [];
  final List<Duration> timeouts = [];

  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) async {
    contexts.add(context);
    timeouts.add(timeout);
    return response;
  }
}

class _CaseGateway implements CaseGatewayPort {
  _CaseGateway({this.response});

  final Object? response;
  final List<CaseGenerationContext> contexts = [];
  final List<Duration> timeouts = [];

  @override
  Future<Object?> generateMysteryCase(
    CaseGenerationContext context, {
    required Duration timeout,
  }) async {
    contexts.add(context);
    timeouts.add(timeout);
    return response;
  }
}

PendingSync _pending(PendingSyncKind kind, Map<String, Object?> body) =>
    PendingSync(
      id: '${kind.name}-pending',
      kind: kind,
      deduplicationKey: 'stable-request',
      requestBody: body,
      createdAt: DateTime.utc(2025, 1, 2),
    );

Map<String, Object?> _candidate() => {
      'title': 'River blessing',
      'narrative': 'Follow the temple path safely.',
      'choices': [
        {
          'id': 'first',
          'label': 'First path',
          'objective': 'Observe the river.',
          'requiresOutdoorPhysicalActivity': false,
        },
        {
          'id': 'second',
          'label': 'Second path',
          'objective': 'Read the temple map.',
          'requiresOutdoorPhysicalActivity': false,
        },
      ],
      'rewards': {'first': 10, 'second': 15},
      'rewardMultiplier': 1.0,
      'contentVersion': 'v1',
    };

Map<String, Object?> _caseRequest(String cell) => {
      'generalizedLocationCell': cell,
      'journeyStageId': 'nile-case-stage',
      'journeyProgress': 42,
      'personalization': {
        'sourceCounts': {
          for (final source in CaseSource.values)
            source.name: source == CaseSource.thothKnowledgeMystery ? 2 : 0,
        },
        'categoryCounts': {'lost-soul': 1},
        'difficulty': 2,
        'resolvedCount': 3,
        'abandonedCount': 1,
      },
    };

Map<String, Object?> _caseCandidate() => {
      'caseSource': CaseSource.anubisLostSoulInvestigation.name,
      'caseCategory': 'lost-soul',
      'caseDifficulty': 2,
      'durationMinutes': 15,
      'contentVersion': 'v1',
      'discoverySteps': [
        {
          'id': 'seal',
          'ordinal': 1,
          'instruction':
              'Inspect the nearby public walkway for an Anubis seal.',
          'evidence': {
            'id': 'seal-evidence',
            'fact': 'The Anubis seal was placed by a lost soul.',
          },
          'xpTier': CaseXpTier.smallClue.name,
          'scarabReward': 10,
        },
        {
          'id': 'papyrus',
          'ordinal': 2,
          'instruction':
              'Study the nearby public square for a jackal papyrus mark.',
          'evidence': {
            'id': 'papyrus-evidence',
            'fact': 'The jackal record names the missing soul.',
          },
          'xpTier': CaseXpTier.mediumClue.name,
          'scarabReward': 20,
        },
      ],
      'theoryChoices': [
        {'id': 'lost-soul', 'label': 'Anubis seeks the lost soul.'},
        {'id': 'false-trail', 'label': 'A jackal left a false trail.'},
      ],
      'correctTheoryChoiceId': 'lost-soul',
      'finalResolution': 'Anubis records the lost soul with justice.',
      'completionScarabReward': 30,
    };
