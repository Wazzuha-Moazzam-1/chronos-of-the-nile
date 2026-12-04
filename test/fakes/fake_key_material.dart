import 'dart:typed_data';

import 'package:chronos_of_the_nile/data/key_material.dart';

class FakeKeyMaterialProvider implements KeyMaterialProvider {
  FakeKeyMaterialProvider([List<int>? key])
      : _key = Uint8List.fromList(key ?? List<int>.filled(32, 7));

  final Uint8List _key;

  @override
  Future<Uint8List> loadOrCreateDatabaseKey() async => Uint8List.fromList(_key);
}
