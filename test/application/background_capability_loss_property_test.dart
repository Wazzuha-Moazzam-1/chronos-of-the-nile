import 'dart:async';

import 'package:chronos_of_the_nile/application/consent_controller.dart';
import 'package:chronos_of_the_nile/application/exploration_controller.dart';
import 'package:chronos_of_the_nile/application/tracking_lifecycle.dart';
import 'package:chronos_of_the_nile/domain/exploration_reducer.dart';
import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/journey_policy.dart';
import 'package:chronos_of_the_nile/platform/tracking_platform_port.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

import '../fakes/fake_game_store.dart';

void main() {
  // Feature: chronos-of-the-nile, Property 32: Background-capability loss
  // preserves tracking state.
  // Validates: Requirements 11.4
  Glados<int>(any.int, ExploreConfig(numRuns: 100)).test(
    'an unavailable background capability leaves every committed tracking value intact',
    (seed) async {
      final magnitude = seed.abs();
      final tracking = TrackingStateSnapshot(
        sessionId: 'session-$seed',
        territoryProgress: 'territory-${magnitude % 1000}',
        journeyStageId: 'stage-${magnitude % 20}',
        journeyProgress: magnitude % 100,
        dailyStepTotalDate:
            DateTime.utc(2026, 1, 1).add(Duration(days: magnitude % 300)),
        dailyStepTotal: magnitude % 10000,
        discoveredTerritoryCells: {
          'territory-${magnitude % 1000}',
          'territory-${(magnitude + 1) % 1000}',
        },
        processedLocationKeys: {'location-$seed'},
        dailyStepTotals: {'2026-01-01': magnitude % 10000},
        distanceAnchor: ValidLocationSample(
          timestamp: DateTime.utc(2026, 1, 1),
          latitude: 30,
          longitude: 31,
          accuracyMeters: 5,
          speedKph: 2,
        ),
        latestValidLocation: ValidLocationSample(
          timestamp: DateTime.utc(2026, 1, 1, 1),
          latitude: 30.01,
          longitude: 31.01,
          accuracyMeters: 5,
          speedKph: 2,
        ),
      );
      final store = FakeGameStore(
        initial: GameSnapshot(
          sessions: [
            ExplorationSession(
              id: tracking.sessionId,
              status: SessionStatus.active,
              startedAt: DateTime.utc(2026, 1, 1),
            ),
          ],
          trackingState: tracking,
        ),
      );
      final platform = _BackgroundInterruptingPlatform();
      final lifecycle = TrackingLifecycle(
        store: store,
        explorationController: ExplorationController(
          store: store,
          reducer: ExplorationReducer(journeyPolicy: _journeyPolicy),
        ),
        consentController: ConsentController(
          gameStore: store,
          trackingPlatform: platform,
        ),
        trackingPlatform: platform,
      );

      lifecycle.start();
      platform.interruptions.add(
        BackgroundCapabilityInterruption(
          capability: const TrackingCapability(
            locationPermissionGranted: true,
            backgroundTrackingAvailable: false,
          ),
          observedAt: DateTime.utc(2026, 2, 1),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      final retained = (await store.readSnapshot()).trackingState;

      expect(retained, same(tracking));
      expect(retained!.processedLocationKeys, tracking.processedLocationKeys);
      expect(
          retained.discoveredTerritoryCells, tracking.discoveredTerritoryCells);
      expect(retained.journeyProgress, tracking.journeyProgress);
      expect(retained.dailyStepTotal, tracking.dailyStepTotal);
      expect(retained.dailyStepTotals, tracking.dailyStepTotals);
      expect((await store.readSnapshot()).activeSession!.status,
          SessionStatus.active);

      await lifecycle.dispose();
      await platform.dispose();
      await store.dispose();
    },
  );
}

final _journeyPolicy = JourneyPolicy(
  stages: const [
    JourneyStage(id: 'stage-0', ordinal: 0, requiredProgress: 100),
  ],
  conversions: const JourneyConversionConfig(
    distanceProgressAward: 1,
    stepProgressPerStep: 1,
    exerciseProgressAward: 1,
  ),
);

class _BackgroundInterruptingPlatform implements TrackingPlatformPort {
  final interruptions =
      StreamController<BackgroundCapabilityInterruption>.broadcast();

  @override
  Stream<BackgroundCapabilityInterruption> backgroundInterruptions() =>
      interruptions.stream;

  @override
  Future<TrackingCapability> evaluateCapability() async =>
      const TrackingCapability(
        locationPermissionGranted: true,
        backgroundTrackingAvailable: true,
      );

  @override
  Stream<ValidLocationSample> locationReadings() =>
      const Stream<ValidLocationSample>.empty();

  @override
  Future<TrackingCapability> requestRequiredSessionPermissions() =>
      evaluateCapability();

  @override
  Future<BackgroundTrackingPermissionRequestResult>
      requestBackgroundTrackingPermission() async =>
          BackgroundTrackingPermissionRequestResult(
            capability: await evaluateCapability(),
          );

  @override
  Future<void> startActiveSessionTracking() async {}

  @override
  Future<void> stopActiveSessionTracking() async {}

  Future<void> dispose() => interruptions.close();
}
