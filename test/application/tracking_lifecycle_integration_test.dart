import 'dart:async';

import 'package:chronos_of_the_nile/application/consent_controller.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/platform/tracking_platform_port.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_game_store.dart';

void main() {
  group('controller and platform tracking integration', () {
    test(
      'background opt-in is separate, foreground-gated, and preserves saved data',
      () async {
        final tracking = _committedTrackingState('saved-session');
        final store = FakeGameStore(
          initial: GameSnapshot(
            trackingState: tracking,
            sessions: [
              ExplorationSession(
                id: tracking.sessionId,
                status: SessionStatus.ended,
                startedAt: DateTime.utc(2026, 1, 1),
              ),
            ],
          ),
        );
        final bridge = FakeNativeTrackingBridge.withCapability(
          const TrackingCapability(locationPermissionGranted: false),
        );
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final controller = ConsentController(
          gameStore: store,
          trackingPlatform: platform,
        );
        addTearDown(() async {
          await platform.dispose();
          await bridge.dispose();
          await store.dispose();
        });

        final result = await controller.requestBackgroundTrackingPermission();

        expect(result.capability.locationPermissionGranted, isFalse);
        expect(bridge.backgroundPermissionRequestCount, 0);
        expect((await store.readSnapshot()).trackingState, same(tracking));
      },
    );

    test(
      'background opt-in opens Android settings only after foreground permission',
      () async {
        final store = FakeGameStore();
        final bridge = FakeNativeTrackingBridge.withCapability(
          const TrackingCapability(
            locationPermissionGranted: true,
            backgroundTrackingAvailable: false,
          ),
        )..openApplicationSettingsForBackgroundPermission = true;
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final controller = ConsentController(
          gameStore: store,
          trackingPlatform: platform,
        );
        addTearDown(() async {
          await platform.dispose();
          await bridge.dispose();
          await store.dispose();
        });

        final result = await controller.requestBackgroundTrackingPermission();

        expect(bridge.backgroundPermissionRequestCount, 1);
        expect(result.openedApplicationSettings, isTrue);
        expect(result.capability.backgroundTrackingAvailable, isFalse);
        expect((await store.readSnapshot()).trackingState, isNull);
      },
    );

    test(
      'Requirement 1.1: first-run consent precedes permission requests and persists the sharing decision',
      () async {
        final store = FakeGameStore();
        final bridge = FakeNativeTrackingBridge.withCapability(
          const TrackingCapability(
            locationPermissionGranted: true,
          ),
        );
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final controller = ConsentController(
          gameStore: store,
          trackingPlatform: platform,
          clock: () => DateTime.utc(2026, 1, 2, 3, 4),
        );
        addTearDown(() async {
          await platform.dispose();
          await bridge.dispose();
          await store.dispose();
        });

        final blocked = await controller.requestSessionPermissions();

        expect(
          blocked.blockReason,
          PermissionRequestBlockReason.consentDisclosureRequired,
        );
        expect(bridge.capabilityEvaluationCount, 0);

        final disclosure = controller.presentConsentScreen();
        expect(disclosure.sensitiveDataCategories,
            contains('Precise location samples'));
        expect(
            disclosure.sensitiveDataCategories, contains('Activity readings'));
        expect(disclosure.collectionPeriod, isNotEmpty);
        expect(disclosure.localRetention, isNotEmpty);
        expect(disclosure.sharingChoice, isNotEmpty);
        expect(disclosure.collectionPurpose, isNotEmpty);

        await controller.recordSharingDecision(SharingDecision.allowed);
        final requested = await controller.requestSessionPermissions();

        expect(requested.wasRequested, isTrue);
        expect((await store.readSnapshot()).consentRecord?.sharingDecision,
            SharingDecision.allowed);
        expect(bridge.permissionRequestCount, 1);
        expect(bridge.capabilityEvaluationCount, 0);
      },
    );

    test(
      'Requirements 1.4 and 1.5: a denied required permission prevents session start',
      () async {
        final store = FakeGameStore();
        final bridge = FakeNativeTrackingBridge.withCapability(
          const TrackingCapability(
            locationPermissionGranted: false,
          ),
        );
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final controller = ConsentController(
          gameStore: store,
          trackingPlatform: platform,
        );
        addTearDown(() async {
          await platform.dispose();
          await bridge.dispose();
          await store.dispose();
        });

        controller.presentConsentScreen();
        await controller.recordSharingDecision(SharingDecision.declined);
        final result =
            await controller.startSession(sessionId: 'denied-session');

        expect(result.didStart, isFalse);
        expect(
          result.blockReason,
          SessionStartBlockReason.requiredPermissionMissing,
        );
        expect((await store.readSnapshot()).activeSession, isNull);
        expect(bridge.startedPlatforms, isEmpty);
      },
    );

    test(
      'Requirements 1.6 and 1.7: revocation ends tracking while retaining committed effects',
      () async {
        final committedState = _committedTrackingState('active-session');
        final store = FakeGameStore(
          initial: GameSnapshot(
            consentRecord: ConsentRecord(
              shownAt: DateTime.utc(2026, 1, 1),
              sharingDecision: SharingDecision.allowed,
              sharingDecisionAt: DateTime.utc(2026, 1, 1),
            ),
            trackingState: committedState,
          ),
        );
        final bridge = FakeNativeTrackingBridge.withCapability(
          const TrackingCapability(
            locationPermissionGranted: true,
            backgroundTrackingAvailable: true,
          ),
        );
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final controller = ConsentController(
          gameStore: store,
          trackingPlatform: platform,
          clock: () => DateTime.utc(2026, 1, 2),
        );
        addTearDown(() async {
          await platform.dispose();
          await bridge.dispose();
          await store.dispose();
        });

        expect(
          (await controller.startSession(sessionId: 'active-session')).didStart,
          isTrue,
        );
        final result = await controller.onPermissionChanged(
          sessionId: 'active-session',
          capability: const TrackingCapability(
            locationPermissionGranted: false,
          ),
        );
        final snapshot = await store.readSnapshot();
        final retained = snapshot.trackingState!;

        expect(result.didEnd, isTrue);
        expect(result.reason, SessionEndReason.permissionRevoked);
        expect(snapshot.sessions.single.status, SessionStatus.ended);
        expect(snapshot.sessions.single.endReason,
            SessionEndReason.permissionRevoked);
        expect(retained.processedLocationKeys,
            committedState.processedLocationKeys);
        expect(retained.discoveredTerritoryCells,
            committedState.discoveredTerritoryCells);
        expect(retained.journeyProgress, committedState.journeyProgress);
        expect(retained.dailyStepTotal, committedState.dailyStepTotal);
        expect(retained.dailyStepTotals, committedState.dailyStepTotals);
        expect(bridge.stoppedPlatforms, ['android']);
      },
    );

    test(
      'Requirements 11.1 and 11.6: Android starts and stops its foreground tracking service with the session',
      () async {
        final store = FakeGameStore();
        final bridge =
            FakeNativeTrackingBridge.withCapability(_grantedCapability);
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final controller = ConsentController(
          gameStore: store,
          trackingPlatform: platform,
        );
        addTearDown(() async {
          await platform.dispose();
          await bridge.dispose();
          await store.dispose();
        });

        controller.presentConsentScreen();
        await controller.recordSharingDecision(SharingDecision.allowed);
        final started =
            await controller.startSession(sessionId: 'android-session');
        final ended = await controller.endSession(sessionId: 'android-session');

        expect(started.didStart, isTrue);
        expect(bridge.startedPlatforms, ['android']);
        expect(ended.didEnd, isTrue);
        expect(bridge.stoppedPlatforms, ['android']);
      },
    );

    test(
      'Requirements 11.2, 11.3, and 11.5: iOS forwards active-session locations and reports lost background capability',
      () async {
        final bridge =
            FakeNativeTrackingBridge.withCapability(_grantedCapability);
        final platform = IosTrackingPlatformPort(bridge: bridge);
        final locations = <ValidLocationSample>[];
        final locationSubscription =
            platform.locationReadings().listen(locations.add);
        final interruption = platform.backgroundInterruptions().first;
        addTearDown(() async {
          await locationSubscription.cancel();
          await platform.dispose();
          await bridge.dispose();
        });

        await platform.startActiveSessionTracking();
        bridge.addLocation(_locationEvent);
        await _drainEvents();
        bridge.addCapability(
          const TrackingCapability(
            locationPermissionGranted: true,
            backgroundTrackingAvailable: false,
          ),
        );
        final reportedInterruption = await interruption;

        expect(bridge.startedPlatforms, ['ios']);
        expect(locations, hasLength(1));
        expect(reportedInterruption.capability.backgroundTrackingAvailable,
            isFalse);
        expect(
            reportedInterruption.capability.locationPermissionGranted, isTrue);
      },
    );

    test(
      'Requirement 1.7: ending a session shuts down Android location stream delivery',
      () async {
        final bridge =
            FakeNativeTrackingBridge.withCapability(_grantedCapability);
        final platform = AndroidTrackingPlatformPort(bridge: bridge);
        final locations = <ValidLocationSample>[];
        final locationSubscription =
            platform.locationReadings().listen(locations.add);
        addTearDown(() async {
          await locationSubscription.cancel();
          await platform.dispose();
          await bridge.dispose();
        });

        await platform.startActiveSessionTracking();
        bridge.addLocation(_locationEvent);
        await _drainEvents();
        await platform.stopActiveSessionTracking();
        bridge.addLocation(_secondLocationEvent);
        await _drainEvents();

        expect(locations.map((sample) => sample.latitude), [30.0444]);
        expect(bridge.stoppedPlatforms, ['android']);
      },
    );
  });
}

const _grantedCapability = TrackingCapability(
  locationPermissionGranted: true,
  backgroundTrackingAvailable: true,
);

const _locationEvent = <Object?, Object?>{
  'timestampMillis': 1767225600000,
  'latitude': 30.0444,
  'longitude': 31.2357,
  'accuracyMeters': 5.0,
  'speedKph': 4.0,
};

const _secondLocationEvent = <Object?, Object?>{
  'timestampMillis': 1767225660000,
  'latitude': 30.0450,
  'longitude': 31.2357,
  'accuracyMeters': 5.0,
  'speedKph': 4.0,
};

TrackingStateSnapshot _committedTrackingState(String sessionId) =>
    TrackingStateSnapshot(
      sessionId: sessionId,
      territoryProgress: 'territory:1:2',
      journeyStageId: 'delta',
      journeyProgress: 42,
      dailyStepTotalDate: DateTime.utc(2026, 1, 1),
      dailyStepTotal: 120,
      discoveredTerritoryCells: const {'territory:1:2'},
      processedLocationKeys: const {'hash-of-permitted-location'},
      dailyStepTotals: const {'2026-01-01': 120},
    );

Future<void> _drainEvents() => Future<void>.delayed(Duration.zero);

class FakeNativeTrackingBridge implements NativeTrackingBridge {
  FakeNativeTrackingBridge.withCapability(TrackingCapability capability)
      : _capability = capability;

  TrackingCapability _capability;
  int capabilityEvaluationCount = 0;
  int permissionRequestCount = 0;
  int backgroundPermissionRequestCount = 0;
  bool openApplicationSettingsForBackgroundPermission = false;
  final List<String> startedPlatforms = [];
  final List<String> stoppedPlatforms = [];
  final _locations = StreamController<Map<Object?, Object?>>.broadcast();
  final _capabilities = StreamController<Map<Object?, Object?>>.broadcast();

  @override
  Future<Map<Object?, Object?>> evaluateCapability(String platform) async {
    capabilityEvaluationCount++;
    return _capabilityMap(_capability);
  }

  @override
  Future<Map<Object?, Object?>> requestRequiredSessionPermissions(
    String platform,
  ) async {
    permissionRequestCount++;
    return _capabilityMap(_capability);
  }

  @override
  Future<Map<Object?, Object?>> requestBackgroundTrackingPermission(
    String platform,
  ) async {
    backgroundPermissionRequestCount++;
    return {
      ..._capabilityMap(_capability),
      'openedApplicationSettings':
          openApplicationSettingsForBackgroundPermission,
    };
  }

  @override
  Stream<Map<Object?, Object?>> capabilityEvents(String platform) =>
      _capabilities.stream;

  @override
  Stream<Map<Object?, Object?>> locationEvents(String platform) =>
      _locations.stream;

  @override
  Future<void> startTracking(String platform) async {
    startedPlatforms.add(platform);
  }

  @override
  Future<void> stopTracking(String platform) async {
    stoppedPlatforms.add(platform);
  }

  void addLocation(Map<Object?, Object?> event) => _locations.add(event);

  void addCapability(TrackingCapability capability) {
    _capability = capability;
    _capabilities.add(_capabilityMap(capability));
  }

  Future<void> dispose() async {
    await _locations.close();
    await _capabilities.close();
  }

  Map<Object?, Object?> _capabilityMap(TrackingCapability capability) => {
        'locationPermissionGranted': capability.locationPermissionGranted,
        'backgroundTrackingAvailable': capability.backgroundTrackingAvailable,
        'locationSourceAvailable': capability.locationSourceAvailable,
      };
}
