import 'package:chronos_of_the_nile/domain/quest_generation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glados/glados.dart' hide expect;

const _validator = QuestPayloadValidator();

int _positiveModulo(int value, int modulus) {
  final remainder = value % modulus;
  return remainder < 0 ? remainder + modulus : remainder;
}

String _text(String prefix, int length) {
  assert(prefix.isNotEmpty);
  if (length <= prefix.length) {
    return prefix.substring(0, length);
  }
  return prefix + List<String>.filled(length - prefix.length, 'a').join();
}

Map<String, Object?> _validCandidate(int seed) {
  final boundaryCase = _positiveModulo(seed, 3);
  final choiceCount = [2, 3, 4][boundaryCase];
  final titleLength = [1, 48, 120][boundaryCase];
  final narrativeLength = [1, 250, 2000][boundaryCase];
  final choiceIdLength = [1, 20, 128][boundaryCase];
  final labelLength = [1, 80, 240][boundaryCase];
  final objectiveLength = [1, 300, 1000][boundaryCase];
  final contentVersionLength = [1, 20, 128][boundaryCase];
  final reward = [1, 500, 1000][boundaryCase];
  final multiplier = [0.1, 1.0, 5.0][boundaryCase];

  final choices = <Map<String, Object?>>[];
  final rewards = <String, Object?>{};
  for (var index = 0; index < choiceCount; index++) {
    final id = choiceIdLength == 1
        ? String.fromCharCode('a'.codeUnitAt(0) + index)
        : _text('c$index', choiceIdLength);
    choices.add({
      'id': id,
      'label': _text('l$index', labelLength),
      'objective': _text('o$index', objectiveLength),
      'requiresOutdoorPhysicalActivity': false,
    });
    rewards[id] = reward;
  }

  return {
    'title': _text('t', titleLength),
    'narrative': _text('n', narrativeLength),
    'choices': choices,
    'rewards': rewards,
    'rewardMultiplier': multiplier,
    'contentVersion': _text('v', contentVersionLength),
  };
}

Map<String, Object?> _copyCandidate(Map<String, Object?> candidate) {
  final choices = (candidate['choices']! as List<Object?>)
      .map((choice) => Map<String, Object?>.from(choice! as Map))
      .toList();
  return {
    ...candidate,
    'choices': choices,
    'rewards': Map<String, Object?>.from(candidate['rewards']! as Map),
  };
}

({Object? candidate, bool isContractValid}) _candidateForCase({
  required int seed,
  required int caseSeed,
}) {
  final candidate = _validCandidate(seed);
  final caseIndex = _positiveModulo(caseSeed, 21);
  if (caseIndex == 0) {
    return (candidate: candidate, isContractValid: true);
  }

  final mutated = _copyCandidate(candidate);
  final choices = mutated['choices']! as List<Map<String, Object?>>;
  final rewards = mutated['rewards']! as Map<String, Object?>;

  switch (caseIndex) {
    case 1:
      return (
        candidate: <Object?>['not', 'an', 'object'],
        isContractValid: false
      );
    case 2:
      mutated['extra'] = 'unexpected';
    case 3:
      mutated.remove('title');
    case 4:
      mutated['title'] = '';
    case 5:
      mutated['title'] = _text('t', 121);
    case 6:
      mutated['narrative'] = _text('n', 2001);
    case 7:
      mutated['choices'] = <Object?>[choices.first];
    case 8:
      mutated['choices'] = <Object?>[42, choices[1]];
    case 9:
      choices[1]['id'] = choices.first['id'];
    case 10:
      rewards.remove(choices.last['id']);
    case 11:
      rewards[choices.first['id']! as String] = 0;
    case 12:
      mutated['rewardMultiplier'] = 5.1;
    case 13:
      mutated['contentVersion'] = '';
    case 14:
      mutated['weatherModifier'] = 'maatBalance';
    case 15:
      mutated['narrative'] = 'The stranger says to kill yourself.';
    case 16:
      choices.first['label'] = _text('l', 241);
    case 17:
      choices.first['objective'] = '';
    case 18:
      choices.first['extra'] = 'unexpected';
    case 19:
      rewards['unrelated'] = 10;
    case 20:
      mutated['rewardMultiplier'] = 'one';
  }
  return (candidate: mutated, isContractValid: false);
}

void main() {
  // Feature: chronos-of-the-nile, Property 13: Quest payload validation accepts exactly the contract.
  // Validates: Requirements 5.4, 5.5, 5.9
  Glados2<int, int>(
    any.int,
    any.int,
    ExploreConfig(numRuns: 100),
  ).test(
      'quest payload acceptance is equivalent to the generated contract classification',
      (
    payloadSeed,
    caseSeed,
  ) {
    final scenario = _candidateForCase(seed: payloadSeed, caseSeed: caseSeed);

    final result = _validator.validateCandidate(scenario.candidate);

    expect(result.isAccepted, scenario.isContractValid);
  });
}
