import '../application/case_gateway_port.dart';
import '../domain/mystery_case.dart';
import 'cloudflare_gateway_http_client.dart';

/// Cloudflare Worker implementation of the safe mystery-case boundary.
class CloudflareCaseGateway implements CaseGatewayPort {
  CloudflareCaseGateway({
    CloudflareGatewayHttpClient? client,
    CaseRequestEncoder requestEncoder = const CaseRequestEncoder(),
  })  : _client = client ??
            CloudflareGatewayHttpClient(
              endpoint: CloudflareGatewayEndpoint.fromDartDefine(),
            ),
        _requestEncoder = requestEncoder;

  final CloudflareGatewayHttpClient _client;
  final CaseRequestEncoder _requestEncoder;

  @override
  Future<Object?> generateMysteryCase(
    CaseGenerationContext context, {
    required Duration timeout,
  }) =>
      _client.postCandidate(
        '/generateMysteryCase',
        _requestEncoder.encode(context),
        timeout: timeout,
      );
}
