import '../data/game_store.dart';
import '../domain/exploration_reducer.dart';
import '../domain/game_types.dart';

/// Applies GPS and player-recorded activity in a single local transaction. No
/// network state is consulted, so permitted exploration works without
/// connectivity.
class ExplorationController {
  ExplorationController({
    required GameStore store,
    required ExplorationReducer reducer,
    String Function()? activityIdFactory,
  })  : _store = store,
        _reducer = reducer,
        _activityIdFactory = activityIdFactory ?? _defaultActivityId;

  final GameStore _store;
  final ExplorationReducer _reducer;
  final String Function() _activityIdFactory;

  Future<TrackingStateSnapshot?> onLocation(
    String sessionId,
    ValidLocationSample sample,
  ) async {
    if (!sample.isValid) {
      return (await _store.readSnapshot()).trackingState;
    }
    final duplicateKey = await sample.duplicateKeyFor(sessionId);
    return _store.writeTxn((transaction) async {
      final current = await transaction.readTrackingState();
      if (current == null || current.sessionId != sessionId) {
        return current;
      }
      if (!await transaction.saveProcessedLocationIfNew(
        duplicateKey: duplicateKey,
        sessionId: sessionId,
        sample: sample,
      )) {
        return current;
      }
      final transition = _reducer.applyLocation(
        state: current,
        sample: sample,
        duplicateKey: duplicateKey,
      );
      if (!transition.locationAccepted) {
        return current;
      }
      if (transition.discoveredCell case final cell?) {
        await transaction.saveTerritoryDiscoveryIfNew(
          cellId: cell,
          discoveredAt: sample.timestamp,
        );
      }
      await transaction.saveTrackingState(transition.state);
      return transition.state;
    });
  }

  Future<TrackingStateSnapshot?> recordSteps(
    String sessionId,
    int amount, {
    required DateTime recordedAt,
  }) {
    return _store.writeTxn((transaction) async {
      final current = await transaction.readTrackingState();
      if (current == null || current.sessionId != sessionId) {
        return current;
      }
      final transition = _reducer.recordSteps(
        state: current,
        amount: amount,
        recordedAt: recordedAt,
        activityId: _activityIdFactory(),
      );
      final activity = transition.stepActivity;
      if (activity != null &&
          !await transaction.appendStepActivityIfNew(activity)) {
        return current;
      }
      if (!identical(transition.state, current)) {
        await transaction.saveTrackingState(transition.state);
      }
      return transition.state;
    });
  }

  Future<TrackingStateSnapshot?> recordExercise(
    String sessionId, {
    required String exerciseId,
    required Duration duration,
    required DateTime completedAt,
  }) {
    return _store.writeTxn((transaction) async {
      final current = await transaction.readTrackingState();
      if (current == null || current.sessionId != sessionId) {
        return current;
      }
      final transition = _reducer.recordExercise(
        state: current,
        activityId: exerciseId,
        duration: duration,
        completedAt: completedAt,
      );
      final activity = transition.exerciseActivity;
      if (activity == null ||
          !await transaction.appendExerciseActivityIfNew(activity)) {
        return current;
      }
      await transaction.saveTrackingState(transition.state);
      return transition.state;
    });
  }

  static String _defaultActivityId() =>
      'activity-${DateTime.now().microsecondsSinceEpoch}-${DateTime.now().hashCode}';
}
