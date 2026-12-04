import 'dart:async';

import 'package:flutter/services.dart';

import '../domain/game_types.dart';

/// The permissions and operating-system ability required to record location
/// readings for an exploration session.
class TrackingCapability {
  const TrackingCapability({
    required this.locationPermissionGranted,
    this.backgroundTrackingAvailable = false,
    this.locationSourceAvailable = true,
  });

  final bool locationPermissionGranted;
  final bool backgroundTrackingAvailable;
  final bool locationSourceAvailable;

  bool get hasRequiredSessionPermissions => locationPermissionGranted;

  /// Location is required to run an exploration session. Steps are recorded
  /// directly by the player from the Flutter interface.
  bool get canTrackActiveSession =>
      hasRequiredSessionPermissions && locationSourceAvailable;

  factory TrackingCapability.fromMap(Map<Object?, Object?> values) {
    bool readBool(String key, {bool fallback = false}) =>
        values[key] is bool ? values[key]! as bool : fallback;

    return TrackingCapability(
      locationPermissionGranted: readBool('locationPermissionGranted'),
      backgroundTrackingAvailable: readBool('backgroundTrackingAvailable'),
      locationSourceAvailable:
          readBool('locationSourceAvailable', fallback: true),
    );
  }
}

/// A capability loss that the application layer must show to the Player.
///
/// The event contains no tracking state. The controller preserves every prior
/// local commit and decides how to end or recover the active session.
class BackgroundCapabilityInterruption {
  const BackgroundCapabilityInterruption({
    required this.capability,
    required this.observedAt,
  });

  final TrackingCapability capability;
  final DateTime observedAt;
}

/// Platform boundary for permission checks and the session-scoped tracking
/// lifecycle. Adapters publish normalized readings but never award progress or
/// write player state.
/// Result of the separate, optional Android background-location opt-in.
///
/// On Android 11 and later [openedApplicationSettings] is true because Android
/// requires the Player to make this choice in the app's system settings.
class BackgroundTrackingPermissionRequestResult {
  const BackgroundTrackingPermissionRequestResult({
    required this.capability,
    this.openedApplicationSettings = false,
  });

  final TrackingCapability capability;
  final bool openedApplicationSettings;
}

abstract interface class TrackingPlatformPort {
  Future<TrackingCapability> evaluateCapability();
  Future<TrackingCapability> requestRequiredSessionPermissions();
  Future<BackgroundTrackingPermissionRequestResult>
      requestBackgroundTrackingPermission();
  Stream<ValidLocationSample> locationReadings();
  Stream<BackgroundCapabilityInterruption> backgroundInterruptions();
  Future<void> startActiveSessionTracking();
  Future<void> stopActiveSessionTracking();
}

/// Native bridge contract. Tests can provide this boundary directly without
/// accessing device APIs.
abstract interface class NativeTrackingBridge {
  Future<Map<Object?, Object?>> evaluateCapability(String platform);
  Future<Map<Object?, Object?>> requestRequiredSessionPermissions(
    String platform,
  );
  Future<Map<Object?, Object?>> requestBackgroundTrackingPermission(
    String platform,
  );
  Future<void> startTracking(String platform);
  Future<void> stopTracking(String platform);
  Stream<Map<Object?, Object?>> locationEvents(String platform);
  Stream<Map<Object?, Object?>> capabilityEvents(String platform);
}

/// Production bridge to the Android and iOS channel implementations.
class MethodChannelTrackingBridge implements NativeTrackingBridge {
  const MethodChannelTrackingBridge();

  static const _methods = MethodChannel('chronos_of_the_nile/tracking');
  static const _locations =
      EventChannel('chronos_of_the_nile/tracking/location');
  static const _capabilities = EventChannel(
    'chronos_of_the_nile/tracking/capability',
  );

  @override
  Future<Map<Object?, Object?>> evaluateCapability(String platform) async {
    final result = await _methods.invokeMapMethod<Object?, Object?>(
      'evaluateCapability',
      <String, Object?>{'platform': platform},
    );
    return result ?? const <Object?, Object?>{};
  }

  @override
  Future<Map<Object?, Object?>> requestRequiredSessionPermissions(
    String platform,
  ) async {
    final result = await _methods.invokeMapMethod<Object?, Object?>(
      'requestRequiredSessionPermissions',
      <String, Object?>{'platform': platform},
    );
    return result ?? const <Object?, Object?>{};
  }

  @override
  Future<Map<Object?, Object?>> requestBackgroundTrackingPermission(
    String platform,
  ) async {
    final result = await _methods.invokeMapMethod<Object?, Object?>(
      'requestBackgroundTrackingPermission',
      <String, Object?>{'platform': platform},
    );
    return result ?? const <Object?, Object?>{};
  }

  @override
  Future<void> startTracking(String platform) => _methods.invokeMethod<void>(
        'startActiveSessionTracking',
        <String, Object?>{'platform': platform},
      );

  @override
  Future<void> stopTracking(String platform) => _methods.invokeMethod<void>(
        'stopActiveSessionTracking',
        <String, Object?>{'platform': platform},
      );

  @override
  Stream<Map<Object?, Object?>> locationEvents(String platform) =>
      _locations.receiveBroadcastStream(
          <String, Object?>{'platform': platform}).map(_mapEvent);

  @override
  Stream<Map<Object?, Object?>> capabilityEvents(String platform) =>
      _capabilities.receiveBroadcastStream(
          <String, Object?>{'platform': platform}).map(_mapEvent);

  static Map<Object?, Object?> _mapEvent(dynamic event) {
    if (event is Map<Object?, Object?>) {
      return event;
    }
    throw const FormatException('Tracking platform event was not a map.');
  }
}

/// Reevaluates background capability during an active session. It emits only a
/// true-to-false transition, so a single interruption event cannot overwrite
/// or duplicate previously persisted tracking state.
class BackgroundCapabilityMonitor {
  BackgroundCapabilityMonitor({
    required Future<TrackingCapability> Function() evaluate,
    required Stream<TrackingCapability> capabilityUpdates,
    DateTime Function()? clock,
  })  : _evaluate = evaluate,
        _capabilityUpdates = capabilityUpdates,
        _clock = clock ?? DateTime.now;

  final Future<TrackingCapability> Function() _evaluate;
  final Stream<TrackingCapability> _capabilityUpdates;
  final DateTime Function() _clock;
  final _interruptions =
      StreamController<BackgroundCapabilityInterruption>.broadcast();

  StreamSubscription<TrackingCapability>? _subscription;
  bool _active = false;
  bool _backgroundWasAvailable = false;

  Stream<BackgroundCapabilityInterruption> get interruptions =>
      _interruptions.stream;

  Future<void> start() async {
    if (_active) {
      return;
    }
    _active = true;
    final capability = await _evaluate();
    _backgroundWasAvailable = capability.backgroundTrackingAvailable;
    if (!_active) {
      return;
    }
    _subscription = _capabilityUpdates.listen(_onCapability);
  }

  Future<void> stop() async {
    _active = false;
    _backgroundWasAvailable = false;
    await _subscription?.cancel();
    _subscription = null;
  }

  void _onCapability(TrackingCapability capability) {
    if (!_active) {
      return;
    }
    final lostBackgroundCapability =
        _backgroundWasAvailable && !capability.backgroundTrackingAvailable;
    _backgroundWasAvailable = capability.backgroundTrackingAvailable;
    if (lostBackgroundCapability) {
      _interruptions.add(
        BackgroundCapabilityInterruption(
          capability: capability,
          observedAt: _clock(),
        ),
      );
    }
  }

  Future<void> dispose() async {
    await stop();
    await _interruptions.close();
  }
}

abstract class _SessionScopedTrackingPlatformPort
    implements TrackingPlatformPort {
  _SessionScopedTrackingPlatformPort({
    required String platform,
    NativeTrackingBridge? bridge,
  })  : _platform = platform,
        _bridge = bridge ?? const MethodChannelTrackingBridge() {
    _capabilityMonitor = BackgroundCapabilityMonitor(
      evaluate: evaluateCapability,
      capabilityUpdates:
          _bridge.capabilityEvents(_platform).map(TrackingCapability.fromMap),
    );
  }

  final String _platform;
  final NativeTrackingBridge _bridge;
  late final BackgroundCapabilityMonitor _capabilityMonitor;
  bool _isSessionActive = false;

  @override
  Future<TrackingCapability> evaluateCapability() async =>
      TrackingCapability.fromMap(await _bridge.evaluateCapability(_platform));

  @override
  Future<TrackingCapability> requestRequiredSessionPermissions() async =>
      TrackingCapability.fromMap(
        await _bridge.requestRequiredSessionPermissions(_platform),
      );

  @override
  Future<BackgroundTrackingPermissionRequestResult>
      requestBackgroundTrackingPermission() async {
    final values = await _bridge.requestBackgroundTrackingPermission(_platform);
    return BackgroundTrackingPermissionRequestResult(
      capability: TrackingCapability.fromMap(values),
      openedApplicationSettings: values['openedApplicationSettings'] == true,
    );
  }

  @override
  Stream<ValidLocationSample> locationReadings() =>
      _bridge.locationEvents(_platform).transform(
        StreamTransformer.fromHandlers(
          handleData: (event, sink) {
            if (!_isSessionActive) {
              return;
            }
            sink.add(
              ValidLocationSample(
                timestamp: DateTime.fromMillisecondsSinceEpoch(
                  event['timestampMillis']! as int,
                  isUtc: true,
                ).toLocal(),
                latitude: (event['latitude']! as num).toDouble(),
                longitude: (event['longitude']! as num).toDouble(),
                accuracyMeters: (event['accuracyMeters']! as num).toDouble(),
                speedKph: (event['speedKph']! as num).toDouble(),
              ),
            );
          },
        ),
      );

  @override
  Stream<BackgroundCapabilityInterruption> backgroundInterruptions() =>
      _capabilityMonitor.interruptions;

  @override
  Future<void> startActiveSessionTracking() async {
    if (_isSessionActive) {
      return;
    }
    final capability = await evaluateCapability();
    if (!capability.canTrackActiveSession) {
      throw StateError(
          'Required tracking permissions or sources are unavailable.');
    }
    await _bridge.startTracking(_platform);
    _isSessionActive = true;
    await _capabilityMonitor.start();
  }

  @override
  Future<void> stopActiveSessionTracking() async {
    if (!_isSessionActive) {
      return;
    }
    _isSessionActive = false;
    await _capabilityMonitor.stop();
    await _bridge.stopTracking(_platform);
  }

  Future<void> dispose() => _capabilityMonitor.dispose();
}

/// Starts Android's foreground service and system-visible notification only
/// for a player-started active session.
class AndroidTrackingPlatformPort extends _SessionScopedTrackingPlatformPort {
  AndroidTrackingPlatformPort({super.bridge}) : super(platform: 'android');
}

/// Activates the configured iOS Core Location source only while an active
/// session exists.
class IosTrackingPlatformPort extends _SessionScopedTrackingPlatformPort {
  IosTrackingPlatformPort({super.bridge}) : super(platform: 'ios');
}
