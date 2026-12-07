
import 'dart:io';

import 'package:wmimo/app/extension/datetime.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/app_utils.dart';
import 'package:wmimo/app/utils/path_utils.dart';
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
}
