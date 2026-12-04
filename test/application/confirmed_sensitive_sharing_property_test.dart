import 'package:chronos_of_the_nile/application/privacy_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

class _TransmissionPort implements SensitiveDataTransmissionPort {
  final List<SensitiveDataTransmission> transmissions = [];

  @override
  Future<void> transmit(SensitiveDataTransmission transmission) async {
    transmissions.add(transmission);
  }
}

void main() {
  // Feature: chronos-of-the-nile, Property 23: Confirmed sensitive sharing is
  // exactly scoped.
  // Validates: Requirements 8.3
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'confirmation sends only its selected data categories and persists consent',
    (seed) async {
      final selected = SensitiveDataCategory.values
          .where((category) => (seed >> category.index & 1) == 1)
          .toSet();
      final categories = selected.isEmpty
          ? {SensitiveDataCategory.preciseLocationSamples}
          : selected;
      final records = [
        for (final category in SensitiveDataCategory.values)
          SensitiveDataRecord(
            reference: SensitiveDataRecordReference(
              category: category,
              id: '${category.name}-$seed',
            ),
            data: {'value': seed},
          ),
      ];
      final port = _TransmissionPort();
      final store = FakeGameStore(sensitiveData: records);
      final controller = PrivacyController(
        gameStore: store,
        transmissionPort: port,
        clock: () => DateTime.utc(2026, 1, 2),
      );
      final confirmation = controller.prepareShare(
        categories: categories,
        recipient: 'backup-$seed',
        purpose: 'Player backup',
      );

      final result = await controller.confirmShare(confirmation);
      final snapshot = await store.readSnapshot();

      expect(result.outcome, PrivacyShareOutcome.transmitted);
      expect(port.transmissions, hasLength(1));
      expect(port.transmissions.single.categories, categories);
      expect(
          port.transmissions.single.records
              .map((record) => record.reference.category)
              .toSet(),
          categories);
      expect(snapshot.consentRecord!.sharingDecision, SharingDecision.allowed);
      expect(snapshot.privacyAuditRecords.single.categories, categories);
      await store.dispose();
    },
  );
}
