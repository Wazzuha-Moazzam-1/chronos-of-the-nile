import '../data/game_store.dart';
import '../domain/game_types.dart';
import '../platform/tracking_platform_port.dart';

const ConsentDisclosure chronosConsentDisclosure = ConsentDisclosure(
  sensitiveDataCategories: [
    'Precise location samples',
    'Activity readings',
    'Optional Health Connect step totals',
  ],
  collectionPeriod:
      'Only while a player-started exploration session is active.',
  localRetention: 'Stored locally on this device until the player deletes it.',
  sharingChoice:
      'Allow or decline external sharing or backup of sensitive data.',
  collectionPurpose: 'Turn permitted movement into exploration progress.',
);

enum PermissionRequestBlockReason { consentDisclosureRequired }

class PermissionRequestResult {
  const PermissionRequestResult.requested(this.capability) : blockReason = null;

  const PermissionRequestResult.blocked(this.blockReason) : capability = null;

  final TrackingCapability? capability;
  final PermissionRequestBlockReason? blockReason;

  bool get wasRequested => capability != null;
}

enum SessionStartBlockReason {
  consentDisclosureRequired,
  requiredPermissionMissing,
  sessionAlreadyActive,
}

class SessionStartResult {
  const SessionStartResult.started(this.session) : blockReason = null;

  const SessionStartResult.blocked(this.blockReason) : session = null;

  final ExplorationSession? session;
  final SessionStartBlockReason? blockReason;

  bool get didStart => session != null;
}

class SessionEndResult {
  const SessionEndResult({
    required this.didEnd,
    required this.reason,
  });

  final bool didEnd;
  final SessionEndReason reason;
}

/// Coordinates the consent disclosure and the session lifecycle without ever
/// deleting or recomputing data that a prior permitted reading committed.
class ConsentController {
  ConsentController({
    required GameStore gameStore,
    required TrackingPlatformPort trackingPlatform,
    DateTime Function()? clock,
  })  : _gameStore = gameStore,
        _trackingPlatform = trackingPlatform,
        _clock = clock ?? DateTime.now;

  final GameStore _gameStore;
  final TrackingPlatformPort _trackingPlatform;
  final DateTime Function() _clock;
  DateTime? _shownAt;

  /// Returns the complete disclosure. The timestamp only becomes eligible for
  /// persistence when the player makes the decision shown on this screen.
  ConsentDisclosure presentConsentScreen() {
    _shownAt = _clock().toUtc();
    return chronosConsentDisclosure;
  }

  /// Persists the device-local sharing decision that the player makes after
  /// receiving the disclosure. A sharing decision does not grant OS access.
  Future<void> recordSharingDecision(SharingDecision decision) async {
    final shownAt = _shownAt;
    if (shownAt == null) {
      throw StateError(
          'Present the consent disclosure before recording a decision.');
    }

    final recordedAt = _clock().toUtc();
    await _gameStore.writeTxn((transaction) {
      return transaction.saveConsentRecord(
        ConsentRecord(
          shownAt: shownAt,
          sharingDecision: decision,
          sharingDecisionAt: recordedAt,
        ),
      );
    });
  }

  /// Requests operating-system permission only after a local consent decision
  /// proves that the complete disclosure was presented.
  Future<PermissionRequestResult> requestSessionPermissions() async {
    if ((await _gameStore.readSnapshot()).consentRecord == null) {
      return const PermissionRequestResult.blocked(
        PermissionRequestBlockReason.consentDisclosureRequired,
      );
    }
    final capability =
        await _trackingPlatform.requestRequiredSessionPermissions();
    return PermissionRequestResult.requested(capability);
  }

  /// Requests the optional background capability only after foreground
  /// location is already granted. This is deliberately separate from first-run
  /// consent and never changes a session or previously recorded player data.
  Future<BackgroundTrackingPermissionRequestResult>
      requestBackgroundTrackingPermission() async {
    final capability = await _trackingPlatform.evaluateCapability();
    if (!capability.locationPermissionGranted) {
      return BackgroundTrackingPermissionRequestResult(
        capability: capability,
      );
    }
    return _trackingPlatform.requestBackgroundTrackingPermission();
  }

  /// Starts at most one session after both consent and the required current
  /// location/activity permissions have been confirmed.
  Future<SessionStartResult> startSession({
    required String sessionId,
  }) async {
    final snapshot = await _gameStore.readSnapshot();
    if (snapshot.consentRecord == null) {
      return const SessionStartResult.blocked(
        SessionStartBlockReason.consentDisclosureRequired,
      );
    }

    final capability = await _trackingPlatform.evaluateCapability();
    if (!capability.hasRequiredSessionPermissions) {
      return const SessionStartResult.blocked(
        SessionStartBlockReason.requiredPermissionMissing,
      );
    }

    final session = ExplorationSession(
      id: sessionId,
      status: SessionStatus.active,
      startedAt: _clock().toUtc(),
    );
    final started = await _gameStore.writeTxn(
      (transaction) => transaction.beginExplorationSession(session),
    );
    if (!started) {
      return const SessionStartResult.blocked(
        SessionStartBlockReason.sessionAlreadyActive,
      );
    }

    try {
      await _trackingPlatform.startActiveSessionTracking();
    } on Object {
      await _gameStore.writeTxn(
        (transaction) => transaction.endActiveExplorationSession(
          sessionId: session.id,
          reason: SessionEndReason.playerEnded,
          endedAt: _clock().toUtc(),
        ),
      );
      rethrow;
    }
    return SessionStartResult.started(session);
  }

  /// Ends the active session before stopping the platform source. The database
  /// transaction changes only the session fields, retaining prior readings and
  /// all effects already committed by their own transactions.
  Future<SessionEndResult> endSession({
    required String sessionId,
    SessionEndReason reason = SessionEndReason.playerEnded,
  }) async {
    final didEnd = await _gameStore.writeTxn(
      (transaction) => transaction.endActiveExplorationSession(
        sessionId: sessionId,
        reason: reason,
        endedAt: _clock().toUtc(),
      ),
    );
    if (didEnd) {
      await _trackingPlatform.stopActiveSessionTracking();
    }
    return SessionEndResult(didEnd: didEnd, reason: reason);
  }

  /// Atomically records a permission-revoked end state for an active session.
  /// The transaction deliberately does not clear tracking state or records
  /// from earlier permitted readings.
  Future<SessionEndResult> onPermissionChanged({
    required String sessionId,
    required TrackingCapability capability,
  }) async {
    if (capability.hasRequiredSessionPermissions) {
      return const SessionEndResult(
        didEnd: false,
        reason: SessionEndReason.permissionRevoked,
      );
    }
    return endSession(
      sessionId: sessionId,
      reason: SessionEndReason.permissionRevoked,
    );
  }
}
