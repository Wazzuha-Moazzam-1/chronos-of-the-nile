import '../data/game_store.dart';
import '../domain/exploration_reducer.dart';
import '../domain/game_types.dart';
import '../platform/health_connect_platform_port.dart';

/// Result exposed to presentation after a player explicitly starts a sync.
enum HealthStepSyncOutcome {
  unavailable,
  permissionNeeded,
  noData,
  synchronized,
  noActiveSession,
}

class HealthStepSyncResult {
  const HealthStepSyncResult(this.outcome, {this.creditedSteps = 0});

  final HealthStepSyncOutcome outcome;
  final int creditedSteps;
}

/// Reads an Android Health Connect aggregate only for an active session and
/// applies the local game mutation atomically. No health value leaves device
/// storage and repeated aggregates only receive their newly observed delta.
class HealthStepSyncController {
  HealthStepSyncController({
    required GameStore store,
    required ExplorationReducer reducer,
    required HealthConnectPlatformPort healthConnect,
    DateTime Function()? clock,
  })  : _store = store,
        _reducer = reducer,
        _healthConnect = healthConnect,
        _clock = clock ?? DateTime.now;

  final GameStore _store;
  final ExplorationReducer _reducer;
  final HealthConnectPlatformPort _healthConnect;
  final DateTime Function() _clock;

  Future<HealthStepSyncResult> syncActiveSession() async {
    if (await _healthConnect.availability() !=
        HealthConnectAvailability.available) {
      return const HealthStepSyncResult(HealthStepSyncOutcome.unavailable);
    }
    var permission = await _healthConnect.permissionStatus();
    if (permission != HealthConnectPermissionStatus.granted) {
      permission = await _healthConnect.requestReadStepsPermission();
      if (permission != HealthConnectPermissionStatus.granted) {
        return const HealthStepSyncResult(
            HealthStepSyncOutcome.permissionNeeded);
      }
    }

    final snapshot = await _store.readSnapshot();
    final session = snapshot.activeSession;
    if (session == null) {
      return const HealthStepSyncResult(HealthStepSyncOutcome.noActiveSession);
    }
    final end = _clock().toUtc();
    if (!end.isAfter(session.startedAt)) {
      return const HealthStepSyncResult(HealthStepSyncOutcome.noData);
    }
    final aggregate = await _healthConnect.readAggregatedSteps(
      start: session.startedAt,
      end: end,
    );
    if (aggregate == null || aggregate <= 0) {
      return const HealthStepSyncResult(HealthStepSyncOutcome.noData);
    }

    return _store.writeTxn((transaction) async {
      final current = await transaction.readTrackingState();
      final currentSnapshot = await transaction.readSnapshot();
      if (currentSnapshot.activeSession?.id != session.id) {
        return const HealthStepSyncResult(
            HealthStepSyncOutcome.noActiveSession);
      }
      final activeSessionState = current?.sessionId == session.id
          ? current!
          : _stateForActiveSession(current, session);
      final priorAggregate = activeSessionState.healthConnectSyncedStepTotal;
      final credit =
          aggregate > priorAggregate ? aggregate - priorAggregate : 0;
      if (credit <= 0) {
        return const HealthStepSyncResult(HealthStepSyncOutcome.synchronized);
      }
      final transition = _reducer.recordSteps(
        state: activeSessionState,
        amount: credit,
        recordedAt: end.toLocal(),
        activityId: 'health-connect:${session.id}:$aggregate',
      );
      final activity = transition.stepActivity!;
      if (!await transaction.appendStepActivityIfNew(activity)) {
        return const HealthStepSyncResult(HealthStepSyncOutcome.synchronized);
      }
      await transaction.saveTrackingState(
        transition.state.copyWith(healthConnectSyncedStepTotal: aggregate),
      );
      return HealthStepSyncResult(
        HealthStepSyncOutcome.synchronized,
        creditedSteps: credit,
      );
    });
  }

  TrackingStateSnapshot _stateForActiveSession(
    TrackingStateSnapshot? previous,
    ExplorationSession session,
  ) {
    if (previous == null) {
      return TrackingStateSnapshot(
        sessionId: session.id,
        territoryProgress: 'unlocated',
        journeyStageId: _reducer.journeyPolicy.stages.first.id,
        journeyProgress: 0,
        dailyStepTotalDate: session.startedAt.toLocal(),
        dailyStepTotal: 0,
      );
    }

    return TrackingStateSnapshot(
      sessionId: session.id,
      territoryProgress: previous.territoryProgress,
      journeyStageId: previous.journeyStageId,
      journeyProgress: previous.journeyProgress,
      discoveredTerritoryCells: previous.discoveredTerritoryCells,
      completedJourneyStageIds: previous.completedJourneyStageIds,
      dailyStepTotals: previous.dailyStepTotals,
      dailyStepTotalDate: previous.dailyStepTotalDate,
      dailyStepTotal: previous.dailyStepTotal,
      recordedExerciseIds: previous.recordedExerciseIds,
    );
  }
}
