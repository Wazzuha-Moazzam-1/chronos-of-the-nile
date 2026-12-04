import '../data/game_store.dart';
import '../domain/game_types.dart';
import '../domain/quest_generation.dart';

enum OfflineReadAvailability { available, unavailable }

/// An offline read is available only when the corresponding local record is
/// present. No caller receives substituted or remotely fetched data.
class OfflineReadResult<T> {
  const OfflineReadResult.available(T this.value)
      : availability = OfflineReadAvailability.available;

  const OfflineReadResult.unavailable()
      : availability = OfflineReadAvailability.unavailable,
        value = null;

  final OfflineReadAvailability availability;
  final T? value;

  bool get isAvailable => availability == OfflineReadAvailability.available;
}

/// Allows offline presentation code to read only committed local game records.
/// This policy deliberately owns no remote port, so an absent local record is
/// always explicit rather than triggering retrieval or fabricated state.
class OfflineReadPolicy {
  const OfflineReadPolicy(this._store);

  final GameStore _store;

  Future<OfflineReadResult<TrackingStateSnapshot>> readJourney() async {
    final tracking = (await _store.readSnapshot()).trackingState;
    return tracking == null
        ? const OfflineReadResult.unavailable()
        : OfflineReadResult.available(tracking);
  }

  Future<OfflineReadResult<Set<String>>> readTerritories() async {
    final tracking = (await _store.readSnapshot()).trackingState;
    return tracking == null
        ? const OfflineReadResult.unavailable()
        : OfflineReadResult.available(tracking.discoveredTerritoryCells);
  }

  Future<OfflineReadResult<QuestCacheEntry>> readQuest() async {
    final quest = await _store.readQuestCacheEntry();
    return quest == null
        ? const OfflineReadResult.unavailable()
        : OfflineReadResult.available(quest);
  }

  Future<OfflineReadResult<List<ScarabTransaction>>> readLedger() async {
    final transactions = (await _store.readSnapshot()).transactions;
    return transactions.isEmpty
        ? const OfflineReadResult.unavailable()
        : OfflineReadResult.available(transactions);
  }

  Future<OfflineReadResult<List<HeartWeight>>> readHeartWeights() async {
    final heartWeights = (await _store.readSnapshot()).heartWeights;
    return heartWeights.isEmpty
        ? const OfflineReadResult.unavailable()
        : OfflineReadResult.available(heartWeights);
  }

  Future<OfflineReadResult<List<AnubisJudgment>>> readJudgments() async {
    final judgments = (await _store.readSnapshot()).judgments;
    return judgments.isEmpty
        ? const OfflineReadResult.unavailable()
        : OfflineReadResult.available(judgments);
  }
}
