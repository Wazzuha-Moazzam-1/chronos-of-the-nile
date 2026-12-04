import 'package:chronos_of_the_nile/application/scarab_ledger.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

int _positive(int seed) => (seed % 1000000).abs() + 1;

void main() {
  // Feature: chronos-of-the-nile, Property 18: Sufficient purchases and tithes
  // commit atomically.
  // Validates: Requirements 6.3, 6.5
  Glados3<int, int, bool>(
    any.int,
    any.int,
    any.bool,
    ExploreConfig(numRuns: 100),
  ).test('a sufficiently funded purchase or tithe records its exact debit',
      (balanceSeed, amountSeed, isPurchase) async {
    final balance = _positive(balanceSeed);
    final amount = (amountSeed % balance).abs() + 1;
    final store = FakeGameStore(
      initial: GameSnapshot(
        transactions: [
          ScarabTransaction(
            id: 'initial',
            amount: balance,
            reason: 'Initial reward',
            completedAt: DateTime.utc(2026),
            idempotencyKey: 'initial',
          ),
        ],
      ),
    );
    final ledger = ScarabLedger(
      store: store,
      transactionIdFactory: () => 'debit-$balanceSeed-$amountSeed',
    );

    final ScarabLedgerOperationOutcome outcome;
    if (isPurchase) {
      outcome = (await ledger.purchase(
        item: RewardCatalogItem(
          id: 'item-$amountSeed',
          name: 'Item $amountSeed',
          price: amount,
        ),
        purchaseId: 'purchase-$balanceSeed-$amountSeed',
      ))
          .outcome;
    } else {
      outcome = (await ledger.tithe(
        amount: amount,
        titheId: 'tithe-$balanceSeed-$amountSeed',
      ))
          .outcome;
    }
    final snapshot = await store.readSnapshot();

    expect(outcome, ScarabLedgerOperationOutcome.completed);
    expect(snapshot.scarabBalance.value, balance - amount);
    expect(snapshot.transactions.last.amount, -amount);
    expect(snapshot.transactions, hasLength(2));
    expect(snapshot.rewardOwnerships, hasLength(isPurchase ? 1 : 0));
    if (isPurchase) {
      expect(snapshot.rewardOwnerships.single.purchaseTransactionId,
          snapshot.transactions.last.id);
    }
    await store.dispose();
  });
}
