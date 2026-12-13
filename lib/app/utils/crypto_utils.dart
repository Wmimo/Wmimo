import 'dart:io';
import 'dart:isolate';

import 'package:convert/convert.dart';
import 'package:crypto/crypto.dart';

abstract final class CryptoUtils {
  /// Calculates the SHA256 hash of a file on a background isolate so large
  /// installer binaries never block the UI thread.
  /// Returns the hash value as a hexadecimal string, or null if the file does
  /// not exist or cannot be read.
  static Future<String?> getFileSha256(String path) async {
    if (path.isEmpty || !await File(path).exists()) {
      return null;
    }

    try {
      return await Isolate.run(() => _computeFileSha256(path));
    } catch (_) {
      return null;
    }
  }

  static Future<String?> _computeFileSha256(String path) async {
    final file = File(path);
    if (!await file.exists()) {
      return null;
    }

    try {
      final output = AccumulatorSink<Digest>();
      final input = sha256.startChunkedConversion(output);

      await for (final chunk in file.openRead()) {
        input.add(chunk);
      }

      input.close();
      return output.events.single.toString();
    } catch (_) {
      return null;
    }
  }
}
