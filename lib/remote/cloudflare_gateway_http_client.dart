import 'dart:convert';

import 'package:http/http.dart' as http;

/// Parses the non-secret Worker base URL supplied through a Dart define.
/// Only HTTPS origin URLs without credentials, query data, or fragments are
/// accepted. An absent or invalid value leaves the remote boundary unavailable.
class CloudflareGatewayEndpoint {
  const CloudflareGatewayEndpoint._(this.baseUri);

  final Uri baseUri;

  static CloudflareGatewayEndpoint? fromDartDefine() =>
      parse(const String.fromEnvironment('ANUBIS_GATEWAY_BASE_URL'));

  static CloudflareGatewayEndpoint? parse(String value) {
    if (value.isEmpty) return null;
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        (uri.path.isNotEmpty && uri.path != '/')) {
      return null;
    }
    return CloudflareGatewayEndpoint._(uri.replace(path: ''));
  }

  Uri endpoint(String path) => baseUri.replace(path: path, query: null);
}

typedef CloudflareHttpPost = Future<http.Response> Function(
  Uri url, {
  required Map<String, String> headers,
  required String body,
});

/// Narrow HTTP transport that returns only JSON candidates from the Worker.
/// It never holds a provider credential and fails closed when unconfigured.
class CloudflareGatewayHttpClient {
  CloudflareGatewayHttpClient({
    required CloudflareGatewayEndpoint? endpoint,
    CloudflareHttpPost? post,
  })  : _endpoint = endpoint,
        _post = post ?? http.post;

  final CloudflareGatewayEndpoint? _endpoint;
  final CloudflareHttpPost _post;

  Future<Object?> postCandidate(
    String path,
    Map<String, Object> request, {
    required Duration timeout,
  }) async {
    final endpoint = _endpoint;
    if (endpoint == null) {
      throw StateError('Anubis gateway is not configured.');
    }
    final response = await _post(
      endpoint.endpoint(path),
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode(request),
    ).timeout(timeout);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError('Anubis gateway is unavailable.');
    }
    try {
      return jsonDecode(response.body);
    } on FormatException {
      throw StateError('Anubis gateway returned invalid content.');
    }
  }
}
