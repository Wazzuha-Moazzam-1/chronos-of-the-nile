import 'package:chronos_of_the_nile/data/sensitive_data_protector.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_key_material.dart';

void main() {
  test('encrypting a sensitive record does not retain readable JSON', () async {
    final protector = SensitiveDataProtector(FakeKeyMaterialProvider());
    const record = {
      'latitude': 30.0444,
      'longitude': 31.2357,
      'steps': 500,
    };

    final encrypted = await protector.encryptJson(record);

    expect(String.fromCharCodes(encrypted.cipherText),
        isNot(contains('latitude')));
    expect(await protector.decryptJson(encrypted), record);
  });

  test('a different local key cannot decrypt a protected record', () async {
    final encrypted = await SensitiveDataProtector(FakeKeyMaterialProvider())
        .encryptJson(const {'steps': 1});
    final wrongKeyProtector = SensitiveDataProtector(
      FakeKeyMaterialProvider(List<int>.filled(32, 8)),
    );

    await expectLater(
        wrongKeyProtector.decryptJson(encrypted), throwsA(isA<Object>()));
  });
}
