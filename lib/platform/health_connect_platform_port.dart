import 'package:flutter/services.dart';

/// Android-only, player-initiated access to Health Connect step totals.
/// This port has no write or background-reading operations.
enum HealthConnectAvailability { available, unavailable }

enum HealthConnectPermissionStatus { granted, needed }

abstract interface class HealthConnectPlatformPort {
  Future<HealthConnectAvailability> availability();
  Future<HealthConnectPermissionStatus> permissionStatus();
  Future<HealthConnectPermissionStatus> requestReadStepsPermission();

  /// Returns the aggregated count strictly within [start] and [end], or null
  /// when Health Connect has no step data for that interval.
  Future<int?> readAggregatedSteps({
    required DateTime start,
    required DateTime end,
  });
}

/// Method-channel adapter for the Android Health Connect bridge.
class AndroidHealthConnectPlatformPort implements HealthConnectPlatformPort {
  const AndroidHealthConnectPlatformPort({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel(_channelName);

  static const _channelName = 'chronos_of_the_nile/health_connect';
  final MethodChannel _channel;

  @override
  Future<HealthConnectAvailability> availability() async {
    final value = await _channel.invokeMethod<String>('availability');
    return value == 'available'
        ? HealthConnectAvailability.available
        : HealthConnectAvailability.unavailable;
  }

  @override
  Future<HealthConnectPermissionStatus> permissionStatus() async {
    final value =
        await _channel.invokeMethod<String>('readStepsPermissionStatus');
    return value == 'granted'
        ? HealthConnectPermissionStatus.granted
        : HealthConnectPermissionStatus.needed;
  }

  @override
  Future<HealthConnectPermissionStatus> requestReadStepsPermission() async {
    final value =
        await _channel.invokeMethod<String>('requestReadStepsPermission');
    return value == 'granted'
        ? HealthConnectPermissionStatus.granted
        : HealthConnectPermissionStatus.needed;
  }

  @override
  Future<int?> readAggregatedSteps({
    required DateTime start,
    required DateTime end,
  }) async {
    final result = await _channel.invokeMethod<int>('readAggregatedSteps', {
      'startMillis': start.toUtc().millisecondsSinceEpoch,
      'endMillis': end.toUtc().millisecondsSinceEpoch,
    });
    return result == null || result < 0 ? null : result;
  }
}

/// Used on non-Android platforms. It never accesses a native health API.
class UnavailableHealthConnectPlatformPort
    implements HealthConnectPlatformPort {
  const UnavailableHealthConnectPlatformPort();

  @override
  Future<HealthConnectAvailability> availability() async =>
      HealthConnectAvailability.unavailable;

  @override
  Future<HealthConnectPermissionStatus> permissionStatus() async =>
      HealthConnectPermissionStatus.needed;

  @override
  Future<HealthConnectPermissionStatus> requestReadStepsPermission() async =>
      HealthConnectPermissionStatus.needed;

  @override
  Future<int?> readAggregatedSteps({
    required DateTime start,
    required DateTime end,
  }) async =>
      null;
}
