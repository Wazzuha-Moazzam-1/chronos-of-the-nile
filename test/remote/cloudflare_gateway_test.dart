import 'dart:convert';

import 'package:chronos_of_the_nile/domain/game_types.dart';
import 'package:chronos_of_the_nile/domain/mystery_case.dart';
import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:chronos_of_the_nile/remote/cloudflare_case_gateway.dart';
import 'package:chronos_of_the_nile/remote/cloudflare_gateway_http_client.dart';
import 'package:chronos_of_the_nile/remote/cloudflare_quest_gateway.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

void main() {
  const timeout = Duration(seconds: 15);

  test('rejects absent and unsafe Worker base URLs', () {
    expect(CloudflareGatewayEndpoint.parse(''), isNull);
    expect(CloudflareGatewayEndpoint.parse('http://worker.example'), isNull);
    expect(
      CloudflareGatewayEndpoint.parse('https://key@worker.example'),
      isNull,
    );
    expect(
      CloudflareGatewayEndpoint.parse('https://worker.example/?token=value'),
      isNull,
    );
    expect(
      CloudflareGatewayEndpoint.parse('https://worker.example/generateQuest'),
      isNull,
    );
  });

  test('quest adapter posts only encoded safe context to Worker endpoint',
      () async {
    final recorder = _PostRecorder();
    final gateway = CloudflareQuestGateway(client: recorder.client);

    await gateway.generateQuest(await _questContext(), timeout: timeout);

    expect(recorder.urls, [Uri.parse('https://worker.example/generateQuest')]);
    expect(recorder.headers.single, {'Content-Type': 'application/json'});
    final request = jsonDecode(recorder.bodies.single) as Map<String, dynamic>;
    expect(
        request.keys,
        unorderedEquals([
          'generalizedLocationCell',
          'journeyStageId',
          'journeyProgress',
        ]));
    expect(request.containsKey('latitude'), isFalse);
    expect(request.containsKey('longitude'), isFalse);
    expect(request.containsKey('playerId'), isFalse);
    expect(request.containsKey('activity'), isFalse);
  });

  test('case adapter uses the same Worker base URL and safe request schema',
      () async {
    final recorder = _PostRecorder();
    final gateway = CloudflareCaseGateway(client: recorder.client);

    await gateway.generateMysteryCase(await _caseContext(), timeout: timeout);

    expect(recorder.urls, [
      Uri.parse('https://worker.example/generateMysteryCase'),
    ]);
    final request = jsonDecode(recorder.bodies.single) as Map<String, dynamic>;
    expect(
        request.keys,
        unorderedEquals([
          'generalizedLocationCell',
          'journeyStageId',
          'journeyProgress',
          'personalization',
        ]));
    expect(request.containsKey('latitude'), isFalse);
    expect(request.containsKey('longitude'), isFalse);
    expect(request.containsKey('playerId'), isFalse);
    expect(request.containsKey('caseId'), isFalse);
  });

  test('unconfigured gateway fails closed for existing controller fallback',
      () async {
    final gateway = CloudflareQuestGateway(
      client: CloudflareGatewayHttpClient(endpoint: null),
    );

    await expectLater(
      gateway.generateQuest(await _questContext(), timeout: timeout),
      throwsA(isA<StateError>()),
    );
  });
}

Future<QuestContext> _questContext() async => QuestContext(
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
      journeyStageId: 'delta',
      journeyProgress: 10,
    );

Future<CaseGenerationContext> _caseContext() async => CaseGenerationContext(
      questContext: await _questContext(),
      personalization: PersonalizationProfile(
        sourceCounts: {for (final source in CaseSource.values) source: 0},
        categoryCounts: const {'lost-souls': 0},
        difficulty: CaseDifficulty(1),
        resolvedCount: 0,
        abandonedCount: 0,
      ),
    );

class _PostRecorder {
  final List<Uri> urls = [];
  final List<Map<String, String>> headers = [];
  final List<String> bodies = [];

  late final CloudflareGatewayHttpClient client = CloudflareGatewayHttpClient(
    endpoint: CloudflareGatewayEndpoint.parse('https://worker.example'),
    post: (
      Uri url, {
      required Map<String, String> headers,
      required String body,
    }) async {
      urls.add(url);
      this.headers.add(headers);
      bodies.add(body);
      return http.Response('{"candidate":"untrusted"}', 200);
    },
  );
}
