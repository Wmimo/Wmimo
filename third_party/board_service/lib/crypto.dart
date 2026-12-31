import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto_pkg;
import 'package:encrypt/encrypt.dart' as enc;

class Crypto {
  static const String _kPrefixV1 = "WMIMO_ENC_V1:";
  static const String _kPrefixV2 = "WMIMO_ENC_V2:";
  static const String _kDefaultSalt = "wmimo_board_session_key_v1";
  static const String legacyDefaultKey = _kDefaultSalt;
  static String _configuredDefaultKey = _kDefaultSalt;
  static final Random _secureRandom = Random.secure();
  static bool _legacyDecryptUsed = false;

  static void setDefaultKey(String key) {
    final trimmed = key.trim();
    if (trimmed.isNotEmpty) {
      _configuredDefaultKey = trimmed;
    }
  }

  static bool takeLegacyDecryptUsed() {
    final used = _legacyDecryptUsed;
    _legacyDecryptUsed = false;
    return used;
  }

  static String encryptPortable(String plaintext) {
    return encryptWithKey(plaintext, _kDefaultSalt);
  }

  static String encryptWithKey(String plaintext, String keyStr) {
    if (plaintext.isEmpty) return "";
    final aesKey = _deriveAesKeyV2(keyStr);
    final ivBytes = Uint8List.fromList(
      List<int>.generate(12, (_) => _secureRandom.nextInt(256)),
    );
    final iv = enc.IV(ivBytes);
    final cipher = enc.AES(aesKey, mode: enc.AESMode.gcm);
    final encrypted = cipher.encrypt(
      Uint8List.fromList(utf8.encode(plaintext)),
      iv: iv,
    );
    final combined = Uint8List(ivBytes.length + encrypted.bytes.length);
    combined.setRange(0, ivBytes.length, ivBytes);
    combined.setRange(ivBytes.length, combined.length, encrypted.bytes);
    return "$_kPrefixV2${base64Url.encode(combined)}";
  }

  static String decryptWithKey(String ciphertext, String keyStr) {
    if (ciphertext.isEmpty) return "";
    if (ciphertext.startsWith(_kPrefixV2)) {
      return _decryptV2(ciphertext, keyStr);
    }
    if (!ciphertext.startsWith(_kPrefixV1)) {
      return ciphertext;
    }
    return _decryptV1(ciphertext, keyStr);
  }

  static List<int> _deriveKeyBytesV1(String keyStr) {
    final effective = keyStr.isNotEmpty ? "$keyStr:$_kDefaultSalt" : _kDefaultSalt;
    final raw = utf8.encode(effective);
    final key = Uint8List(32);
    int acc = 0x5A827999;
    for (int i = 0; i < 32; i++) {
      final b = raw[i % raw.length];
      acc = ((acc ^ b) * 0x01000193) & 0xFFFFFFFF;
      key[i] = (acc ^ (acc >> 8) ^ (i * 31)) & 0xFF;
    }
    return key;
  }

  static enc.Key _deriveAesKeyV2(String keyStr) {
    final effective = keyStr.isNotEmpty ? "$keyStr:$_kDefaultSalt" : _kDefaultSalt;
    final digest = crypto_pkg.sha256.convert(utf8.encode(effective));
    return enc.Key(Uint8List.fromList(digest.bytes));
  }

  static String encrypt(dynamic p1, [dynamic p2]) {
    final String plaintext = (p2 != null ? p2 : p1)?.toString() ?? "";
    if (plaintext.isEmpty) return "";
    if (plaintext.startsWith(_kPrefixV2)) return plaintext;
    final String keyStr =
        (p2 != null ? p1 : _configuredDefaultKey)?.toString() ??
            _configuredDefaultKey;
    final String plainToEncrypt =
        plaintext.startsWith(_kPrefixV1) ? decrypt(p1, p2) : plaintext;
    return encryptWithKey(plainToEncrypt, keyStr);
  }

  static String decrypt(dynamic p1, [dynamic p2]) {
    final String ciphertext = (p2 != null ? p2 : p1)?.toString() ?? "";
    if (ciphertext.isEmpty) return "";
    final bool usingDefaultKey = p2 == null;
    final String keyStr =
        (p2 != null ? p1 : _configuredDefaultKey)?.toString() ??
            _configuredDefaultKey;
    if (ciphertext.startsWith(_kPrefixV2) || ciphertext.startsWith(_kPrefixV1)) {
      final primary = decryptWithKey(ciphertext, keyStr);
      if (primary.isNotEmpty) {
        return primary;
      }
      if (usingDefaultKey && keyStr != _kDefaultSalt) {
        final legacy = decryptWithKey(ciphertext, _kDefaultSalt);
        if (legacy.isNotEmpty) {
          _legacyDecryptUsed = true;
          return legacy;
        }
      }
      return "";
    }
    // Backward compatibility for legacy unencrypted session strings
    return ciphertext;
  }

  static String _decryptV2(String ciphertext, String keyStr) {
    try {
      final encoded = ciphertext.substring(_kPrefixV2.length);
      final combined = base64Url.decode(encoded);
      if (combined.length < 28) {
        return "";
      }
      final ivBytes = Uint8List.sublistView(combined, 0, 12);
      final cipherBytes = Uint8List.sublistView(combined, 12);
      final aesKey = _deriveAesKeyV2(keyStr);
      final cipher = enc.AES(aesKey, mode: enc.AESMode.gcm);
      final plainBytes = cipher.decrypt(
        enc.Encrypted(cipherBytes),
        iv: enc.IV(ivBytes),
      );
      return utf8.decode(plainBytes);
    } catch (_) {
      return "";
    }
  }

  static String _decryptV1(String ciphertext, String keyStr) {
    try {
      final encoded = ciphertext.substring(_kPrefixV1.length);
      final key = _deriveKeyBytesV1(keyStr.isNotEmpty ? keyStr : _kDefaultSalt);
      final input = base64Url.decode(encoded);
      final out = Uint8List(input.length);
      for (int i = 0; i < input.length; i++) {
        final k = key[i % key.length] ^ ((i * 17 + 0x3D) & 0xFF);
        out[i] = (input[i] ^ k) & 0xFF;
      }
      return utf8.decode(out);
    } catch (_) {
      return ciphertext;
    }
  }
}
