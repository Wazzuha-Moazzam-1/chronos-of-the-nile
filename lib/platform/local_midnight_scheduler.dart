import 'dart:async';

import '../application/judgment_controller.dart';
import '../domain/game_types.dart';

/// Requests a local evaluation at the next device-local midnight. Delivery can
/// be delayed or repeated by the platform, so every invocation derives the
/// preceding local date and relies on persisted date idempotency.
class LocalMidnightScheduler {
  LocalMidnightScheduler({
    required JudgmentController judgmentController,
    DateTime Function()? clock,
    Timer Function(Duration, void Function())? timerFactory,
    void Function(DailyEvaluationResult result)? onEvaluation,
  })  : _judgmentController = judgmentController,
        _clock = clock ?? DateTime.now,
        _timerFactory =
            timerFactory ?? ((delay, callback) => Timer(delay, callback)),
        _onEvaluation = onEvaluation;

  final JudgmentController _judgmentController;
  final DateTime Function() _clock;
  final Timer Function(Duration, void Function()) _timerFactory;
  final void Function(DailyEvaluationResult result)? _onEvaluation;
  Timer? _timer;
  var _isStarted = false;

  bool get isScheduled => _timer?.isActive ?? false;

  /// Requests the next local-midnight evaluation. Calling this repeatedly does
  /// not create duplicate timers.
  void start() {
    if (_isStarted) return;
    _isStarted = true;
    _scheduleNext();
  }

  void stop() {
    _isStarted = false;
    _timer?.cancel();
    _timer = null;
  }

  /// Runs one scheduler delivery. This public seam also lets lifecycle or
  /// platform-worker adapters process a delayed local-midnight callback.
  Future<DailyEvaluationResult> runAt(DateTime executionTime) async {
    final executionDate = localCalendarDate(executionTime);
    final precedingDate = DateTime(
      executionDate.year,
      executionDate.month,
      executionDate.day - 1,
    );
    final result = await _judgmentController.evaluateLocalDate(precedingDate);
    _onEvaluation?.call(result);
    return result;
  }

  void _scheduleNext() {
    if (!_isStarted) return;
    final now = _clock();
    final nextMidnight = DateTime(now.year, now.month, now.day + 1);
    final delay = nextMidnight.difference(now);
    _timer = _timerFactory(delay, () async {
      _timer = null;
      try {
        await runAt(_clock());
      } finally {
        if (_isStarted) _scheduleNext();
      }
    });
  }
}
