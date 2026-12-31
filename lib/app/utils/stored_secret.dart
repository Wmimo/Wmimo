import 'dart:io';

import 'package:board_service/crypto.dart';

/// Encrypts and decrypts secrets that are persisted in local config files.
abstract final class StoredSecret {
  static const String urlComment = '#url:';

  static bool isEncrypted(String value) =>
      value.startsWith('WMIMO_ENC_V2:') || value.startsWith('WMIMO_ENC_V1:');

  static String encrypt(String plaintext) {
    if (plaintext.isEmpty) {
      return '';
    }
    return Crypto.encrypt(plaintext);
  }

  static String decrypt(String stored) {
    if (stored.isEmpty) {
      return '';
    }
    return Crypto.decrypt(stored);
  }

  static String encodeUrlComment(String url) {
    if (url.isEmpty) {
      return urlComment;
    }
    return '$urlComment${encrypt(url)}';
  }

  static String decodeUrlCommentValue(String raw) => decrypt(raw.trim());

  static Future<void> rewriteUrlCommentFile(String filePath, String url) async {
    if (url.isEmpty) {
      return;
    }
    final file = File(filePath);
    if (!await file.exists()) {
      return;
    }
    final content = await file.readAsString();
    final lines = content.split('\n');
    var replaced = false;
    for (var i = lines.length - 1; i >= 0; i--) {
      final line = lines[i].replaceAll('\r', '');
      if (!line.startsWith(urlComment)) {
        continue;
      }
      lines[i] = encodeUrlComment(url);
      replaced = true;
      break;
    }
    if (!replaced) {
      if (lines.isNotEmpty && lines.last.isEmpty) {
        lines[lines.length - 1] = encodeUrlComment(url);
        lines.add('');
      } else {
        lines.add(encodeUrlComment(url));
      }
    }
    await file.writeAsString(lines.join('\n'), flush: true);
  }
}
