import 'dart:io';
import 'package:wmimo/app/utils/app_registry_utils.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/secure_storage_utils.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';

abstract final class Did {
  static final DateTime _startTime = DateTime.now();
  static String? _did;
  static bool _firstTime = false;
  static bool _persisted = false;
  static const String _fileName = 'wmimo_device_id';

  static bool get isPersisted => _persisted && (_did?.isNotEmpty ?? false);

  static Future<void> _init() async {
    _persisted = false;
    try {
      var deviceIdKey = _getDeviceIdKey();
      var did = _tryLoadFromPlatformSpecificLocation();

      if (did == null || did.isEmpty) {
        did = await SecureStorageUtils.read(deviceIdKey);
      }
      if (did == null || did.isEmpty) {
        did = await _readFileFallback();
      }

      if (did == null || did.isEmpty) {
        _firstTime = true;
        did = newUUID();
      }

      _did = did;
      _persisted = await _persistDid(did);
    } catch (e) {
      final fallback = await _readFileFallback();
      if (fallback != null && fallback.isNotEmpty) {
        _did = fallback;
        _persisted = true;
      } else {
        _did ??= newUUID();
        _persisted = false;
      }
    }
    if (_did == null || _did!.isEmpty) {
      _did = newUUID();
      _persisted = false;
    }
  }

  static Future<bool> _persistDid(String did) async {
    var persisted = false;
    _trySaveToPlatformSpecificLocation(did);
    if (Platform.isWindows) {
      final loaded = _tryLoadFromPlatformSpecificLocation();
      if (loaded == did) {
        persisted = true;
      }
    }

    final deviceIdKey = _getDeviceIdKey();
    await SecureStorageUtils.write(deviceIdKey, did);
    final readBack = await SecureStorageUtils.read(deviceIdKey);
    if (readBack == did) {
      persisted = true;
    }

    if (await _writeFileFallback(did)) {
      persisted = true;
    }
    return persisted;
  }

  static Future<String?> _readFileFallback() async {
    try {
      final file = File(await _fileFallbackPath());
      if (!await file.exists()) {
        return null;
      }
      final value = (await file.readAsString()).trim();
      return value.isEmpty ? null : value;
    } catch (_) {
      return null;
    }
  }

  static Future<bool> _writeFileFallback(String did) async {
    try {
      final filePath = await _fileFallbackPath();
      final file = File(filePath);
      await file.parent.create(recursive: true);
      await file.writeAsString(did, flush: true);
      final readBack = (await file.readAsString()).trim();
      return readBack == did;
    } catch (_) {
      return false;
    }
  }

  static Future<String> _fileFallbackPath() async {
    return path.join(await PathUtils.profileDir(), _fileName);
  }

  static String? _tryLoadFromPlatformSpecificLocation() {
    if (Platform.isWindows) {
      return AppRegistryUtils.getDid();
    }
    return null;
  }

  static void _trySaveToPlatformSpecificLocation(String did) {
    if (Platform.isWindows) {
      AppRegistryUtils.saveDid(did);
    }
  }

  static String _getDeviceIdKey() {
    if (Platform.isIOS) {
      return 'WmimoDevIdIOS';
    } else if (Platform.isMacOS) {
      return 'WmimoDevIdMacOS';
    }

    return 'WmimoDevId';
  }

  static Future<String> getDid() async {
    if (_did == null || _did!.isEmpty) {
      await _init();
    }
    return _did!;
  }

  static Future<bool> getFirstTime() async {
    if (_did == null || _did!.isEmpty) {
      await _init();
    }

    var hoursSinceStart = DateTime.now().difference(_startTime).inHours;
    if (hoursSinceStart > 24) {
      _firstTime = false;
    }

    return _firstTime;
  }

  static String newUUID() => const Uuid().v7().replaceAll(RegExp('[{}-]'), '');
}
