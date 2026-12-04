import '../domain/mystery_case.dart';

/// Remote boundary for mystery-case generation.
///
/// Implementations return only an untrusted candidate. They do not validate it
/// and never mutate locally persisted game state.
abstract interface class CaseGatewayPort {
  Future<Object?> generateMysteryCase(
    CaseGenerationContext context, {
    required Duration timeout,
  });
}
