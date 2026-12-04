import 'package:chronos_of_the_nile/application/sync_coordinator.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

class _FailingRemotePort implements PendingSyncRemotePort {
  final List<PendingSync> attempts = [];

  @override
  Future<PendingSyncRemoteResult> complete(
    PendingSync pendingSync, {
    required Duration timeout,
  }) async {
    attempts.add(pendingSync);
    return const PendingSyncRemoteFailure();
  }
}

void main() {
  // Feature: chronos-of-the-nile, Property 29: Failed retries retain one same
  // pending request.
  // Validates: Requirements 9.9
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'a failed retry preserves the exact single stable pending request',
    (seed) async {
      final pending = PendingSync(
        id: 'quest-$seed',
        kind: PendingSyncKind.quest,
        deduplicationKey: 'request-$seed',
        requestBody: {'seed': seed},
        createdAt: DateTime.utc(2026),
      );
      final store =
          FakeGameStore(initial: GameSnapshot(pendingSync: [pending]));
      final remote = _FailingRemotePort();
      final coordinator = SyncCoordinator(store: store, remotePort: remote);

      final result = await coordinator.retryOnConnectivityRestored(
        networkAvailable: true,
      );
      final retained = (await store.readSnapshot()).pendingSync.values.toList();

      expect(result.completedCount, 0);
      expect(result.retainedCount, 1);
      expect(remote.attempts, [pending]);
      expect(retained, hasLength(1));
      expect(retained.single.id, pending.id);
      expect(retained.single.kind, pending.kind);
      expect(retained.single.deduplicationKey, pending.deduplicationKey);
      expect(retained.single.requestBody, pending.requestBody);
      await store.dispose();
    },
  );
}
