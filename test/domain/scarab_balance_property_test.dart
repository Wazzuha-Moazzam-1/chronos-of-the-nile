import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

final _completedAt = DateTime.utc(2026, 1, 1);

ScarabTransaction _transaction(int amount, int index) => ScarabTransaction(
      id: 'transaction-$index',
      amount: amount == 0 ? 1 : amount,
      reason: 'generated ledger entry',
      completedAt: _completedAt,
      idempotencyKey: 'generated-$index',
    );

void main() {
  // Feature: chronos-of-the-nile, Property 16: Scarab balance is the signed
  // transaction sum.
  // Validates: Requirements 6.1
  Glados<List<int>>(
    any.list(any.int),
    ExploreConfig(numRuns: 100),
  ).test(
    'Requirements 6.1: every finite valid ledger sequence has its signed sum',
    (amounts) {
      final transactions = <ScarabTransaction>[
        for (var index = 0; index < amounts.length; index++)
          _transaction(amounts[index], index),
      ];
      final expectedBalance = transactions.fold<int>(
        0,
        (sum, transaction) => sum + transaction.amount,
      );

      final balance = ScarabBalance.fromTransactions(transactions);

      expect(balance.value, expectedBalance);
    },
  );
}
