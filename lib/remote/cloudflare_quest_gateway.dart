import '../application/quest_gateway_port.dart';
import '../domain/quest_generation.dart';
import 'cloudflare_gateway_http_client.dart';

/// Cloudflare Worker implementation of the safe quest-generation boundary.
class CloudflareQuestGateway implements QuestGatewayPort {
  CloudflareQuestGateway({
    CloudflareGatewayHttpClient? client,
    QuestRequestEncoder requestEncoder = const QuestRequestEncoder(),
  })  : _client = client ??
            CloudflareGatewayHttpClient(
              endpoint: CloudflareGatewayEndpoint.fromDartDefine(),
            ),
        _requestEncoder = requestEncoder;

  final CloudflareGatewayHttpClient _client;
  final QuestRequestEncoder _requestEncoder;

  @override
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) =>
      _client.postCandidate(
        '/generateQuest',
        _requestEncoder.encode(context),
        timeout: timeout,
      );
}
