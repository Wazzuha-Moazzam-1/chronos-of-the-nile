import 'dart:convert';
import 'dart:math' as math;

import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

int _positiveModulo(int value, int modulus) {
  final remainder = value % modulus;
  return remainder < 0 ? remainder + modulus : remainder;
}

class _QuestContextScenario {
  const _QuestContextScenario({
    required this.location,
    required this.journeyStageId,
    required this.journeyProgress,
  });

  final ValidLocationSample location;
  final String journeyStageId;
  final int journeyProgress;
}

Future<String> _expectedGeneralizedCellId(ValidLocationSample location) async {
  const earthRadiusMeters = 6378137.0;
  const cellSizeMeters = 1000.0;
  final latitudeRadians = location.latitude * math.pi / 180.0;
  final longitudeRadians = location.longitude * math.pi / 180.0;
  final xCell = (earthRadiusMeters * longitudeRadians / cellSizeMeters).floor();
  final yMeters = earthRadiusMeters *
      math.log(math.tan((math.pi / 4.0) + (latitudeRadians / 2.0)));
  final yCell = (yMeters / cellSizeMeters).floor();
  final digest = await Sha256().hash(
    utf8.encode('quest-cell-v1|$xCell|$yCell'),
  );
  final encodedDigest =
      digest.bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  return 'grid1-$encodedDigest';
}

void main() {
  final scenarioGenerator = any.combine2<int, int, _QuestContextScenario>(
    any.int,
    any.int,
    (locationSeed, stateSeed) {
      // These finite coordinates are valid samples within Web Mercator's
      // normally representable range for one-kilometre cell derivation.
      final latitude = _positiveModulo(locationSeed, 170001) / 1000 - 85;
      final longitude = _positiveModulo(stateSeed, 360001) / 1000 - 180;
      return _QuestContextScenario(
        location: ValidLocationSample(
          timestamp: DateTime.utc(
            2026,
            1,
            1,
            0,
            0,
            _positiveModulo(locationSeed, 60),
          ),
          latitude: latitude,
          longitude: longitude,
          accuracyMeters: _positiveModulo(locationSeed, 50001) / 1000,
          speedKph: _positiveModulo(stateSeed, 20001) / 1000,
        ),
        journeyStageId: 'stage-${_positiveModulo(locationSeed, 1000000)}',
        journeyProgress: _positiveModulo(stateSeed, 1000001),
      );
    },
  );

  // Feature: chronos-of-the-nile, Property 12: Quest context is an exact safe projection.
  // Validates: Requirements 5.1, 8.8, 8.9, 8.10
  Glados<_QuestContextScenario>(
    scenarioGenerator,
    ExploreConfig(numRuns: 100),
  ).test(
    'encodes locally derived context with only required non-sensitive fields',
    (scenario) async {
      final generalizedLocation =
          await GeneralizedLocationContext.fromPermittedLocation(
              scenario.location);
      final context = QuestContext(
        generalizedLocation: generalizedLocation,
        journeyStageId: scenario.journeyStageId,
        journeyProgress: scenario.journeyProgress,
      );
      final body = const QuestRequestEncoder().encode(context);

      expect(scenario.location.isValid, isTrue);
      expect(generalizedLocation.cellId,
          await _expectedGeneralizedCellId(scenario.location));
      expect(
          generalizedLocation.cellId, matches(RegExp(r'^grid1-[0-9a-f]{64}$')));
      expect(
          body.keys,
          unorderedEquals([
            'generalizedLocationCell',
            'journeyStageId',
            'journeyProgress',
          ]));
      expect(body['generalizedLocationCell'], generalizedLocation.cellId);
      expect(body['journeyStageId'], scenario.journeyStageId);
      expect(body['journeyProgress'], scenario.journeyProgress);

      final encodedJson = jsonEncode(body);
      expect(encodedJson, isNot(contains('latitude')));
      expect(encodedJson, isNot(contains('longitude')));
      expect(encodedJson, isNot(contains('activity')));
      expect(encodedJson, isNot(contains('playerId')));
      expect(encodedJson, isNot(contains('credential')));
    },
  );
}
