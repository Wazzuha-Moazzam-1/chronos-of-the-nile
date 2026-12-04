import 'package:chronos_of_the_nile/application/scarab_ledger.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

int _nonNegative(int seed) => (seed % 1000000).abs();

void main() {
  // Feature: chronos-of-the-nile, Property 19: Insufficient funds never mutate
  // the Scarab ledger.
  // Validates: Requirements 6.6, 6.7
  Glados3<int, int, bool>(
    any.int,
    any.int,
    any.bool,
    ExploreConfig(numRuns: 100),
  ).test('an underfunded purchase or tithe leaves all ledger state unchanged',
      (balanceSeed, excessSeed, isPurchase) async {
    final balance = _nonNegative(balanceSeed);
    final amount = balance + _nonNegative(excessSeed) + 1;
    final initialTransactions = balance == 0
        ? const <ScarabTransaction>[]
        : [
            ScarabTransaction(
              id: 'initial',
              amount: balance,
              reason: 'Initial reward',
              completedAt: DateTime.utc(2026),
              idempotencyKey: 'initial',
            ),
          ];
    final store = FakeGameStore(
      initial: GameSnapshot(transactions: initialTransactions),
    );
    final ledger = ScarabLedger(store: store);

    final ScarabLedgerOperationOutcome outcome;
    if (isPurchase) {
      outcome = (await ledger.purchase(
        item: RewardCatalogItem(
          id: 'item-$amount',
          name: 'Item $amount',
          price: amount,
        ),
        purchaseId: 'purchase-$balanceSeed-$excessSeed',
      ))
          .outcome;
    } else {
      outcome = (await ledger.tithe(
        amount: amount,
        titheId: 'tithe-$balanceSeed-$excessSeed',
      ))
          .outcome;
    }
    final snapshot = await store.readSnapshot();

    expect(outcome, ScarabLedgerOperationOutcome.insufficientFunds);
    expect(snapshot.scarabBalance.value, balance);
    expect(snapshot.transactions, initialTransactions);
    expect(snapshot.rewardOwnerships, isEmpty);
    await store.dispose();
  });
}
