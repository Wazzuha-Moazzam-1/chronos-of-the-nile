import '../data/game_store.dart';
import '../domain/game_types.dart';

/// Remote boundary for a player-confirmed sharing or backup operation.
/// Implementations must send only the supplied immutable transmission model.
abstract interface class SensitiveDataTransmissionPort {
  Future<void> transmit(SensitiveDataTransmission transmission);
}

/// Identifies the exact scope the player must review before any sensitive data
/// can leave the device.
class SensitiveDataShareConfirmation {
  SensitiveDataShareConfirmation({
    required Iterable<SensitiveDataCategory> categories,
    required this.recipient,
    required this.purpose,
  }) : categories = Set.unmodifiable(categories) {
    if (this.categories.isEmpty) {
      throw ArgumentError.value(
          categories, 'categories', 'Choose at least one data category.');
    }
    if (recipient.trim().isEmpty) {
      throw ArgumentError.value(
          recipient, 'recipient', 'A recipient is required.');
    }
    if (purpose.trim().isEmpty) {
      throw ArgumentError.value(
          purpose, 'purpose', 'A transmission purpose is required.');
    }
  }

  final Set<SensitiveDataCategory> categories;
  final String recipient;
  final String purpose;
}

/// The exact, immutable data packet permitted to leave the player device.
class SensitiveDataTransmission {
  SensitiveDataTransmission({
    required this.confirmation,
    required Iterable<SensitiveDataRecord> records,
  }) : records = List.unmodifiable(records) {
    if (this.records.any(
          (record) =>
              !confirmation.categories.contains(record.reference.category),
        )) {
      throw ArgumentError.value(
        records,
        'records',
        'A transmission cannot contain a category outside the confirmation.',
      );
    }
  }

  final SensitiveDataShareConfirmation confirmation;
  final List<SensitiveDataRecord> records;

  Set<SensitiveDataCategory> get categories => confirmation.categories;
  String get recipient => confirmation.recipient;
  String get purpose => confirmation.purpose;
}

enum PrivacyShareOutcome { transmitted, declined }

class PrivacyShareResult {
  const PrivacyShareResult._({
    required this.outcome,
    required this.confirmation,
    this.transmission,
  });

  factory PrivacyShareResult.transmitted(
          SensitiveDataTransmission transmission) =>
      PrivacyShareResult._(
        outcome: PrivacyShareOutcome.transmitted,
        confirmation: transmission.confirmation,
        transmission: transmission,
      );

  factory PrivacyShareResult.declined(
          SensitiveDataShareConfirmation confirmation) =>
      PrivacyShareResult._(
        outcome: PrivacyShareOutcome.declined,
        confirmation: confirmation,
      );

  final PrivacyShareOutcome outcome;
  final SensitiveDataShareConfirmation confirmation;
  final SensitiveDataTransmission? transmission;
}

class SensitiveDataDeletionResult {
  SensitiveDataDeletionResult(
      {required Iterable<SensitiveDataRecordReference> deleted})
      : deleted = List.unmodifiable(deleted);

  final List<SensitiveDataRecordReference> deleted;
  bool get completed => true;
}

/// Controls the only flows that share or delete sensitive local records.
/// Data is local-only until [confirmShare] explicitly succeeds.
class PrivacyController {
  PrivacyController({
    required GameStore gameStore,
    required SensitiveDataTransmissionPort transmissionPort,
    DateTime Function()? clock,
    String Function()? idGenerator,
  })  : _gameStore = gameStore,
        _transmissionPort = transmissionPort,
        _clock = clock ?? (() => DateTime.now().toUtc()),
        _idGenerator = idGenerator ?? _defaultId;

  final GameStore _gameStore;
  final SensitiveDataTransmissionPort _transmissionPort;
  final DateTime Function() _clock;
  final String Function() _idGenerator;
  static int _nextId = 0;

  static String _defaultId() =>
      'privacy-${DateTime.now().toUtc().microsecondsSinceEpoch}-${_nextId++}';

  /// Builds confirmation content only. It neither changes a sharing decision
  /// nor sends data, so presentation can require an explicit player action.
  SensitiveDataShareConfirmation prepareShare({
    required Iterable<SensitiveDataCategory> categories,
    required String recipient,
    required String purpose,
  }) =>
      SensitiveDataShareConfirmation(
        categories: categories,
        recipient: recipient,
        purpose: purpose,
      );

  /// Reports the safe default until the player has explicitly allowed sharing.
  Future<bool> isLocalOnly() async =>
      (await _gameStore.readSnapshot()).consentRecord?.sharingDecision !=
      SharingDecision.allowed;

  /// Sends the exact selected category set after confirmation, then records the
  /// successful local decision and a payload-free scope audit entry.
  Future<PrivacyShareResult> confirmShare(
    SensitiveDataShareConfirmation confirmation,
  ) async {
    final records = await _gameStore.readSensitiveData(confirmation.categories);
    final transmission = SensitiveDataTransmission(
      confirmation: confirmation,
      records: records,
    );

    await _transmissionPort.transmit(transmission);
    final completedAt = _clock().toUtc();
    await _gameStore.writeTxn((transaction) async {
      await transaction.saveSharingDecision(
          SharingDecision.allowed, completedAt);
      await transaction.appendPrivacyAuditRecord(
        PrivacyAuditRecord(
          id: _idGenerator(),
          eventType: PrivacyAuditEventType.sharingConfirmed,
          categories: confirmation.categories,
          recipient: confirmation.recipient,
          purpose: confirmation.purpose,
          completedAt: completedAt,
        ),
      );
    });
    return PrivacyShareResult.transmitted(transmission);
  }

  /// Records an explicit decline without reading or transmitting local data.
  Future<PrivacyShareResult> declineShare(
    SensitiveDataShareConfirmation confirmation,
  ) async {
    final completedAt = _clock().toUtc();
    await _gameStore.writeTxn((transaction) async {
      await transaction.saveSharingDecision(
          SharingDecision.declined, completedAt);
      await transaction.appendPrivacyAuditRecord(
        PrivacyAuditRecord(
          id: _idGenerator(),
          eventType: PrivacyAuditEventType.sharingDeclined,
          categories: confirmation.categories,
          recipient: confirmation.recipient,
          purpose: confirmation.purpose,
          completedAt: completedAt,
        ),
      );
    });
    return PrivacyShareResult.declined(confirmation);
  }

  /// Deletes only references the player selected and audits the selected scope.
  Future<SensitiveDataDeletionResult> deleteSelectedData(
    Iterable<SensitiveDataRecordReference> selected,
  ) async {
    final selection = Set<SensitiveDataRecordReference>.of(selected);
    final completedAt = _clock().toUtc();
    final deleted = await _gameStore.writeTxn((transaction) async {
      final deleted = await transaction.deleteSelectedSensitiveData(selection);
      await transaction.appendPrivacyAuditRecord(
        PrivacyAuditRecord(
          id: _idGenerator(),
          eventType: PrivacyAuditEventType.localDeletionCompleted,
          categories: selection.map((reference) => reference.category),
          completedAt: completedAt,
        ),
      );
      return deleted;
    });
    return SensitiveDataDeletionResult(deleted: deleted);
  }
}
