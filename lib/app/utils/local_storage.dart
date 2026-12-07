import 'dart:convert';
import 'dart:io';

import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/path_utils.dart';

abstract final class LocalStorage {
  static bool _loaded = false;
  static Map<String, dynamic> _storage = {};

  static Future<String?> read(String key) async {
    if (_loaded == false) {
      await _load();
    }
    final value = _storage[key];
    return value?.toString();
  }

  static Future<void> write(String key, dynamic value) async {
    if (_loaded == false) {
      await _load();
    }
    _storage[key] = value;
    await _save();
  }

  static Future<void> _load() async {
    String filePath = await PathUtils.storageFilePath();
    var file = File(filePath);
    try {
      if (await file.exists()) {
        String content = await file.readAsString();
        if (content.isNotEmpty) {
          final decoded = jsonDecode(content);
          if (decoded is Map<String, dynamic>) {
            _storage = decoded;
          }
        }
      }
    } catch (err) {
      Log.w("LocalStorage.load exception ${err.toString()}");
    } finally {
      _loaded = true;
    }
  }

  static Future<void> _save() async {
    String filePath = await PathUtils.storageFilePath();
    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    String content = encoder.convert(_storage);
    final tmpFile = File('$filePath.tmp');
    await tmpFile.writeAsString(content, flush: true);
    try {
      await tmpFile.rename(filePath);
    } catch (_) {
      await File(filePath).writeAsString(content, flush: true);
      await FileUtils.deleteFile(tmpFile);
    }
    if (!await FileUtils.validJsonFile(filePath)) {
      await File(filePath).writeAsString(content, flush: true);
    }
  }
}
