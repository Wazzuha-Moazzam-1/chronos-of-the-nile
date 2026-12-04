import '../data/game_store.dart';
import '../domain/exploration_reducer.dart';
import '../domain/game_types.dart';

/// The player-facing result of evaluating one completed local calendar day.
class DailyEvaluationResult {
  const DailyEvaluationResult({
    required this.completedLocalDate,
    required this.dailyStepTotal,
    required this.heartWeightCreated,
    required this.heartWeightCount,
    this.judgment,
  });

  final DateTime completedLocalDate;
  final int dailyStepTotal;
  final bool heartWeightCreated;
  final int heartWeightCount;
  final AnubisJudgment? judgment;

  bool get judgmentIssued => judgment != null;
}

/// Restored state for the judgment presentation. The presentation layer can
/// render the stored dates without repeating the cinematic or reset.
class JudgmentRestorationState {
  const JudgmentRestorationState({
    required this.latestJudgment,
    required this.heartWeightCount,
  });

  final AnubisJudgment? latestJudgment;
  final int heartWeightCount;

  bool get hasJudgmentToDisplay => latestJudgment != null;
}

/// Selects recovery locations using geographic distance, then a stable ID.
class NearestNileOutpostSelector {
  const NearestNileOutpostSelector();

  NileOutpost select({
    required ValidLocationSample origin,
    required Iterable<NileOutpost> outposts,
  }) {
    final candidates = outposts.toList(growable: false);
    if (candidates.isEmpty) {
      throw ArgumentError.value(
          outposts, 'outposts', 'At least one Nile outpost is required.');
    }

    NileOutpost? selected;
    var selectedDistance = double.infinity;
    for (final outpost in candidates) {
      final distance = geographicDistanceMeters(
        origin,
        ValidLocationSample(
          timestamp: origin.timestamp,
          latitude: outpost.latitude,
          longitude: outpost.longitude,
          accuracyMeters: 0,
          speedKph: 0,
        ),
      );
      if (selected == null ||
          distance < selectedDistance ||
          (distance == selectedDistance &&
              outpost.id.compareTo(selected.id) < 0)) {
        selected = outpost;
        selectedDistance = distance;
      }
    }
    return selected!;
  }
}

/// Evaluates completed device-local dates and commits an Anubis outcome in one
/// local transaction. It has no network dependency.
class JudgmentController {
  JudgmentController({
    required GameStore gameStore,
    required Iterable<NileOutpost> outposts,
    DateTime Function()? clock,
    String Function()? judgmentIdFactory,
    NearestNileOutpostSelector outpostSelector =
        const NearestNileOutpostSelector(),
  })  : _gameStore = gameStore,
        _outposts = List.unmodifiable(outposts),
        _clock = clock ?? DateTime.now,
        _judgmentIdFactory = judgmentIdFactory ?? _defaultJudgmentId,
        _outpostSelector = outpostSelector {
    if (_outposts.isEmpty) {
      throw ArgumentError.value(
          outposts, 'outposts', 'At least one Nile outpost is required.');
    }
    if (_outposts.map((outpost) => outpost.id).toSet().length !=
        _outposts.length) {
      throw ArgumentError.value(
          outposts, 'outposts', 'Nile outpost identifiers must be unique.');
    }
  }

  final GameStore _gameStore;
  final List<NileOutpost> _outposts;
  final DateTime Function() _clock;
  final String Function() _judgmentIdFactory;
  final NearestNileOutpostSelector _outpostSelector;

  /// Evaluates exactly the supplied completed local date. The persisted unique
  /// heart-weight date makes delayed or repeated worker delivery safe.
  Future<DailyEvaluationResult> evaluateLocalDate(DateTime completedLocalDate) {
    final localDate = localCalendarDate(completedLocalDate);
    return _gameStore.writeTxn((transaction) async {
      final snapshot = await transaction.readSnapshot();
      final steps = _dailyStepsFor(snapshot, localDate);
      if (snapshot.heartWeights
          .any((weight) => weight.localDateKey == localDateKeyFor(localDate))) {
        return DailyEvaluationResult(
          completedLocalDate: localDate,
          dailyStepTotal: steps,
          heartWeightCreated: false,
          heartWeightCount: snapshot.heartWeightCount,
        );
      }
      if (steps >= 500) {
        return DailyEvaluationResult(
          completedLocalDate: localDate,
          dailyStepTotal: steps,
          heartWeightCreated: false,
          heartWeightCount: snapshot.heartWeightCount,
        );
      }

      final heartWeight =
          HeartWeight(localDate: localDate, createdAt: _clock().toUtc());
      if (!await transaction.appendHeartWeightIfNew(heartWeight)) {
        return DailyEvaluationResult(
          completedLocalDate: localDate,
          dailyStepTotal: steps,
          heartWeightCreated: false,
          heartWeightCount: snapshot.heartWeightCount,
        );
      }

      final unjudgedWeights = [...snapshot.unjudgedHeartWeights, heartWeight]
        ..sort((first, second) => first.localDate.compareTo(second.localDate));
      final judgment = await _issueJudgmentWhenReady(
        transaction: transaction,
        snapshot: snapshot,
        unjudgedWeights: unjudgedWeights,
      );
      return DailyEvaluationResult(
        completedLocalDate: localDate,
        dailyStepTotal: steps,
        heartWeightCreated: true,
        heartWeightCount: judgment == null ? unjudgedWeights.length : 0,
        judgment: judgment,
      );
    });
  }

  /// Completes a recovered threshold state when exactly three unjudged dates
  /// exist. Normal execution reaches this from [evaluateLocalDate].
  Future<AnubisJudgment?> issueJudgment() {
    return _gameStore.writeTxn((transaction) async {
      final snapshot = await transaction.readSnapshot();
      return _issueJudgmentWhenReady(
        transaction: transaction,
        snapshot: snapshot,
        unjudgedWeights: snapshot.unjudgedHeartWeights,
      );
    });
  }

  Future<JudgmentRestorationState> restoreState() async {
    final snapshot = await _gameStore.readSnapshot();
    return JudgmentRestorationState(
      latestJudgment: snapshot.latestJudgment,
      heartWeightCount: snapshot.heartWeightCount,
    );
  }

  Future<AnubisJudgment?> _issueJudgmentWhenReady({
    required GameStoreTransaction transaction,
    required GameSnapshot snapshot,
    required List<HeartWeight> unjudgedWeights,
  }) async {
    if (unjudgedWeights.length != 3) return null;

    final trackingState = snapshot.trackingState;
    final latestLocation =
        trackingState?.latestValidLocation ?? trackingState?.distanceAnchor;
    if (trackingState == null || latestLocation == null) {
      throw StateError('Anubis judgment requires a stored valid location.');
    }

    final judgment = AnubisJudgment(
      id: _judgmentIdFactory(),
      triggerDates: unjudgedWeights.map((weight) => weight.localDate),
      issuedAt: _clock().toUtc(),
    );
    if (!await transaction.appendAnubisJudgmentIfNew(judgment)) return null;

    final nearestOutpost = _outpostSelector.select(
      origin: latestLocation,
      outposts: _outposts,
    );
    await transaction.saveTrackingState(trackingState.copyWith(
      territoryProgress: nearestOutpost.id,
      journeyProgress: 0,
    ));
    return judgment;
  }

  int _dailyStepsFor(GameSnapshot snapshot, DateTime localDate) {
    final tracking = snapshot.trackingState;
    if (tracking == null) return 0;
    final key = localDateKeyFor(localDate);
    return tracking.dailyStepTotals[key] ??
        (localDateKeyFor(tracking.dailyStepTotalDate) == key
            ? tracking.dailyStepTotal
            : 0);
  }

  static String _defaultJudgmentId() =>
      'judgment-${DateTime.now().microsecondsSinceEpoch}-${DateTime.now().hashCode}';
}
