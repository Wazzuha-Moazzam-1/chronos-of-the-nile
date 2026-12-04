import 'dart:async';

import '../data/game_store.dart';
import '../platform/tracking_platform_port.dart';
import 'consent_controller.dart';
import 'exploration_controller.dart';

/// Connects normalized platform location readings to committed local exploration state.
class TrackingLifecycle {
  TrackingLifecycle({
    required GameStore store,
    required ExplorationController explorationController,
    required ConsentController consentController,
    required TrackingPlatformPort trackingPlatform,
    void Function()? onCommitted,
  })  : _store = store,
        _explorationController = explorationController,
        _consentController = consentController,
        _trackingPlatform = trackingPlatform,
        _onCommitted = onCommitted;

  final GameStore _store;
  final ExplorationController _explorationController;
  final ConsentController _consentController;
  final TrackingPlatformPort _trackingPlatform;
  final void Function()? _onCommitted;
  StreamSubscription? _locations;
  StreamSubscription? _interruptions;

  void start() {
    _locations ??= _trackingPlatform.locationReadings().listen((sample) async {
      final session = (await _store.readSnapshot()).activeSession;
      if (session != null) {
        await _explorationController.onLocation(session.id, sample);
        _onCommitted?.call();
      }
    });
    _interruptions ??=
        _trackingPlatform.backgroundInterruptions().listen((event) async {
      final session = (await _store.readSnapshot()).activeSession;
      if (session != null && !event.capability.hasRequiredSessionPermissions) {
        await _consentController.onPermissionChanged(
          sessionId: session.id,
          capability: event.capability,
        );
      }
    });
  }

  Future<void> dispose() async {
    await _locations?.cancel();
    await _interruptions?.cancel();
  }
}
