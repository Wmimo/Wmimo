// ignore_for_file: unused_catch_stack

import 'dart:io';

import 'package:wmimo/app/clash/clash_config.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/chain_proxy_manager.dart';
import 'package:wmimo/app/modules/clash_setting_manager.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';
import 'package:wmimo/app/modules/diversion_template_manager.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/backup_and_sync_utils.dart';
import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/http_utils.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/zip_utils.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';

class BackupHelper {
  static Future<ReturnResultError?> backupToZip(
    BuildContext context,
    String zipPath,
  ) async {
    var dir = await PathUtils.profileDir();
    var fileList = BackupAndSyncUtils.getZipFileNameList();
    List<String> zipFileList = [];
    final stagingDir = path.join(
      await PathUtils.cacheDir(),
      'backup_portable_${DateTime.now().microsecondsSinceEpoch}',
    );
    try {
      for (var file in fileList) {
        var filePath = path.join(dir, file.item1);
        final d = Directory(filePath);
        final f = File(filePath);
        bool fexist = await f.exists();
        bool dexist = await d.exists() && (await d.list().length > 0);
        if (!fexist && !dexist) {
          if (!file.item2) {
            continue;
          }
          if (!context.mounted) {
            return ReturnResultError("$filePath not exist");
          }
          final tcontext = Translations.of(context);
          return ReturnResultError(tcontext.meta.fileNotExist(p: filePath));
        }
        zipFileList.add(
          await BackupAndSyncUtils.materializePortableBackupFile(
            filePath,
            stagingDir,
          ),
        );
      }
      if (zipFileList.isEmpty) {
        return ReturnResultError('No configuration files found to backup');
      }
      var error = await ZipUtils.zip(zipFileList, zipPath);
      return error;
    } catch (err) {
      return ReturnResultError(err.toString());
    } finally {
      await FileUtils.deletePath(stagingDir, recursive: true);
    }
  }

  static Future<ReturnResultError?> reloadFromZip(String zipPath) async {
    var result = await BackupAndSyncUtils.validZip(zipPath);
    if (result != null) {
      return result;
    }

    // Extract fully into staging first. Live config is replaced only after
    // the archive is known to unpack, and a failed swap rolls back.
    final cacheRoot = await PathUtils.cacheDir();
    final stagingDir = path.join(
      cacheRoot,
      'restore_stage_${DateTime.now().microsecondsSinceEpoch}',
    );
    try {
      await Directory(stagingDir).create(recursive: true);
      final stageError = await ZipUtils.unzip(zipPath, stagingDir);
      if (stageError != null) {
        return stageError;
      }

      // Snapshot local Android per-app proxy settings before overwriting so
      // cross-device backups (e.g. from PC/iOS where perApp is empty) don't wipe it.
      RawExtensionTunPerApp? previousAndroidPerApp;
      if (Platform.isAndroid) {
        final cur = ClashSettingManager.getConfig().Extension?.Tun.perApp;
        if (cur != null &&
            (cur.Enable == true ||
                (cur.PackageIds != null && cur.PackageIds!.isNotEmpty))) {
          previousAndroidPerApp = RawExtensionTunPerApp.by(
            Enable: cur.Enable,
            WhiteList: cur.WhiteList,
            PackageIds: cur.PackageIds != null
                ? List<String>.from(cur.PackageIds!)
                : null,
          );
        }
      }

      await VPNService.stop();
      var dir = await PathUtils.profileDir();
      final applyError = await BackupAndSyncUtils.applyStagedRestore(
        stagingDir: stagingDir,
        profileDir: dir,
      );
      if (applyError != null) {
        return applyError;
      }

      // Remove stale .bak/.tmp fallback files after a successful swap so
      // reload() never accidentally falls back to pre-restore snapshots.
      final settingPath = await PathUtils.settingFilePath();
      final coreSettingPath = await PathUtils.serviceCoreSettingFilePath();
      final profilesConfigPath = await PathUtils.profilesConfigFilePath();
      for (final stale in [
        '$settingPath.bak',
        '$settingPath.tmp',
        '$coreSettingPath.bak',
        '$coreSettingPath.tmp',
        '$profilesConfigPath.bak',
        '$profilesConfigPath.tmp',
      ]) {
        await FileUtils.deletePath(stale);
      }

      await SettingManager.reload();
      await SettingManager.parseConfig();
      await ClashSettingManager.reload();

      if (Platform.isAndroid && previousAndroidPerApp != null) {
        final restored = ClashSettingManager.getConfig().Extension?.Tun.perApp;
        final restoredEmpty = restored == null ||
            (restored.Enable != true &&
                (restored.PackageIds == null || restored.PackageIds!.isEmpty));
        if (restoredEmpty && ClashSettingManager.getConfig().Extension != null) {
          ClashSettingManager.getConfig().Extension!.Tun.perApp =
              previousAndroidPerApp;
        }
      }

      // Re-persist both configs atomically so `.bak` snapshots stay in sync
      // with the restored files and survive abrupt exit/reboot.
      await SettingManager.save();
      await ClashSettingManager.save();

      await ProfileManager.reload();
      await ProfilePatchManager.reload();
      await DiversionTemplateManager.reload();
      await ChainProxyManager.load();

      SettingManager.notifyTvModeChanged();
      SettingManager.notifySideBySideLayoutChanged();
      SettingManager.notifyHomeCardsChanged();
      SettingManager.notifyAnimationsChanged();
      return null;
    } finally {
      await FileUtils.deletePath(stagingDir, recursive: true);
    }
  }

  static Future<ReturnResultError?> restoreBackupFromUrl(
    BuildContext context,
    String url,
  ) async {
    Uri? downloadUri = Uri.tryParse(url);
    if (downloadUri == null) {
      return ReturnResultError("invalid URL: $url");
    }
    final isLoopback = downloadUri.host == '127.0.0.1' ||
        downloadUri.host == 'localhost' ||
        downloadUri.host == '::1';
    if (!downloadUri.isScheme('https') &&
        !(downloadUri.isScheme('http') && isLoopback)) {
      return ReturnResultError("Only HTTPS backup URLs are allowed: $url");
    }
    if (!context.mounted) {
      return null;
    }
    final tcontext = Translations.of(context);
    bool? ok = await DialogUtils.showConfirmDialog(
      context,
      tcontext.meta.rewriteConfirm,
    );
    if (ok != true) {
      return null;
    }
    if (!context.mounted) {
      return null;
    }
    DialogUtils.showLoadingDialog(context, text: "");
    bool loadingDialogOpen = true;
    void closeLoadingDialog() {
      if (loadingDialogOpen && context.mounted) {
        loadingDialogOpen = false;
        Navigator.of(context, rootNavigator: true).pop();
      }
    }

    String? filePath;
    try {
      String dir = await PathUtils.cacheDir();
      filePath = path.join(dir, BackupAndSyncUtils.getZipFileName());
      var result = await HttpUtils.httpDownload(
        downloadUri,
        filePath,
        null,
        null,
        false,
        const Duration(seconds: 30),
      );

      if (!context.mounted) {
        return null;
      }
      closeLoadingDialog();
      if (result.error != null) {
        DialogUtils.showAlertDialog(
          context,
          result.error!.message,
          showCopy: true,
          showFAQ: true,
          withVersion: true,
        );
        return ReturnResultError(result.error!.message);
      }
      await backupRestoreFromZip(context, filePath);
      return null;
    } finally {
      closeLoadingDialog();
      if (filePath != null) {
        await FileUtils.deletePath(filePath);
      }
    }
  }

  static Future<void> backupRestoreFromZip(
    BuildContext context,
    String zipPath,
  ) async {
    if (!context.mounted) {
      return;
    }
    final tcontext = Translations.of(context);

    ReturnResultError? error;
    try {
      error = await reloadFromZip(zipPath);
    } catch (err) {
      error = ReturnResultError(err.toString());
    }
    if (!context.mounted) {
      return;
    }
    if (error != null) {
      DialogUtils.showAlertDialog(
        context,
        error.message,
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
    } else {
      try {
        final ui = SettingManager.getConfig().ui;
        final themes = Provider.of<Themes>(context, listen: false);
        themes.setAccentColor(ui.accentColor, false);
        themes.setLayoutMode(ui.layoutMode, false);
        themes.setTheme(ui.theme, true);
      } catch (_) {}
      DialogUtils.showAlertDialog(context, tcontext.meta.importSuccess);
    }
  }
}
