import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';

ScarabTransaction transaction(int amount, String id) => ScarabTransaction(
      id: id,
      amount: amount,
      reason: 'test',
      completedAt: DateTime.utc(2025),
      idempotencyKey: id,
    );

void main() {
  test('a balance equals the signed total of its transactions', () {
    final balance = ScarabBalance.fromTransactions([
      transaction(100, 'reward'),
      transaction(-30, 'purchase'),
      transaction(-15, 'tithe'),
    ]);

    expect(balance.value, 55);
  });
}
