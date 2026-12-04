import 'package:cloud_functions/cloud_functions.dart';

import '../application/quest_gateway_port.dart';
import '../domain/quest_generation.dart';

/// Firebase callable implementation of the narrow quest-generation boundary.
/// It sends only [QuestRequestEncoder]'s approved context fields.
class FirebaseQuestGateway implements QuestGatewayPort {
  FirebaseQuestGateway({
    FirebaseFunctions? functions,
    QuestRequestEncoder requestEncoder = const QuestRequestEncoder(),
  })  : _functions = functions ?? FirebaseFunctions.instance,
        _requestEncoder = requestEncoder;

  final FirebaseFunctions _functions;
  final QuestRequestEncoder _requestEncoder;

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
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  }) async {
    final callable = _functions.httpsCallable(
      'generateQuest',
      options: HttpsCallableOptions(timeout: timeout),
    );
    final result =
        await callable.call<Object?>(_requestEncoder.encode(context));
    return result.data;
  }
}
