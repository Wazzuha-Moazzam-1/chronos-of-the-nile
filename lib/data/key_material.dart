import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract interface class KeyMaterialProvider {
  Future<Uint8List> loadOrCreateDatabaseKey();
}

/// Stores the AES-256 key in the platform keystore/keychain, never in Isar.
class SecureStorageKeyMaterialProvider implements KeyMaterialProvider {
  SecureStorageKeyMaterialProvider({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  static const _keyName = 'chronos.local-data.aes-gcm.v1';
  final FlutterSecureStorage _storage;

  @override
  Future<Uint8List> loadOrCreateDatabaseKey() async {
    final existing = await _storage.read(key: _keyName);
    if (existing != null) {
      final bytes = base64Url.decode(existing);
      if (bytes.length != 32) {
        throw StateError('Stored local-data key has an invalid length.');
      }
      return Uint8List.fromList(bytes);
    }

    final random = Uint8List(32);
    final source = Random.secure();
    for (var index = 0; index < random.length; index++) {
      random[index] = source.nextInt(256);
    }
    // flutter_secure_storage keeps this value in the OS keystore/keychain.
    await _storage.write(key: _keyName, value: base64UrlEncode(random));
    return random;
  }
}
