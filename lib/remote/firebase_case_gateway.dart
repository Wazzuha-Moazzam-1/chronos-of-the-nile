import 'package:cloud_functions/cloud_functions.dart';

import '../application/case_gateway_port.dart';
import '../domain/mystery_case.dart';

/// Invocation boundary used only to isolate Firebase callable traffic in tests.
typedef FirebaseCaseCallableInvoker = Future<Object?> Function({
  required String callableName,
  required Map<String, Object> request,
  required Duration timeout,
});

/// Firebase callable implementation of the narrow mystery-case boundary.
/// It sends only [CaseRequestEncoder]'s approved context fields.
class FirebaseCaseGateway implements CaseGatewayPort {
  FirebaseCaseGateway({
    FirebaseFunctions? functions,
    CaseRequestEncoder requestEncoder = const CaseRequestEncoder(),
    FirebaseCaseCallableInvoker? callableInvoker,
  })  : _functions = functions ??
            (callableInvoker == null ? FirebaseFunctions.instance : null),
        _requestEncoder = requestEncoder,
        _callableInvoker = callableInvoker;

  final FirebaseFunctions? _functions;
  final CaseRequestEncoder _requestEncoder;
  final FirebaseCaseCallableInvoker? _callableInvoker;

  /// Routes callable traffic to the local Functions emulator. Use `10.0.2.2`
  /// from an Android emulator and `localhost` from iOS simulators or desktop.
  static Future<FirebaseFunctions> useEmulator({
    required String host,
    int port = 5001,
  }) async {
    final functions = FirebaseFunctions.instance;
    functions.useFunctionsEmulator(host, port);
    return functions;
  }

  @override
  Future<Object?> generateMysteryCase(
    CaseGenerationContext context, {
    required Duration timeout,
  }) async {
    final request = _requestEncoder.encode(context);
    final testInvoker = _callableInvoker;
    if (testInvoker != null) {
      return testInvoker(
        callableName: 'generateMysteryCase',
        request: request,
        timeout: timeout,
      );
    }

    final callable = _functions!.httpsCallable(
      'generateMysteryCase',
      options: HttpsCallableOptions(timeout: timeout),
    );
    final result = await callable.call<Object?>(request);
    return result.data;
  }
}
