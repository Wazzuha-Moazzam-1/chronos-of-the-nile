import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:chronos_of_the_nile/remote/firebase_case_gateway.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const callerTimeout = Duration(seconds: 15);

  test('calls generateMysteryCase with only the encoded safe context',
      () async {
    final invoker = _RecordingInvoker(response: {'candidate': 'untrusted'});
    final gateway = FirebaseCaseGateway(callableInvoker: invoker.call);

    final result = await gateway.generateMysteryCase(
      await _context(),
      timeout: callerTimeout,
    );

    expect(result, {'candidate': 'untrusted'});
    expect(invoker.callableNames, ['generateMysteryCase']);
    expect(invoker.timeouts, [callerTimeout]);
    final request = invoker.requests.single;
    expect(
      request.keys,
      unorderedEquals([
        'generalizedLocationCell',
        'journeyStageId',
        'journeyProgress',
        'personalization',
      ]),
    );
    expect(request['generalizedLocationCell'], startsWith('grid1-'));
    expect(request['journeyStageId'], 'delta');
    expect(request['journeyProgress'], 10);
    expect(request.containsKey('latitude'), isFalse);
    expect(request.containsKey('longitude'), isFalse);
    expect(request.containsKey('playerId'), isFalse);
    expect(request.containsKey('caseId'), isFalse);
    expect(
      (request['personalization']! as Map).keys,
      unorderedEquals([
        'sourceCounts',
        'categoryCounts',
        'difficulty',
        'resolvedCount',
        'abandonedCount',
      ]),
    );
  });

  test('propagates callable failures for controller-level safe fallback',
      () async {
    final gateway = FirebaseCaseGateway(
      callableInvoker: ({
        required String callableName,
        required Map<String, Object> request,
        required Duration timeout,
      }) =>
          Future<Object?>.error(StateError('callable failed')),
    );

    await expectLater(
      gateway.generateMysteryCase(
        await _context(),
        timeout: callerTimeout,
      ),
      throwsA(isA<StateError>()),
    );
  });
}

Future<CaseGenerationContext> _context(
        {String journeyStageId = 'delta'}) async =>
    CaseGenerationContext(
      questContext: QuestContext(
        generalizedLocation:
            await GeneralizedLocationContext.fromPermittedLocation(
          ValidLocationSample(
            timestamp: DateTime.utc(2026, 1, 2),
            latitude: 30.0444,
            longitude: 31.2357,
            accuracyMeters: 5,
            speedKph: 3,
          ),
        ),
        journeyStageId: journeyStageId,
        journeyProgress: 10,
      ),
      personalization: PersonalizationProfile(
        sourceCounts: {for (final source in CaseSource.values) source: 0},
        categoryCounts: const {'lost-souls': 0},
        difficulty: CaseDifficulty(1),
        resolvedCount: 0,
        abandonedCount: 0,
      ),
    );

class _RecordingInvoker {
  _RecordingInvoker({required this.response});

  final Object? response;
  final List<String> callableNames = [];
  final List<Map<String, Object>> requests = [];
  final List<Duration> timeouts = [];

  Future<Object?> call({
    required String callableName,
    required Map<String, Object> request,
    required Duration timeout,
  }) async {
    callableNames.add(callableName);
    requests.add(request);
    timeouts.add(timeout);
    return response;
  }
}
