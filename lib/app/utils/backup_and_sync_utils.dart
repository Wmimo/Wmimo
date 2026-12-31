import 'dart:convert';
import 'dart:io';

import 'package:board_service/crypto.dart';
import 'package:wmimo/app/extension/datetime.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/app_utils.dart';
import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/stored_secret.dart';
import 'package:wmimo/app/utils/zip_utils.dart';
import 'package:path/path.dart' as path;
import 'package:tuple/tuple.dart';

class BackupAndSyncUtils {
  static String getZipExtension() => 'zip';

  static String getZipFileName() {
    final appName = AppUtils.getName();
    final appVersion = AppUtils.getBuildinVersion();
    var name =
        '${appName}_${appVersion}_${Platform.operatingSystem}_${DateTime.now().formatLikeFileNameTimestamp}.backup.${getZipExtension()}';
    name = name.replaceAll(' ', '');
    return name;
  }

  static Future<String> getZipFilePath() async {
    final dir = await PathUtils.cacheDir();
    return path.join(dir, getZipFileName());
  }

  static const String chainProxiesFileName = 'chain_proxies.json';

  static List<Tuple2<String, bool>> getZipFileNameList() {
    final profiles = ProfileManager.getProfiles();
    final profilePatchs = ProfilePatchManager.getProfilePatchs();
    var list = [
      Tuple2(PathUtils.serviceCoreSettingFileName(), false),
      Tuple2(PathUtils.settingFileName(), true),
      Tuple2(PathUtils.profilesFileName(), true),
      Tuple2(PathUtils.profilePatchsFileName(), false),
      Tuple2(PathUtils.diversionTemplateFileName(), false),
      Tuple2(PathUtils.providersConfigFileName(), false),
      Tuple2(PathUtils.boardSessionFileName(), false),
      const Tuple2(chainProxiesFileName, false),
    ];
    if (profiles.isNotEmpty) {
      list.add(Tuple2(PathUtils.profilesName(), true));
    }
    if (profilePatchs.isNotEmpty) {
      list.add(Tuple2(PathUtils.profilePatchsName(), false));
    }

    return list;
  }

  static List<String> getFileNamesFromList(List<Tuple2<String, bool>> list) {
    return list.map((tuple) => tuple.item1).toList();
  }

  static Set<String> allowedRootFileNames() => {
    PathUtils.serviceCoreSettingFileName().toLowerCase(),
    PathUtils.settingFileName().toLowerCase(),
    PathUtils.profilesFileName().toLowerCase(),
    PathUtils.profilePatchsFileName().toLowerCase(),
    PathUtils.diversionTemplateFileName().toLowerCase(),
    PathUtils.providersConfigFileName().toLowerCase(),
    PathUtils.boardSessionFileName().toLowerCase(),
    chainProxiesFileName.toLowerCase(),
  };

  static bool isAllowedArchiveEntry(String rawName) {
    var normalized = rawName.replaceAll('\\', '/').trim();
    while (normalized.startsWith('./')) {
      normalized = normalized.substring(2);
    }
    if (normalized.isEmpty ||
        normalized.contains('..') ||
        normalized.startsWith('/') ||
        normalized.contains(':')) {
      return false;
    }
    final parts = normalized.split('/');
    final allowedRoots = allowedRootFileNames();
    if (parts.length == 1) {
      return allowedRoots.contains(parts[0].toLowerCase());
    }
    if (parts.length == 2 && parts[1].isNotEmpty) {
      final dirLower = parts[0].toLowerCase();
      final fileLower = parts[1].toLowerCase();
      if (dirLower == PathUtils.profilesName().toLowerCase()) {
        return fileLower.endsWith('.yaml') || fileLower.endsWith('.yml');
      }
      if (dirLower == PathUtils.profilePatchsName().toLowerCase()) {
        return fileLower.endsWith('.yaml') ||
            fileLower.endsWith('.yml') ||
            fileLower.endsWith('.js');
      }
    }
    return false;
  }

  static Future<ReturnResultError?> validZip(String zipPath) async {
    final result = await ZipUtils.list(zipPath);
    if (result.error != null) {
      return result.error;
    }
    if (result.data!.isEmpty) {
      return ReturnResultError('backup zip file is empty');
    }

    final expectedFileNames = allowedRootFileNames();
    final actualFileNames = result.data!;
    for (final name in actualFileNames) {
      if (name.contains("..") ||
          name.startsWith("/") ||
          name.startsWith("\\") ||
          name.contains(":")) {
        return ReturnResultError('Insecure file path detected in backup: $name');
      }
    }
    final normalizedActual = actualFileNames
        .map((n) => n.split(RegExp(r'[\\/]')).first.toLowerCase())
        .toSet();
    final intersection = expectedFileNames.intersection(normalizedActual);

    if (intersection.isEmpty) {
      return ReturnResultError('backup zip file is not compatible');
    }
    for (final name in actualFileNames) {
      if (!isAllowedArchiveEntry(name)) {
        return ReturnResultError('Unsupported file in backup archive: $name');
      }
    }
    return null;
  }

  static List<String> restorableRootNames() => [
    PathUtils.serviceCoreSettingFileName(),
    PathUtils.settingFileName(),
    PathUtils.profilesFileName(),
    PathUtils.profilePatchsFileName(),
    PathUtils.diversionTemplateFileName(),
    PathUtils.providersConfigFileName(),
    PathUtils.boardSessionFileName(),
    chainProxiesFileName,
    PathUtils.profilesName(),
    PathUtils.profilePatchsName(),
  ];

  /// Replaces live restorable config with a fully extracted staging tree.
  /// Live files stay intact until staging is complete; a failed replace rolls
  /// back from the snapshot taken just before the swap.
  static Future<ReturnResultError?> applyStagedRestore({
    required String stagingDir,
    required String profileDir,
  }) async {
    final stagedNames = await _existingRestorableNames(stagingDir);
    if (stagedNames.isEmpty) {
      return ReturnResultError('staged backup is empty');
    }

    final rollbackDir = path.join(
      path.dirname(stagingDir),
      'restore_rollback_${DateTime.now().microsecondsSinceEpoch}',
    );
    try {
      await Directory(rollbackDir).create(recursive: true);
      await _copyRestorableEntries(profileDir, rollbackDir);
      try {
        await _replaceLiveFromStaging(
          stagingDir: stagingDir,
          profileDir: profileDir,
          stagedNames: stagedNames,
        );
      } catch (err) {
        await _wipeRestorableEntries(profileDir);
        await _copyRestorableEntries(rollbackDir, profileDir);
        return ReturnResultError('restore replace failed: $err');
      }
      return null;
    } catch (err) {
      return ReturnResultError(err.toString());
    } finally {
      await FileUtils.deletePath(rollbackDir, recursive: true);
    }
  }

  static Future<List<String>> _existingRestorableNames(String dir) async {
    final names = <String>[];
    for (final name in restorableRootNames()) {
      final filePath = path.join(dir, name);
      if (await File(filePath).exists() || await Directory(filePath).exists()) {
        names.add(name);
      }
    }
    return names;
  }

  static Future<void> _copyRestorableEntries(String fromDir, String toDir) async {
    for (final name in restorableRootNames()) {
      final src = path.join(fromDir, name);
      if (await File(src).exists() || await Directory(src).exists()) {
        await _copyPath(src, path.join(toDir, name));
      }
    }
  }

  static Future<void> _wipeRestorableEntries(String dir) async {
    for (final name in restorableRootNames()) {
      await FileUtils.deletePath(path.join(dir, name), recursive: true);
    }
  }

  static Future<void> _replaceLiveFromStaging({
    required String stagingDir,
    required String profileDir,
    required List<String> stagedNames,
  }) async {
    // Drop leftover profiles/patches so a restore cannot keep configs that
    // were absent from the backup archive.
    await FileUtils.deletePath(
      path.join(profileDir, PathUtils.profilesName()),
      recursive: true,
    );
    await FileUtils.deletePath(
      path.join(profileDir, PathUtils.profilePatchsName()),
      recursive: true,
    );
    await FileUtils.deletePath(path.join(profileDir, PathUtils.profilesFileName()));
    await FileUtils.deletePath(
      path.join(profileDir, PathUtils.profilePatchsFileName()),
    );

    for (final name in stagedNames) {
      final dest = path.join(profileDir, name);
      await FileUtils.deletePath(dest, recursive: true);
      await _copyPath(path.join(stagingDir, name), dest);
    }
  }

  static Future<void> _copyPath(String src, String dest) async {
    final type = await FileSystemEntity.type(src, followLinks: false);
    if (type == FileSystemEntityType.directory) {
      await Directory(dest).create(recursive: true);
      await for (final entity in Directory(src).list(recursive: true, followLinks: false)) {
        final relative = path.relative(entity.path, from: src);
        final target = path.join(dest, relative);
        if (entity is Directory) {
          await Directory(target).create(recursive: true);
        } else if (entity is File) {
          await Directory(path.dirname(target)).create(recursive: true);
          await entity.copy(target);
        }
      }
      return;
    }
    if (type == FileSystemEntityType.file) {
      await Directory(path.dirname(dest)).create(recursive: true);
      await File(src).copy(dest);
    }
  }

  /// Rewrites device-bound secrets into the portable legacy key so a backup
  /// restored on another install can still decrypt WebDAV / profile passwords.
  static Future<String> materializePortableBackupFile(
    String filePath,
    String stagingDir,
  ) async {
    final name = path.basename(filePath).toLowerCase();
    if (name == PathUtils.profilesName() ||
        name == PathUtils.profilePatchsName()) {
      return _materializePortableProfileDir(filePath, stagingDir);
    }
    if (name != PathUtils.settingFileName() &&
        name != PathUtils.profilesFileName() &&
        name != PathUtils.serviceCoreSettingFileName() &&
        name != PathUtils.profilePatchsFileName()) {
      return filePath;
    }
    final source = File(filePath);
    if (!await source.exists()) {
      return filePath;
    }
    final decoded = jsonDecode(await source.readAsString());
    if (decoded is! Map) {
      return filePath;
    }
    final map = Map<String, dynamic>.from(decoded);
    if (name == PathUtils.settingFileName()) {
      _reencryptSettingSecrets(map);
    } else if (name == PathUtils.serviceCoreSettingFileName()) {
      _reencryptClashSecret(map);
    } else {
      _reencryptProfileSecrets(map);
    }
    await Directory(stagingDir).create(recursive: true);
    final staged = path.join(stagingDir, path.basename(filePath));
    await File(staged).writeAsString(
      const JsonEncoder.withIndent('  ').convert(map),
      flush: true,
    );
    return staged;
  }

  static void _reencryptSettingSecrets(Map<String, dynamic> map) {
    final webdav = map['webdav'];
    if (webdav is! Map) {
      return;
    }
    final webdavMap = Map<String, dynamic>.from(webdav);
    final password = webdavMap['password']?.toString() ?? '';
    if (password.isEmpty) {
      return;
    }
    webdavMap['password'] = _portableSecret(password);
    map['webdav'] = webdavMap;
  }

  static void _reencryptProfileSecrets(Map<String, dynamic> map) {
    final profiles = map['profiles'];
    if (profiles is! List) {
      return;
    }
    map['profiles'] = profiles.map((item) {
      if (item is! Map) {
        return item;
      }
      final profile = Map<String, dynamic>.from(item);
      final password = profile['decrypt_password']?.toString() ?? '';
      if (password.isNotEmpty) {
        profile['decrypt_password'] = _portableSecret(password);
      }
      final url = profile['url']?.toString() ?? '';
      if (url.isNotEmpty) {
        profile['url'] = _portableSecret(url);
      }
      return profile;
    }).toList();
  }

  static void _reencryptClashSecret(Map<String, dynamic> map) {
    final secret = map['secret']?.toString() ?? '';
    if (secret.isEmpty) {
      return;
    }
    map['secret'] = _portableSecret(secret);
  }

  static Future<String> _materializePortableProfileDir(
    String dirPath,
    String stagingDir,
  ) async {
    final source = Directory(dirPath);
    if (!await source.exists()) {
      return dirPath;
    }
    final staged = path.join(stagingDir, path.basename(dirPath));
    await Directory(staged).create(recursive: true);
    await for (final entity in source.list(followLinks: false)) {
      if (entity is! File) {
        continue;
      }
      final dest = path.join(staged, path.basename(entity.path));
      final lower = entity.path.toLowerCase();
      if (lower.endsWith('.yaml') ||
          lower.endsWith('.yml') ||
          lower.endsWith('.js')) {
        final content = await entity.readAsString();
        await File(dest).writeAsString(
          _rewriteUrlCommentPortable(content),
          flush: true,
        );
      } else {
        await entity.copy(dest);
      }
    }
    return staged;
  }

  static String _rewriteUrlCommentPortable(String content) {
    final lines = content.split('\n');
    for (var i = lines.length - 1; i >= 0; i--) {
      final line = lines[i].replaceAll('\r', '');
      if (!line.startsWith(StoredSecret.urlComment)) {
        continue;
      }
      final raw = line.substring(StoredSecret.urlComment.length).trim();
      if (raw.isEmpty) {
        break;
      }
      lines[i] = '${StoredSecret.urlComment}${_portableSecret(raw)}';
      break;
    }
    return lines.join('\n');
  }

  static String _portableSecret(String ciphertext) {
    final plain = Crypto.decrypt(ciphertext);
    if (plain.isEmpty) {
      throw StateError('Unable to decrypt backup secret for portable export');
    }
    return Crypto.encryptPortable(plain);
  }
}
