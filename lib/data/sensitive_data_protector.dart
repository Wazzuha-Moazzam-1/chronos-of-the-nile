import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'key_material.dart';

class EncryptedPayload {
  const EncryptedPayload({
    required this.cipherText,
    required this.nonce,
    required this.mac,
    required this.keyVersion,
  });

  final Uint8List cipherText;
  final Uint8List nonce;
  final Uint8List mac;
  final int keyVersion;
}

/// AES-GCM envelope for every record containing precise location or activity.
class SensitiveDataProtector {
  SensitiveDataProtector(this._keys, {AesGcm? algorithm})
      : _algorithm = algorithm ?? AesGcm.with256bits();

  final KeyMaterialProvider _keys;
  final AesGcm _algorithm;

  Future<EncryptedPayload> encryptJson(Map<String, Object?> value) async {
    final key = SecretKey(await _keys.loadOrCreateDatabaseKey());
    final box = await _algorithm.encrypt(
      utf8.encode(jsonEncode(value)),
      secretKey: key,
    );
    return EncryptedPayload(
      cipherText: Uint8List.fromList(box.cipherText),
      nonce: Uint8List.fromList(box.nonce),
      mac: Uint8List.fromList(box.mac.bytes),
      keyVersion: 1,
    );
  }

  Future<Map<String, Object?>> decryptJson(EncryptedPayload payload) async {
    if (payload.keyVersion != 1) {
      throw UnsupportedError('Unknown local-data key version.');
    }
    final key = SecretKey(await _keys.loadOrCreateDatabaseKey());
    final clearText = await _algorithm.decrypt(
      SecretBox(
        payload.cipherText,
        nonce: payload.nonce,
        mac: Mac(payload.mac),
      ),
      secretKey: key,
    );
    final decoded = jsonDecode(utf8.decode(clearText));
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('Protected record is not a JSON object.');
    }
    return decoded;
  }
}
