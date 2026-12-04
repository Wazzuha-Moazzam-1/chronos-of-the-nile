import '../data/game_store.dart';
import '../domain/game_types.dart';

/// Player-visible status for a ledger command that did not necessarily commit.
enum ScarabLedgerOperationOutcome {
  completed,
  alreadyApplied,
  invalidRequest,
  insufficientFunds,
  alreadyOwned,
}

/// An immutable, display-ready ledger row.
class ScarabTransactionView {
  const ScarabTransactionView({
    required this.id,
    required this.amount,
    required this.reason,
    required this.completedAt,
  });

  factory ScarabTransactionView.fromTransaction(
          ScarabTransaction transaction) =>
      ScarabTransactionView(
        id: transaction.id,
        amount: transaction.amount,
        reason: transaction.reason,
        completedAt: transaction.completedAt,
      );

  final String id;
  final int amount;
  final String reason;
  final DateTime completedAt;
}

/// An immutable, display-ready owned catalog item.
class RewardCatalogItemOwnershipView {
  const RewardCatalogItemOwnershipView({
    required this.item,
    required this.acquiredAt,
  });

  factory RewardCatalogItemOwnershipView.fromOwnership(
    RewardCatalogItemOwnership ownership,
  ) =>
      RewardCatalogItemOwnershipView(
        item: ownership.item,
        acquiredAt: ownership.acquiredAt,
      );

  final RewardCatalogItem item;
  final DateTime acquiredAt;
}

/// The balance and complete associated transaction history shown to a player.
class ScarabLedgerView {
  ScarabLedgerView({
    required this.balance,
    required Iterable<ScarabTransactionView> transactions,
    required Iterable<RewardCatalogItemOwnershipView> ownedItems,
  })  : transactions = List.unmodifiable(transactions),
        ownedItems = List.unmodifiable(ownedItems);

  factory ScarabLedgerView.fromSnapshot(GameSnapshot snapshot) =>
      ScarabLedgerView(
        balance: snapshot.scarabBalance,
        transactions:
            snapshot.transactions.map(ScarabTransactionView.fromTransaction),
        ownedItems: snapshot.rewardOwnerships.map(
          RewardCatalogItemOwnershipView.fromOwnership,
        ),
      );

  final ScarabBalance balance;
  final List<ScarabTransactionView> transactions;
  final List<RewardCatalogItemOwnershipView> ownedItems;
}

class ScarabRewardReceiptView {
  const ScarabRewardReceiptView({
    required this.outcome,
    required this.ledger,
    this.transaction,
  });

  final ScarabLedgerOperationOutcome outcome;
  final ScarabLedgerView ledger;
  final ScarabTransactionView? transaction;

  bool get wasCompleted => outcome == ScarabLedgerOperationOutcome.completed;
}

class ScarabPurchaseReceiptView {
  const ScarabPurchaseReceiptView({
    required this.outcome,
    required this.ledger,
    this.purchasedItem,
    this.transaction,
  });

  final ScarabLedgerOperationOutcome outcome;
  final ScarabLedgerView ledger;
  final RewardCatalogItem? purchasedItem;
  final ScarabTransactionView? transaction;

  bool get wasCompleted => outcome == ScarabLedgerOperationOutcome.completed;
}

class ScarabTitheReceiptView {
  const ScarabTitheReceiptView({
    required this.outcome,
    required this.ledger,
    this.transaction,
  });

  final ScarabLedgerOperationOutcome outcome;
  final ScarabLedgerView ledger;
  final ScarabTransactionView? transaction;

  bool get wasCompleted => outcome == ScarabLedgerOperationOutcome.completed;
}

/// Result of applying a valid reward through an existing store transaction.
class ScarabTransactionGrant {
  const ScarabTransactionGrant({
    required this.outcome,
    required this.transaction,
  });

  final ScarabLedgerOperationOutcome outcome;
  final ScarabTransaction transaction;
}

/// Applies a positive Scarab reward without opening a nested transaction.
///
/// Callers that already own a [GameStore.writeTxn] use this helper so reward
/// identity checks and append behavior remain the same as [ScarabLedger.grant].
Future<ScarabTransactionGrant> appendScarabRewardWithinTransaction({
  required GameStoreTransaction transaction,
  required num amount,
  required String reason,
  required String idempotencyKey,
  required DateTime completedAt,
  required String Function() transactionIdFactory,
}) async {
  final wholeAmount = _positiveWholeAmount(amount);
  final normalizedReason = reason.trim();
  final normalizedKey = idempotencyKey.trim();
  if (wholeAmount == null ||
      normalizedReason.isEmpty ||
      normalizedKey.isEmpty) {
    throw ArgumentError('A valid Scarab reward is required.');
  }

  final existing =
      await transaction.findScarabTransactionByIdempotencyKey(normalizedKey);
  if (existing != null) {
    return ScarabTransactionGrant(
      outcome: ScarabLedgerOperationOutcome.alreadyApplied,
      transaction: existing,
    );
  }

  final entry = ScarabTransaction(
    id: transactionIdFactory(),
    amount: wholeAmount,
    reason: normalizedReason,
    completedAt: completedAt.toUtc(),
    idempotencyKey: normalizedKey,
  );
  if (!await transaction.appendScarabTransactionIfNew(entry)) {
    throw StateError(
        'A reward idempotency key changed during its transaction.');
  }
  return ScarabTransactionGrant(
    outcome: ScarabLedgerOperationOutcome.completed,
    transaction: entry,
  );
}

/// Appends immutable Scarab credits and debits through one transactional store.
/// Balance is always derived from the append-only transaction history.
class ScarabLedger {
  ScarabLedger({
    required GameStore store,
    DateTime Function()? clock,
    String Function()? transactionIdFactory,
  })  : _store = store,
        _clock = clock ?? DateTime.now,
        _transactionIdFactory = transactionIdFactory ?? _defaultTransactionId;

  final GameStore _store;
  final DateTime Function() _clock;
  final String Function() _transactionIdFactory;

  Future<ScarabLedgerView> balance() async =>
      ScarabLedgerView.fromSnapshot(await _store.readSnapshot());

  /// Adds a reward exactly once for [idempotencyKey].
  Future<ScarabRewardReceiptView> grant({
    required num amount,
    required String reason,
    required String idempotencyKey,
    DateTime? completedAt,
  }) async {
    final wholeAmount = _positiveWholeAmount(amount);
    if (wholeAmount == null ||
        reason.trim().isEmpty ||
        idempotencyKey.trim().isEmpty) {
      return ScarabRewardReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: await balance(),
      );
    }

    final timestamp = (completedAt ?? _clock()).toUtc();
    final result = await _store.writeTxn((transaction) async {
      final grant = await appendScarabRewardWithinTransaction(
        transaction: transaction,
        amount: wholeAmount,
        reason: reason,
        idempotencyKey: idempotencyKey,
        completedAt: timestamp,
        transactionIdFactory: _transactionIdFactory,
      );
      return _LedgerWriteResult(
        outcome: grant.outcome,
        ledger: await _viewWithinTransaction(transaction),
        transaction: grant.transaction,
      );
    });

    return ScarabRewardReceiptView(
      outcome: result.outcome,
      ledger: result.ledger,
      transaction: ScarabTransactionView.fromTransaction(result.transaction!),
    );
  }

  /// Debits a valid catalog price and records ownership in the same transaction.
  Future<ScarabPurchaseReceiptView> purchase({
    required RewardCatalogItem item,
    required String purchaseId,
    DateTime? completedAt,
  }) async {
    if (!item.hasValidIdentity ||
        !item.hasValidPrice ||
        purchaseId.trim().isEmpty) {
      return ScarabPurchaseReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: await balance(),
      );
    }

    final timestamp = (completedAt ?? _clock()).toUtc();
    final idempotencyKey = 'purchase:${purchaseId.trim()}';
    final result = await _store.writeTxn((transaction) async {
      final existing = await transaction
          .findScarabTransactionByIdempotencyKey(idempotencyKey);
      if (existing != null) {
        return _LedgerWriteResult(
          outcome: ScarabLedgerOperationOutcome.alreadyApplied,
          ledger: await _viewWithinTransaction(transaction),
          transaction: existing,
        );
      }
      if (await transaction.isRewardCatalogItemOwned(item.id)) {
        return _LedgerWriteResult(
          outcome: ScarabLedgerOperationOutcome.alreadyOwned,
          ledger: await _viewWithinTransaction(transaction),
        );
      }

      final currentBalance = await transaction.readScarabBalance();
      if (currentBalance.value < item.price) {
        return _LedgerWriteResult(
          outcome: ScarabLedgerOperationOutcome.insufficientFunds,
          ledger: await _viewWithinTransaction(transaction),
        );
      }

      final entry = ScarabTransaction(
        id: _transactionIdFactory(),
        amount: -item.price,
        reason: 'Purchase: ${item.name.trim()}',
        completedAt: timestamp,
        idempotencyKey: idempotencyKey,
      );
      if (!await transaction.appendScarabTransactionIfNew(entry)) {
        throw StateError(
            'A purchase idempotency key changed during its transaction.');
      }
      if (!await transaction.saveRewardCatalogItemOwnershipIfNew(
        RewardCatalogItemOwnership(
          item: item,
          acquiredAt: timestamp,
          purchaseTransactionId: entry.id,
        ),
      )) {
        throw StateError('Catalog ownership changed during its transaction.');
      }
      return _LedgerWriteResult(
        outcome: ScarabLedgerOperationOutcome.completed,
        ledger: await _viewWithinTransaction(transaction),
        transaction: entry,
      );
    });

    return ScarabPurchaseReceiptView(
      outcome: result.outcome,
      ledger: result.ledger,
      purchasedItem: result.outcome == ScarabLedgerOperationOutcome.completed
          ? item
          : null,
      transaction: result.transaction == null
          ? null
          : ScarabTransactionView.fromTransaction(result.transaction!),
    );
  }

  /// Records a player-confirmed offering as one negative ledger entry.
  Future<ScarabTitheReceiptView> tithe({
    required num amount,
    required String titheId,
    DateTime? completedAt,
  }) async {
    final wholeAmount = _positiveWholeAmount(amount);
    if (wholeAmount == null || titheId.trim().isEmpty) {
      return ScarabTitheReceiptView(
        outcome: ScarabLedgerOperationOutcome.invalidRequest,
        ledger: await balance(),
      );
    }

    final timestamp = (completedAt ?? _clock()).toUtc();
    final idempotencyKey = 'tithe:${titheId.trim()}';
    final result = await _store.writeTxn((transaction) async {
      final existing = await transaction
          .findScarabTransactionByIdempotencyKey(idempotencyKey);
      if (existing != null) {
        return _LedgerWriteResult(
          outcome: ScarabLedgerOperationOutcome.alreadyApplied,
          ledger: await _viewWithinTransaction(transaction),
          transaction: existing,
        );
      }

      final currentBalance = await transaction.readScarabBalance();
      if (currentBalance.value < wholeAmount) {
        return _LedgerWriteResult(
          outcome: ScarabLedgerOperationOutcome.insufficientFunds,
          ledger: await _viewWithinTransaction(transaction),
        );
      }

      final entry = ScarabTransaction(
        id: _transactionIdFactory(),
        amount: -wholeAmount,
        reason: 'Scarab tithe',
        completedAt: timestamp,
        idempotencyKey: idempotencyKey,
      );
      if (!await transaction.appendScarabTransactionIfNew(entry)) {
        throw StateError(
            'A tithe idempotency key changed during its transaction.');
      }
      return _LedgerWriteResult(
        outcome: ScarabLedgerOperationOutcome.completed,
        ledger: await _viewWithinTransaction(transaction),
        transaction: entry,
      );
    });

    return ScarabTitheReceiptView(
      outcome: result.outcome,
      ledger: result.ledger,
      transaction: result.transaction == null
          ? null
          : ScarabTransactionView.fromTransaction(result.transaction!),
    );
  }

  Future<ScarabLedgerView> _viewWithinTransaction(
    GameStoreTransaction transaction,
  ) async =>
      ScarabLedgerView(
        balance: await transaction.readScarabBalance(),
        transactions: (await transaction.readScarabTransactions())
            .map(ScarabTransactionView.fromTransaction),
        ownedItems: (await transaction.readRewardCatalogItemOwnerships())
            .map(RewardCatalogItemOwnershipView.fromOwnership),
      );

  static String _defaultTransactionId() =>
      'scarab-${DateTime.now().microsecondsSinceEpoch}-${DateTime.now().hashCode}';
}

int? _positiveWholeAmount(num value) {
  if (!value.isFinite || value <= 0 || value != value.truncateToDouble()) {
    return null;
  }
  return value.toInt();
}

class _LedgerWriteResult {
  const _LedgerWriteResult({
    required this.outcome,
    required this.ledger,
    this.transaction,
  });

  final ScarabLedgerOperationOutcome outcome;
  final ScarabLedgerView ledger;
  final ScarabTransaction? transaction;
}
