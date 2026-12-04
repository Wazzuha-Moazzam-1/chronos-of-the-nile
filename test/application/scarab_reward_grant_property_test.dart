import 'package:chronos_of_the_nile/application/scarab_ledger.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

int _positive(int seed) => (seed % 1000000).abs() + 1;

void main() {
  // Feature: chronos-of-the-nile, Property 17: Reward grants produce a complete
  // positive ledger entry.
  // Validates: Requirements 6.2
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test('each valid reward creates one complete positive ledger entry',
      (amountSeed, textSeed) async {
    final amount = _positive(amountSeed);
    final store = FakeGameStore();
    final ledger = ScarabLedger(
      store: store,
      clock: () => DateTime.utc(2026, 1, 2, 3, 4, 5),
      transactionIdFactory: () => 'transaction-$textSeed',
    );

    final receipt = await ledger.grant(
      amount: amount,
      reason: 'Reward $textSeed',
      idempotencyKey: 'reward-$textSeed',
    );
    final transactions = (await store.readSnapshot()).transactions;

    expect(receipt.outcome, ScarabLedgerOperationOutcome.completed);
    expect(transactions, hasLength(1));
    expect(transactions.single.amount, amount);
    expect(transactions.single.amount, greaterThan(0));
    expect(transactions.single.reason, 'Reward $textSeed');
    expect(transactions.single.completedAt, DateTime.utc(2026, 1, 2, 3, 4, 5));
    expect(receipt.ledger.balance.value, amount);
    await store.dispose();
  });
}
