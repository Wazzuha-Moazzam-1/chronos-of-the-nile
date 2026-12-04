import 'package:chronos_of_the_nile/application/privacy_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

class _UnusedTransmissionPort implements SensitiveDataTransmissionPort {
  @override
  Future<void> transmit(SensitiveDataTransmission transmission) =>
      throw StateError('Deletion must not transmit data.');
}

void main() {
  // Feature: chronos-of-the-nile, Property 24: Selected sensitive-data deletion
  // is set-exact.
  // Validates: Requirements 8.5
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'deletion removes exactly selected existing records and preserves the rest',
    (seed) async {
      final records = [
        for (final category in SensitiveDataCategory.values)
          SensitiveDataRecord(
            reference: SensitiveDataRecordReference(
              category: category,
              id: '${category.name}-$seed',
            ),
            data: {'seed': seed},
          ),
      ];
      final selected = records
          .where((record) => (seed >> record.reference.category.index & 1) == 1)
          .map((record) => record.reference)
          .toSet();
      final store = FakeGameStore(sensitiveData: records);
      final controller = PrivacyController(
        gameStore: store,
        transmissionPort: _UnusedTransmissionPort(),
      );

      final result = await controller.deleteSelectedData(selected);
      final remaining = await store.readSensitiveData(
        SensitiveDataCategory.values.toSet(),
      );

      expect(result.deleted.toSet(), selected);
      expect(result.completed, isTrue);
      expect(
          remaining.map((record) => record.reference).toSet(),
          records
              .map((record) => record.reference)
              .toSet()
              .difference(selected));
      await store.dispose();
    },
  );
}
