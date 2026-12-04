import '../domain/quest_generation.dart';

/// Remote boundary for quest generation. Implementations return only the
/// gateway's candidate object and never mutate local game state.
abstract interface class QuestGatewayPort {
  Future<Object?> generateQuest(
    QuestContext context, {
    required Duration timeout,
  });
}
