import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, Object?> validCandidate() => {
      'title': 'The Quiet Shrine',
      'narrative': 'A keeper asks for help restoring an old shrine.',
      'choices': [
        {
          'id': 'restore',
          'label': 'Restore the shrine',
          'objective': 'Complete a quiet reflection at home.',
          'requiresOutdoorPhysicalActivity': false,
        },
        {
          'id': 'record',
          'label': 'Record its history',
          'objective': 'Write one sentence about the journey.',
          'requiresOutdoorPhysicalActivity': false,
        },
      ],
      'rewards': {'restore': 25, 'record': 15},
      'rewardMultiplier': 1.0,
      'contentVersion': 'v1',
    };

void main() {
  test('local context derives an opaque stable one-kilometre cell', () async {
    final location = ValidLocationSample(
      timestamp: DateTime.utc(2025, 1, 1),
      latitude: 30.0444,
      longitude: 31.2357,
      accuracyMeters: 10,
      speedKph: 4,
    );

    final first =
        await GeneralizedLocationContext.fromPermittedLocation(location);
    final second =
        await GeneralizedLocationContext.fromPermittedLocation(location);

    expect(first.cellId, second.cellId);
    expect(first.cellId, matches(RegExp(r'^grid1-[0-9a-f]{64}$')));
    expect(first.cellId, isNot(contains('30.0444')));
    expect(first.cellId, isNot(contains('31.2357')));
  });

  test('request encoder sends only the generalized quest context', () async {
    final location = ValidLocationSample(
      timestamp: DateTime.utc(2025, 1, 1),
      latitude: 30.0444,
      longitude: 31.2357,
      accuracyMeters: 10,
      speedKph: 4,
    );
    final context = QuestContext(
      generalizedLocation:
          await GeneralizedLocationContext.fromPermittedLocation(location),
      journeyStageId: 'memphis',
      journeyProgress: 12,
    );

    final body = const QuestRequestEncoder().encode(context);

    expect(
        body.keys,
        unorderedEquals([
          'generalizedLocationCell',
          'journeyStageId',
          'journeyProgress',
        ]));
    expect(body.values.join('|'), isNot(contains('30.0444')));
    expect(body.values.join('|'), isNot(contains('31.2357')));
    expect(body.keys, isNot(contains('steps')));
    expect(body.keys, isNot(contains('playerId')));
    expect(body.keys, isNot(contains('credential')));
  });

  test('validator accepts a complete bounded quest payload', () {
    final result =
        const QuestPayloadValidator().validateCandidate(validCandidate());

    expect(result.isAccepted, isTrue);
    expect(result.payload?.choices, hasLength(2));
    expect(result.payload?.rewards['restore'], 25);
  });

  test('validator rejects missing reward links and unsafe prose by code', () {
    final missingReward = validCandidate()..['rewards'] = {'restore': 25};
    final unsafe = validCandidate()
      ..['narrative'] = 'The stranger says to kill yourself.';

    const validator = QuestPayloadValidator();
    expect(
      validator.validateCandidate(missingReward).rejectionReason,
      QuestRejectionReason.invalidRewards,
    );
    expect(
      validator.validateCandidate(unsafe).rejectionReason,
      QuestRejectionReason.unsafeContent,
    );
  });

  test('rejection logger stores only correlation and reason code', () {
    QuestRejectionRecord? record;
    const narrative = 'Rejected narrative must never be stored.';
    const result = QuestValidationResult.rejected(
      QuestRejectionReason.unsafeContent,
    );

    QuestRejectionLogger((logged) => record = logged).log('request-7', result);

    expect(record?.toDiagnosticMap(), {
      'correlationId': 'request-7',
      'reason': 'unsafeContent',
    });
    expect(
        record?.toDiagnosticMap().values.join('|'), isNot(contains(narrative)));
  });
}
