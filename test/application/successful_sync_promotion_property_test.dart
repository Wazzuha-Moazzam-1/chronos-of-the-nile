import 'package:chronos_of_the_nile/application/sync_coordinator.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

class _SuccessfulRemotePort implements PendingSyncRemotePort {
  const _SuccessfulRemotePort(this.result);
  final PendingSyncRemoteResult result;

  @override
  Future<PendingSyncRemoteResult> complete(
    PendingSync pendingSync, {
    required Duration timeout,
  }) async =>
      result;
}

void main() {
  // Feature: chronos-of-the-nile, Property 28: Successful synchronization
  // atomically replaces pending work with cache.
  // Validates: Requirements 9.8
  Glados<int>(
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('successful work leaves its matching cache and no pending request',
      (seed) async {
    const kind = PendingSyncKind.quest;
    final pending = PendingSync(
      id: '${kind.name}-$seed',
      kind: kind,
      deduplicationKey: 'request-$seed',
      requestBody: const {'stored': 'request'},
      createdAt: DateTime.utc(2026),
    );
    final questEntry = QuestCacheEntry.fallback(id: 'quest-$seed');
    final store = FakeGameStore(initial: GameSnapshot(pendingSync: [pending]));
    final coordinator = SyncCoordinator(
      store: store,
      remotePort: _SuccessfulRemotePort(
        PendingQuestSyncSuccess(questEntry),
      ),
    );

    final result = await coordinator.retryOnConnectivityRestored(
      networkAvailable: true,
    );

    expect(result.completedCount, 1);
    expect(result.retainedCount, 0);
    expect((await store.readSnapshot()).pendingSync, isEmpty);
    final storedQuest = await store.readQuestCacheEntry();
    expect(storedQuest, isNotNull);
    expect(storedQuest!.id, questEntry.id);
    expect(storedQuest.payload, isNull);
    expect(storedQuest.syncState, QuestCacheSyncState.synchronized);
    await store.dispose();
  });
}
