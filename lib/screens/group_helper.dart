// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:wmimo/app/clash/clash_config.dart';
import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/auto_update_manager.dart';
import 'package:wmimo/app/modules/board_provider_manager.dart';
import 'package:wmimo/app/modules/board_provider_notice_manager.dart';
import 'package:wmimo/app/modules/board_session_persistent_manager.dart'
    show BoardSession;
import 'package:wmimo/app/modules/clash_setting_manager.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';
import 'package:wmimo/app/modules/remote_config_manager.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/app_utils.dart';
import 'package:wmimo/app/utils/backup_and_sync_utils.dart';
import 'package:wmimo/app/utils/desktop_autostart_manager.dart';
import 'package:wmimo/app/utils/device_utils.dart';
import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/network_utils.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/platform_utils.dart';
import 'package:wmimo/app/utils/url_launcher_utils.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/backup_and_sync_icloud_screen.dart';
import 'package:wmimo/screens/backup_and_sync_webdav_screen.dart';
import 'package:wmimo/screens/backup_helper.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/dns_settings_screen.dart';
import 'package:wmimo/screens/file_view_screen.dart';
import 'package:wmimo/screens/geo_assets_screen.dart';
import 'package:wmimo/screens/group_item_creator.dart';
import 'package:wmimo/screens/group_item_options.dart';
import 'package:wmimo/screens/group_screen.dart';
import 'package:wmimo/screens/language_settings_screen.dart';
import 'package:wmimo/screens/list_add_screen.dart';
import 'package:wmimo/screens/map_string_and_string_add_screen.dart';
import 'package:wmimo/screens/profiles_patch_board_screen.dart';
import 'package:wmimo/screens/richtext_viewer.screen.dart';
import 'package:wmimo/screens/rule_providers_screen.dart';
import 'package:wmimo/screens/rule_templates_screen.dart';
import 'package:wmimo/screens/proxygroup_templates_screen.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/themes.dart';
import 'package:wmimo/screens/uwp_loopback_screen.dart';
import 'package:wmimo/screens/version_update_screen.dart';
import 'package:wmimo/screens/webview_helper.dart';
import 'package:wmimo/screens/widgets/sheet.dart';
import 'package:wmimo/screens/widgets/accent_color_picker_sheet.dart';
import 'package:wmimo/screens/widgets/home_cards_manager_sheet.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:libclash_vpn_service/vpn_service.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tuple/tuple.dart';
import 'package:url_launcher/url_launcher.dart';

class GroupHelper {
  static Future<void> newVersionUpdate(BuildContext context) async {
    AutoUpdateCheckVersion versionCheck = AutoUpdateManager.getVersionCheck();
    if (!versionCheck.newVersion) {
      return;
    }
    var remoteConfig = RemoteConfigManager.getConfig();
    String url = remoteConfig.download.isEmpty
        ? versionCheck.url
        : remoteConfig.download;
    if (PathUtils.portableMode()) {
      final tcontext = Translations.of(context);
      DialogUtils.showAlertDialog(
        context,
        tcontext.meta.portableUpdateTip(version: versionCheck.version),
        title: tcontext.meta.portableModeTipTitle,
      );
      return;
    }
    if (AutoUpdateManager.isSupport()) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          settings: VersionUpdateScreen.routSettings(),
          builder: (context) => const VersionUpdateScreen(),
        ),
      );
    } else {
      await UrlLauncherUtils.loadUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> showBackupAndSync(BuildContext context) async {
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      final tcontext = Translations.of(context);

      List<GroupItemOptions> options = [
        if (Platform.isIOS || Platform.isMacOS) ...[
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.iCloud,
              onPush: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings: BackupAndSyncIcloudScreen.routSettings(),
                    builder: (context) => const BackupAndSyncIcloudScreen(),
                  ),
                );
              },
            ),
          ),
        ],
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.webdav,
            onPush: () async {
              Navigator.push(
                context,
                MaterialPageRoute(
                  settings: BackupAndSyncWebdavScreen.routSettings(),
                  builder: (context) => const BackupAndSyncWebdavScreen(),
                ),
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.importAndExport,
            onPush: () async {
              onTapImportExport(context);
            },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    final tcontext = Translations.of(context);
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("backupAndSync"),
        builder: (context) => GroupScreen(
          title: tcontext.meta.backupAndSync,
          getOptions: getOptions,
        ),
      ),
    );
    SettingManager.save();
  }

  static Future<void> onTapImportExport(BuildContext context) async {
    final tcontext = Translations.of(context);

    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      List<GroupItemOptions> options = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.import,
            onPush: () async {
              onTapImport(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.importFromUrl,
            onPush: () async {
              onTapImportFromUrl(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.export,
            onPush: () async {
              onTapExport(context);
            },
          ),
        ),
      ];
      return [GroupItem(options: options)];
    }

    if (!context.mounted) {
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("importAndExport"),
        builder: (context) => GroupScreen(
          title: tcontext.meta.importAndExport,
          getOptions: getOptions,
        ),
      ),
    );
  }

  static Future<void> onTapImport(BuildContext context) async {
    final tcontext = Translations.of(context);
    List<String> extensions = [BackupAndSyncUtils.getZipExtension()];
    try {
      FilePickerResult? pickResult = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: extensions,
      );
      if (!context.mounted) {
        return;
      }
      if (pickResult != null) {
        String filePath = pickResult.files.first.path!;
        String ext = path.extension(filePath).replaceAll('.', '').toLowerCase();
        if (!extensions.contains(ext)) {
          DialogUtils.showAlertDialog(
            context,
            tcontext.meta.fileTypeInvalid(p: ext),
          );
          return;
        }
        if (!context.mounted) {
          return;
        }
        await BackupHelper.backupRestoreFromZip(context, filePath);
      }
    } catch (err) {
      if (!context.mounted) {
        return;
      }
      DialogUtils.showAlertDialog(
        context,
        err.toString(),
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
    }
  }

  static Future<void> onTapImportFromUrl(BuildContext context) async {
    final tcontext = Translations.of(context);
    String? text = await DialogUtils.showTextInputDialog(
      context,
      tcontext.meta.url,
      "",
      null,
      null,
      null,
      (text) {
        text = text.trim();

        Uri? uri = Uri.tryParse(text);
        if (uri == null || (!uri.isScheme("HTTP") && !uri.isScheme("HTTPS"))) {
          DialogUtils.showAlertDialog(context, tcontext.meta.urlInvalid);
          return false;
        }

        return true;
      },
    );

    if (text != null) {
      if (!context.mounted) {
        return;
      }
      await BackupHelper.restoreBackupFromUrl(context, text);
    }
  }

  static Future<void> onTapPortableModeOn(BuildContext context) async {
    Directory? dir;
    bool exist = false;
    bool created = false;
    try {
      String portableProfileDir = PathUtils.profileDirForPortableMode();
      dir = Directory(portableProfileDir);
      exist = await dir.exists();
      if (!exist) {
        await dir.create(recursive: true);
        created = true;
        String profileDir = await PathUtils.profileDir();
        var fileList = await Directory(profileDir)
            .list(followLinks: false)
            .toList();
        for (var f in fileList) {
          if (f is File) {
            String ext = path.extension(f.path);
            String basename = path.basename(f.path);
            if (ext == ".log") {
              continue;
            }
            var newFilePath = path.join(portableProfileDir, basename);
            await f.copy(newFilePath);
          } else if (f is Directory) {
            String fbasename = path.basename(f.path);
            if (fbasename == "cache" || fbasename == "webviewCache") {
              continue;
            }
            final newDirPath = path.join(portableProfileDir, fbasename);
            var newDir = Directory(newDirPath);
            await newDir.create(recursive: false);
            var fileList = await f.list(followLinks: false).toList();
            for (var ff in fileList) {
              if (ff is File) {
                String ext = path.extension(ff.path);
                String basename = path.basename(ff.path);
                if (ext == ".log") {
                  continue;
                }
                var newFilePath = path.join(newDirPath, basename);
                await ff.copy(newFilePath);
              }
            }
          }
        }
      }
    } catch (err) {
      if (!exist && created) {
        await dir!.delete(recursive: true);
      }
      if (!context.mounted) {
        return;
      }
      DialogUtils.showAlertDialog(
        context,
        err.toString(),
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
      return;
    }
    await VPNService.uninit();
    await ServicesBinding.instance.exitApplication(AppExitType.required);
  }

  static Future<void> onTapExport(BuildContext context) async {
    try {
      String? filePath;
      if (PlatformUtils.isMobile()) {
        String dir = await PathUtils.cacheDir();
        filePath = path.join(dir, BackupAndSyncUtils.getZipFileName());
      } else {
        filePath = await FilePicker.saveFile(
          fileName: BackupAndSyncUtils.getZipFileName(),
          lockParentWindow: true,
        );
      }

      if (filePath != null) {
        if (!context.mounted) {
          return;
        }
        ReturnResultError? error = await BackupHelper.backupToZip(
          context,
          filePath,
        );
        if (!context.mounted) {
          FileUtils.deletePath(filePath);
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
          return;
        }
        if (PlatformUtils.isMobile()) {
          try {
            final box = context.findRenderObject() as RenderBox?;
            final rect = box != null
                ? box.localToGlobal(Offset.zero) & box.size
                : null;
            await SharePlus.instance.share(
              ShareParams(files: [XFile(filePath)], sharePositionOrigin: rect),
            );
          } catch (err) {
            if (!context.mounted) {
              return;
            }
            DialogUtils.showAlertDialog(
              context,
              err.toString(),
              showCopy: true,
              showFAQ: true,
              withVersion: true,
            );
          }
        }
      }
    } catch (err) {
      if (!context.mounted) {
        return;
      }
      DialogUtils.showAlertDialog(
        context,
        err.toString(),
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
    }
  }

  static Future<void> showHelp(BuildContext context) async {
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      final tcontext = Translations.of(context);

      List<GroupItemOptions> options = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.tutorial,
            onPush: () async {
              var remoteConfig = RemoteConfigManager.getConfig();
              await WebviewHelper.loadUrl(
                context,
                remoteConfig.tutorial,
                tcontext.meta.tutorial,
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.faq,
            onPush: () async {
              var remoteConfig = RemoteConfigManager.getConfig();
              await WebviewHelper.loadUrl(
                context,
                remoteConfig.faq,
                tcontext.meta.faq,
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.doc,
            onPush: () async {
              var remoteConfig = RemoteConfigManager.getConfig();
              await UrlLauncherUtils.loadUrl(
                remoteConfig.doc,
                mode: LaunchMode.externalApplication,
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.download,
            onPush: () async {
              var remoteConfig = RemoteConfigManager.getConfig();
              await UrlLauncherUtils.loadUrl(
                remoteConfig.download,
                mode: LaunchMode.externalApplication,
              );
            },
          ),
        ),
      ];

      List<GroupItemOptions> options1 = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "Telegram",
            onPush: () async {
              var remoteConfig = RemoteConfigManager.getConfig();
              await WebviewHelper.loadUrl(
                context,
                remoteConfig.telegram,
                "Telegram",
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.submitFeedback,
            text: "Issues",
            onPush: () async {
              await UrlLauncherUtils.loadUrl(
                "https://github.com/Wmimo/Wmimo/issues",
                mode: LaunchMode.externalApplication,
              );
            },
          ),
        ),
      ];
      return [
        GroupItem(options: options),
        if (options1.isNotEmpty) GroupItem(options: options1),
      ];
    }

    final tcontext = Translations.of(context);
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("help"),
        builder: (context) =>
            GroupScreen(title: tcontext.meta.help, getOptions: getOptions),
      ),
    );
    SettingManager.save();
  }

  static Future<void> showAppSettings(BuildContext context) async {
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      final tcontext = Translations.of(context);
      var setting = SettingManager.getConfig();
      final logLevels = ["trace", "debug", "info", "warning", "error"];
      bool disableOrientation = await DeviceUtils.disableOrientation();
      List<GroupItemOptions> options0 = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.reset,
            onPush: () async {
              final confirm = await DialogUtils.showConfirmDialog(
                context,
                tcontext.meta.resetConfirm,
              );
              if (confirm != true || !context.mounted) {
                return;
              }
              SettingManager.reset();
              setting = SettingManager.getConfig();

              Provider.of<Themes>(
                context,
                listen: false,
              ).setAccentColor(setting.ui.accentColor, false);
              Provider.of<Themes>(
                context,
                listen: false,
              ).setLayoutMode(setting.ui.layoutMode, false);
              Provider.of<Themes>(
                context,
                listen: false,
              ).setTheme(setting.ui.theme, true);
              await SettingManager.save();
              SettingManager.notifyTvModeChanged();
              SettingManager.notifySideBySideLayoutChanged();
              SettingManager.notifyAnimationsChanged();
              SettingManager.notifyHomeCardsChanged();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(tcontext.meta.resetSuccess)),
                );
              }
              setstate?.call();
            },
          ),
        ),
      ];
      List<GroupItemOptions> appearanceOptions = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.language,
            icon: Icons.language_outlined,
            text: tcontext.locales[setting.languageTag.isNotEmpty
                    ? setting.languageTag
                    : LocaleSettings.currentLocale.languageTag] ??
                tcontext.meta.language,
            textWidthPercent: 0.5,
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: LanguageSettingsScreen.routSettings(),
                  builder: (context) => const LanguageSettingsScreen(
                    canPop: true,
                    canGoBack: true,
                  ),
                ),
              );
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.meta.theme,
            selected: setting.ui.theme,
            tupleStrings: () {
              final isZh = LocaleSettings.currentLocale.languageCode == 'zh';
              return [
                Tuple2(ThemeDefine.kThemeLight, isZh ? '浅色' : 'Light'),
                Tuple2(ThemeDefine.kThemeDark, isZh ? '深色' : 'Dark'),
                Tuple2(ThemeDefine.kThemeSystem, isZh ? '跟随系统' : 'System'),
              ];
            }(),
            textWidthPercent: 0.3,
            onPicker: (String? selected) async {
              if (selected == null) {
                return;
              }
              setting.ui.theme = selected;
              Provider.of<Themes>(
                context,
                listen: false,
              ).setTheme(selected, true);
              await SettingManager.save();
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.accentColor,
            tips: tcontext.meta.accentColorTips,
            icon: Icons.palette_outlined,
            text: ThemeDefine.formatHexColor(setting.ui.accentColor),
            textColor: Color(setting.ui.accentColor),
            onPush: () async {
              await AccentColorPickerSheet.show(context);
              setstate?.call();
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.meta.layoutMode,
            tips: tcontext.meta.layoutModeTips,
            selected: switch (setting.ui.layoutMode) {
              ThemeDefine.kLayoutModeDesktop => tcontext.meta.layoutModeDesktop,
              ThemeDefine.kLayoutModeMobile => tcontext.meta.layoutModeMobile,
              _ => tcontext.meta.layoutModeAuto,
            },
            strings: [
              tcontext.meta.layoutModeAuto,
              tcontext.meta.layoutModeDesktop,
              tcontext.meta.layoutModeMobile,
            ],
            textWidthPercent: 0.42,
            onPicker: (String? selected) async {
              if (selected == null) {
                return;
              }
              final mode = selected == tcontext.meta.layoutModeDesktop
                  ? ThemeDefine.kLayoutModeDesktop
                  : selected == tcontext.meta.layoutModeMobile
                  ? ThemeDefine.kLayoutModeMobile
                  : ThemeDefine.kLayoutModeAuto;
              setting.ui.layoutMode = mode;
              Provider.of<Themes>(
                context,
                listen: false,
              ).setLayoutMode(mode, true);
              await SettingManager.save();
              setstate?.call();
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.homeCardsManage,
            tips: tcontext.meta.homeCardsManageTips,
            icon: Icons.dashboard_customize_outlined,
            onPush: () async {
              await HomeCardsManagerSheet.show(context);
              setstate?.call();
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.sideBySideLayout,
            tips: tcontext.meta.sideBySideLayoutTips,
            switchValue: setting.ui.sideBySideLayout,
            onSwitch: (bool value) async {
              setting.ui.sideBySideLayout = value;
              await SettingManager.save();
              SettingManager.notifySideBySideLayoutChanged();
              setstate?.call();
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.uiAnimations,
            switchValue: setting.ui.enableAnimations,
            onSwitch: (bool value) async {
              setting.ui.enableAnimations = value;
              await SettingManager.save();
              SettingManager.notifyAnimationsChanged();
              setstate?.call();
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.disableFontScaler,
            switchValue: setting.ui.disableFontScaler,
            onSwitch: (bool value) async {
              setting.ui.disableFontScaler = value;
              await SettingManager.save();
              setstate?.call();
            },
          ),
        ),
        if (Platform.isAndroid) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.tvMode,
              tips: tcontext.meta.tvModeTips,
              switchValue: setting.ui.tvMode,
              onSwitch: (bool value) async {
                setting.ui.tvMode = value;
                setting.ui.hasExplicitTvMode = true;
                await SettingManager.save();
                SettingManager.notifyTvModeChanged();
                setstate?.call();
              },
            ),
          ),
        ],
        if (!disableOrientation) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.autoOrientation,
              switchValue: setting.ui.autoOrientation,
              onSwitch: (bool value) async {
                setting.ui.autoOrientation = value;
                if (value) {
                  SystemChrome.setPreferredOrientations([
                    DeviceOrientation.portraitUp,
                    DeviceOrientation.landscapeLeft,
                    DeviceOrientation.portraitDown,
                    DeviceOrientation.landscapeRight,
                  ]);
                } else {
                  SystemChrome.setPreferredOrientations([
                    DeviceOrientation.portraitUp,
                  ]);
                }
                await SettingManager.save();
              },
            ),
          ),
        ],
      ];

      List<GroupItemOptions> updateOptions = [
        if (AutoUpdateManager.isSupport()) ...[
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.autoUpdate,
              icon: Icons.system_update_alt_rounded,
              reddot: AutoUpdateManager.getVersionCheck().newVersion,
              reddotColor: ThemeDefine.kColorAmber,
              text: AutoUpdateManager.getVersionCheck().newVersion
                  ? tcontext.meta.hasNewVersion(
                      p: AutoUpdateManager.getVersionCheck().version,
                    )
                  : AppUtils.getFormattedVersion(),
              textColor: AutoUpdateManager.getVersionCheck().newVersion
                  ? ThemeDefine.kColorAmber
                  : null,
              onPush: () async {
                if (AutoUpdateManager.getVersionCheck().newVersion) {
                  await GroupHelper.newVersionUpdate(context);
                  return;
                }
                DialogUtils.showLoadingDialog(
                  context,
                  text: tcontext.meta.loading,
                );
                final result = await AutoUpdateManager.check(force: true);
                if (context.mounted) {
                  try {
                    Navigator.of(context, rootNavigator: true).pop();
                  } catch (_) {}

                  if (result.status == AutoUpdateCheckStatus.hasNewVersion) {
                    setstate?.call();
                    await GroupHelper.newVersionUpdate(context);
                  } else if (result.status ==
                      AutoUpdateCheckStatus.alreadyLatest) {
                    final tcontext = Translations.of(context);
                    DialogUtils.showAlertDialog(
                      context,
                      tcontext.meta.alreadyLatestVersion(
                        version: AppUtils.getFormattedVersion(withV: false),
                      ),
                    );
                  } else if (result.status == AutoUpdateCheckStatus.error) {
                    final tcontext = Translations.of(context);
                    DialogUtils.showAlertDialog(
                      context,
                      "${tcontext.meta.checkUpdateFailed}\n${result.errorMessage ?? ''}",
                      showCopy: true,
                    );
                  }
                }
              },
            ),
          ),
          GroupItemOptions(
            stringPickerOptions: GroupItemStringPickerOptions(
              name: tcontext.meta.updateChannel,
              selected: setting.autoUpdateChannel,
              strings: AutoUpdateManager.updateChannels(),
              textWidthPercent: 0.3,
              onPicker: (String? selected) async {
                if (selected == null || setting.autoUpdateChannel == selected) {
                  return;
                }
                setting.autoUpdateChannel = selected;
                AutoUpdateManager.updateChannelChanged();
                await SettingManager.save();
              },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.autoDownloadPkg,
              switchValue: SettingManager.getConfig().autoDownloadUpdatePkg,
              onSwitch: (bool value) async {
                setting.autoDownloadUpdatePkg = value;
                await SettingManager.save();
              },
            ),
          ),
        ],
      ];

      List<GroupItemOptions> networkSubOptions = [
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.delayTestUrl,
            text: setting.delayTestUrl,
            textWidthPercent: 0.5,
            onChanged: (String value) {
              setting.delayTestUrl = value;
              SettingManager.save();
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.delayTestTimeout,
            text: setting.delayTestTimeout.toString(),
            textWidthPercent: 0.3,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              setting.delayTestTimeout = int.tryParse(value) ?? 5000;
              SettingManager.save();
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.delayTestConcurrency,
            tips: tcontext.meta.delayTestConcurrencyTips,
            text: setting.delayTestConcurrency.toString(),
            textWidthPercent: 0.3,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              final parsed = int.tryParse(value);
              if (parsed != null) {
                setting.delayTestConcurrency = parsed.clamp(1, 64);
                SettingManager.save();
              }
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.userAgent,
            text: setting.userAgent(),
            textWidthPercent: 0.6,
            onChanged: (String value) {
              setting.setUserAgent(value);
              SettingManager.save();
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.meta.logLevel,
            selected: logLevels.contains(setting.logLevel)
                ? setting.logLevel
                : logLevels.last,
            strings: logLevels,
            onPicker: (String? selected) async {
              setting.logLevel = selected ?? logLevels.last;
              Log.setLevel(setting.logLevel);
              await SettingManager.save();
            },
          ),
        ),
      ];

      List<GroupItemOptions> launchConnectOptions = [
        if (PlatformUtils.isPC())
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.launchAtStartup,
              tips: Platform.isMacOS
                  ? tcontext.meta.launchAtStartupMacTips
                  : (Platform.isLinux
                      ? tcontext.meta.launchAtStartupLinuxTips
                      : null),
              switchValue: await VPNService.getLaunchAtStartup(),
              onSwitch: (bool value) async {
                ReturnResultError? err = await VPNService.setLaunchAtStartup(
                  value,
                );
                if (err != null && context.mounted) {
                  DialogUtils.showAlertDialog(
                    context,
                    err.message,
                    showCopy: true,
                    showFAQ: false,
                    withVersion: true,
                  );
                }
              },
            ),
          ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.autoConnectAfterLaunch,
            switchValue: setting.autoConnectAfterLaunch,
            onSwitch: (bool value) async {
              setting.autoConnectAfterLaunch = value;
              await SettingManager.save();
            },
          ),
        ),
        if (Platform.isIOS || Platform.isMacOS || Platform.isAndroid)
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.alwayOnVPN,
              switchValue: setting.alwayOn,
              onSwitch: (bool value) async {
                setting.alwayOn = value;
                await SettingManager.save();
                if (Platform.isIOS || Platform.isMacOS) {
                  await FlutterVpnService.setAlwaysOn(value);
                } else if (Platform.isAndroid && value && context.mounted) {
                  await FlutterVpnService.openAndroidVpnSettings();
                }
                setstate?.call();
              },
            ),
          ),
        if (Platform.isAndroid) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.autoConnectAtBoot,
              tips: tcontext.meta.autoConnectAtBootTips,
              switchValue: setting.autoConnectAtBoot,
              onSwitch: (bool value) async {
                setting.autoConnectAtBoot = value;
                await SettingManager.save();
                await FlutterVpnService.updateAutoConnectAtBoot(value);
                setstate?.call();
              },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.wakeLock,
              switchValue: setting.wakeLock,
              onSwitch: (bool value) async {
                setting.wakeLock = value;
                await SettingManager.save();
                await FlutterVpnService.updateWakeLock(value);
                setstate?.call();
              },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.excludeFromRecent,
              switchValue: setting.excludeFromRecent,
              onSwitch: (bool value) async {
                setting.excludeFromRecent = value;
                await SettingManager.save();
                await FlutterVpnService.setExcludeFromRecents(value);
                setstate?.call();
              },
            ),
          ),
        ],
        if (PlatformUtils.isPC())
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.hideAfterLaunch,
              switchValue: setting.ui.hideAfterLaunch,
              onSwitch: (bool value) async {
                setting.ui.hideAfterLaunch = value;
                await SettingManager.save();
              },
            ),
          ),
        if (Platform.isMacOS || Platform.isLinux)
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.launchAtStartupOpenSystemSettings,
              onPush: () async {
                await DesktopAutoStartManager.openSystemAutostartSettings();
              },
            ),
          ),
      ];

      List<GroupItemOptions> desktopOptions = [
        if (Platform.isWindows)
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.portableMode,
              tips: tcontext.meta.portableModeDisableTips,
              switchValue: PathUtils.portableMode(),
              onSwitch: PathUtils.portableMode()
                  ? null
                  : (bool value) async {
                      if (value) {
                        onTapPortableModeOn(context);
                      }
                    },
            ),
          ),
        if (Platform.isMacOS) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.hideDockIcon,
              tips: tcontext.meta.restartTakesEffect,
              switchValue: setting.hideDockIcon,
              onSwitch: (bool value) async {
                setting.hideDockIcon = value;
                await SettingManager.save();
                await FlutterVpnService.hideDockIcon(value);
              },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.showTrayTraffic,
              switchValue: setting.showTrayTraffic,
              onSwitch: (bool value) async {
                setting.showTrayTraffic = value;
                await SettingManager.save();
              },
            ),
          ),
        ],
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.autoSetSystemProxy,
            switchValue: setting.autoSetSystemProxy,
            onSwitch: (bool value) async {
              setting.autoSetSystemProxy = value;
              await SettingManager.save();
              if (await VPNService.getStarted()) {
                await VPNService.setSystemProxy(value);
              }
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.bypassSystemProxy,
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: ListAddScreen.routSettings(
                    "systemProxyBypassDomain",
                  ),
                  builder: (context) => ListAddScreen(
                    title: tcontext.meta.bypassSystemProxy,
                    data: setting.systemProxyBypassDomain,
                    onChanged: (data) async {
                      await SettingManager.save();
                      if (PlatformUtils.isPC() &&
                          await VPNService.getSystemProxyEnable()) {
                        await VPNService.setSystemProxy(true);
                      }
                    },
                  ),
                ),
              );
              await SettingManager.save();
              if (PlatformUtils.isPC() &&
                  await VPNService.getSystemProxyEnable()) {
                await VPNService.setSystemProxy(true);
              }
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.resetSystemProxy,
            text: tcontext.meta.resetSystemProxyDesc,
            onPush: () async {
              final success = await VPNService.resetAndCleanSystemProxy();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? tcontext.meta.resetSystemProxySuccess
                          : tcontext.meta.errorPrompt,
                    ),
                    backgroundColor: success
                        ? ThemeDefine.kColorGreenBright
                        : ThemeDefine.kColorRed,
                    duration: const Duration(seconds: 3),
                  ),
                );
              }
            },
          ),
        ),
        if (Platform.isWindows)
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.uwpLoopback,
              text: tcontext.meta.uwpLoopbackDesc,
              onPush: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings: UwpLoopbackScreen.routSettings(),
                    builder: (context) => const UwpLoopbackScreen(),
                  ),
                );
              },
            ),
          ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.openDir,
            onPush: () async {
              await FileUtils.openDirectory(await PathUtils.profileDir());
            },
          ),
        ),
      ];

      bool isIgnoringBattery = true;
      if (Platform.isAndroid) {
        try {
          const platform = MethodChannel('com.wmimo.app/native_helper');
          isIgnoringBattery =
              await platform.invokeMethod<bool>('checkIgnoreBatteryOptimizations') ??
              true;
        } catch (_) {}
      }

      List<GroupItemOptions> mobileOptions = [
        if (Platform.isAndroid) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.keepVpnOnTaskRemoved,
              tips: tcontext.meta.keepVpnOnTaskRemovedTips,
              switchValue: setting.keepVpnOnTaskRemoved,
              onSwitch: (bool value) async {
                setting.keepVpnOnTaskRemoved = value;
                await SettingManager.save();
                await FlutterVpnService.updateVpnKeepAlive(value);
                setstate?.call();
              },
            ),
          ),
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.batteryOptimization,
              text: isIgnoringBattery
                  ? tcontext.meta.batteryOptimizationExempted
                  : tcontext.meta.batteryOptimizationRestricted,
              textColor: isIgnoringBattery ? ThemeDefine.kColorGreenBright : Colors.orange,
              onPush: () async {
                try {
                  const platform = MethodChannel('com.wmimo.app/native_helper');
                  await platform.invokeMethod('requestIgnoreBatteryOptimizations');
                } catch (_) {}
                await Future.delayed(const Duration(milliseconds: 500));
                if (!context.mounted) {
                  return;
                }
                setstate?.call();
              },
            ),
          ),
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.appPermissionsSettings,
              onPush: () async {
                try {
                  const platform = MethodChannel('com.wmimo.app/native_helper');
                  await platform.invokeMethod('openAppSettings');
                } catch (_) {}
              },
            ),
          ),
        ],
      ];

      List<GroupItem> gitems = [
        GroupItem(
          name: tcontext.meta.sectionAppearance,
          options: appearanceOptions,
        ),
        GroupItem(
          name: tcontext.meta.sectionLaunchConnect,
          options: launchConnectOptions,
        ),
        GroupItem(
          name: tcontext.meta.sectionNetworkSub,
          options: networkSubOptions,
        ),
      ];
      if (PlatformUtils.isPC()) {
        gitems.add(
          GroupItem(
            name: tcontext.meta.sectionDesktop,
            options: desktopOptions,
          ),
        );
      }
      if (mobileOptions.isNotEmpty) {
        gitems.add(
          GroupItem(
            name: tcontext.meta.sectionMobile,
            options: mobileOptions,
          ),
        );
      }
      if (updateOptions.isNotEmpty) {
        gitems.add(
          GroupItem(
            name: tcontext.meta.sectionUpdates,
            options: updateOptions,
          ),
        );
      }
      gitems.add(
        GroupItem(
          name: tcontext.meta.sectionReset,
          options: options0,
        ),
      );

      return gitems;
    }

    final tcontext = Translations.of(context);
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("appSettings"),
        builder: (context) => GroupScreen(
          title: tcontext.meta.settingApp,
          getOptions: getOptions,
        ),
      ),
    );
    SettingManager.save();
  }

  static Future<void> showClashSettings(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      final currentPatch = ProfilePatchManager.getCurrent();
      final remark = currentPatch.getShowName(context);
      var setting = ClashSettingManager.getConfig();
      final logLevels = ClashLogLevel.toList();
      final findProcessModes = ClashFindProcessMode.toList();

      final globalFingerprintsTuple = ClashGlobalClientFingerprint.toTupleList(
        context,
      );

      final ipv6Tuple = BoolToTuple.toTupleList(context);
      final ipv6Selected = setting.IPv6?.toString();

      final tcpConcurrentTuple = BoolToTuple.toTupleList(context);
      final tcpConcurrentSelected = setting.TCPConcurrent?.toString();

      final started = await VPNService.getStarted();

      List<GroupItemOptions> options = [
        GroupItemOptions(
          textOptions: GroupItemTextOptions(
            name: "",
            text: tcontext.meta.coreSettingTips,
            textColor: Colors.green,
            textWidthPercent: 1,
          ),
        ),
      ];
      List<GroupItemOptions> options0 = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.reset,
            onPush: () async {
              final confirm = await DialogUtils.showConfirmDialog(
                context,
                tcontext.meta.resetCoreConfirm,
              );
              if (confirm != true) {
                return;
              }
              await ClashSettingManager.reset();
              ProfilePatchManager.reset();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(tcontext.meta.resetCoreSuccess)),
                );
              }
              setstate?.call();
            },
          ),
        ),
      ];

      List<GroupItemOptions> options1 = [
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.externalController,
            tips: "external-controller",
            text: setting.ExternalController,
            textWidthPercent: 0.5,
            onChanged: (String value) {
              setting.ExternalController = value;
            },
          ),
        ),
        GroupItemOptions(
          textOptions: GroupItemTextOptions(
            name: tcontext.meta.secret,
            tips: "secret",
            text: setting.Secret,
            textWidthPercent: 0.5,
            onPush: () async {
              try {
                await Clipboard.setData(
                  ClipboardData(text: setting.Secret ?? ""),
                );
              } catch (e) {}
            },
            onLongPress: () async {
              setting.Secret = ClashSettingManager.generateRandomSecret();
              await ClashSettingManager.save();
              setstate?.call();
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.mixedPort,
            tips: "mixed-port",
            text: setting.MixedPort?.toString() ?? "",
            textWidthPercent: 0.5,
            hint: tcontext.meta.required,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              setting.MixedPort = int.tryParse(value);
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.httpPort,
            tips: "port",
            text: setting.Port?.toString() ?? "",
            textWidthPercent: 0.4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              setting.Port = int.tryParse(value);
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.socksPort,
            tips: "socks-port",
            text: setting.SocksPort?.toString() ?? "",
            textWidthPercent: 0.4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              setting.SocksPort = int.tryParse(value);
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.bindAddress,
            tips: "bind-address",
            text: setting.BindAddress ?? "",
            textWidthPercent: 0.5,
            hint: "*",
            onChanged: (String value) {
              setting.BindAddress = value.trim().isEmpty ? null : value.trim();
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.meta.logLevel,
            tips: "log-level",
            selected: logLevels.contains(setting.LogLevel)
                ? setting.LogLevel
                : ClashLogLevel.info.name,
            strings: logLevels,
            onPicker: (String? selected) async {
              setting.LogLevel = selected;
              await ClashSettingManager.save();
              if (await VPNService.getStarted()) {
                await ClashHttpApi.patchConfigs({
                  "log-level": selected ?? ClashLogLevel.info.name,
                });
              }
            },
          ),
        ),
        if (Platform.isLinux) ...[
          GroupItemOptions(
            textFormFieldOptions: GroupItemTextFieldOptions(
              name: "Redir Port",
              tips: "redir-port\nLinux iptables/nftables REDIRECT 透明代理监听端口（留空表示禁用）。",
              text: setting.RedirPort?.toString() ?? "",
              textWidthPercent: 0.4,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (String value) {
                setting.RedirPort = int.tryParse(value);
              },
            ),
          ),
          GroupItemOptions(
            textFormFieldOptions: GroupItemTextFieldOptions(
              name: "TProxy Port",
              tips: "tproxy-port\nLinux TPROXY 透明代理监听端口，支持 TCP/UDP（留空表示禁用）。",
              text: setting.TProxyPort?.toString() ?? "",
              textWidthPercent: 0.4,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (String value) {
                setting.TProxyPort = int.tryParse(value);
              },
            ),
          ),
        ],
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.globalUa,
            tips: "global-ua\n全局默认 HTTP User-Agent，用于拉取订阅与远程规则集（留空使用内核默认值）。",
            text: setting.GlobalUA ?? "",
            textWidthPercent: 0.5,
            onChanged: (String value) {
              setting.GlobalUA = value.trim().isEmpty ? null : value.trim();
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.etagSupport,
            tips: "etag-support\n启用 HTTP ETag 协商缓存，远程资源未变更时跳过重复下载。",
            switchValue: setting.ETagSupport,
            onSwitch: (bool value) async {
              setting.ETagSupport = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: "inbound-tfo",
            tips: "inbound-tfo\n启用入站 TCP Fast Open，可减少握手延迟（需操作系统内核支持）。",
            switchValue: setting.InboundTfo ?? false,
            onSwitch: (bool value) async {
              setting.InboundTfo = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: "inbound-mptcp",
            tips: "inbound-mptcp\n启用入站 MultiPath TCP（多路径传输，需系统内核支持）。",
            switchValue: setting.InboundMPTCP ?? false,
            onSwitch: (bool value) async {
              setting.InboundMPTCP = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: "interface-name",
            tips: "interface-name\n强制绑定默认出站物理网卡名称（如 eth0、en0、wlan0），多网卡环境常用。",
            text: setting.Interface ?? "",
            textWidthPercent: 0.5,
            onChanged: (String value) {
              setting.Interface = value.trim().isEmpty ? null : value.trim();
            },
          ),
        ),
        if (Platform.isLinux)
          GroupItemOptions(
            textFormFieldOptions: GroupItemTextFieldOptions(
              name: "routing-mark",
              tips: "routing-mark\n为出站流量打上 Linux fwmark 策略路由标记（避免与透明代理回环冲突）。",
              text: setting.RoutingMark?.toString() ?? "",
              textWidthPercent: 0.4,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (String value) {
                setting.RoutingMark = int.tryParse(value);
              },
            ),
          ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: "geodata-loader",
            tips: "geodata-loader\nGeoIP/GeoSite 加载模式：\n• memconservative：省内存模式（推荐移动端）\n• standard：全内存加载，查询更快但占用更高",
            selected: setting.GeodataLoader ?? "memconservative",
            strings: const ["standard", "memconservative"],
            onPicker: (String? selected) async {
              setting.GeodataLoader = selected;
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: "geosite-matcher",
            tips: "geosite-matcher\nGeoSite 域名匹配器：\n• succinct：紧凑省内存（推荐默认）\n• mph：最小完美哈希，规则极多时匹配更快",
            selected: setting.GeositeMatcher ?? "succinct",
            strings: const ["succinct", "mph"],
            onPicker: (String? selected) async {
              setting.GeositeMatcher = selected;
            },
          ),
        ),
      ];

      List<GroupItemOptions> options2 = [
        if (!Platform.isIOS) ...[
          GroupItemOptions(
            stringPickerOptions: GroupItemStringPickerOptions(
              name: tcontext.meta.findProcessMode,
              tips: "find-process-mode",
              selected: findProcessModes.contains(setting.FindProcessMode)
                  ? setting.FindProcessMode
                  : findProcessModes.first,
              strings: findProcessModes,
              onPicker: (String? selected) async {
                setting.FindProcessMode = selected;
              },
            ),
          ),
        ],
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: "IPv6",
            tips: "ipv6\ndns.ipv6",
            selected: ipv6Selected,
            tupleStrings: ipv6Tuple,
            onPicker: (String? selected) async {
              setting.IPv6 = BoolToTuple.getSelectedKey(context, selected);
              setting.DNS?.IPv6 = setting.IPv6;
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.tun,
            tips: "tun",
            onPush: () async {
              await showClashSettingsTUN(context);
            },
          ),
        ),
        if (currentPatch.id.isEmpty ||
            currentPatch.id == kProfilePatchBuildinOverwrite)
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.meta.allowLanAccess,
              onPush: () async {
                await showClashSettingsLanAccess(context);
              },
            ),
          ),
      ];
      List<GroupItemOptions> options3 = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "Geo RuleSet",
            tips: Platform.isIOS
                ? "${tcontext.meta.geoRulesetTips}\n${tcontext.meta.asnNotSupportInIosTips}"
                : tcontext.meta.geoRulesetTips,
            onPush: () async {
              await showClashSettingsGEORuleset(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.diversionTemplates,
            onPush: () async {
              await showClashSettingsDiversionTemplates(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.overwrite,
            text: remark,
            tips: tcontext.meta.overwriteTips,
            textWidthPercent: 0.5,
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: ProfilesPatchBoardScreen.routSettings(),
                  builder: (context) => ProfilesPatchBoardScreen(),
                ),
              );
            },
          ),
        ),
      ];
      List<GroupItem> groups = [];
      if (started) {
        groups.add(GroupItem(options: options));
      }

      groups.addAll([
        GroupItem(name: tcontext.meta.sectionCoreBasic, options: options1),
        GroupItem(name: tcontext.meta.sectionCoreRouting, options: options2),
        GroupItem(name: tcontext.meta.sectionCoreRules, options: options3),
      ]);

      List<GroupItemOptions> options5 = [
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.meta.tcpConcurrent,
            tips: "tcp-concurrent",
            selected: tcpConcurrentSelected,
            tupleStrings: tcpConcurrentTuple,
            onPicker: (String? selected) async {
              setting.TCPConcurrent = BoolToTuple.getSelectedKey(
                context,
                selected,
              );
            },
          ),
        ),
        GroupItemOptions(
          timerIntervalPickerOptions: GroupItemTimerIntervalPickerOptions(
            name: tcontext.meta.tcpkeepAliveInterval,
            tips: "disable-keep-alive\nkeep-alive-idle\nkeep-alive-interval",
            duration: setting.DisableKeepAlive == true
                ? null
                : Duration(seconds: setting.KeepAliveInterval ?? 30),
            showDays: false,
            showHours: false,
            showSeconds: true,
            showMinutes: true,
            showDisable: true,
            onPicker: (bool canceled, Duration? duration) async {
              if (canceled) {
                return;
              }
              setting.DisableKeepAlive = duration == null;
              setting.KeepAliveIdle = duration?.inSeconds;
              setting.KeepAliveInterval = duration?.inSeconds;
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.meta.globalClientFingerprint,
            tips: "global-client-fingerprint",
            selected: setting.GlobalClientFingerprint,
            tupleStrings: globalFingerprintsTuple,
            textWidthPercent: 0.3,
            onPicker: (String? selected) async {
              setting.GlobalClientFingerprint = selected;
            },
          ),
        ),
      ];

      List<GroupItemOptions> options7 = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.dns,
            tips: "dns",
            onPush: () async {
              await showClashSettingsDNS(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.hosts,
            tips: "hosts",
            onPush: () async {
              await showClashSettingsHosts(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.ntp,
            tips: "ntp",
            onPush: () async {
              await showClashSettingsNTP(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.tls,
            tips: "tls",
            onPush: () async {
              await showClashSettingsTLS(context);
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.sniffer,
            tips: "sniffer",
            onPush: () async {
              await showClashSettingsSniffer(context);
            },
          ),
        ),
      ];
      if (currentPatch.id.isEmpty ||
          currentPatch.id == kProfilePatchBuildinOverwrite) {
        groups.addAll([
          GroupItem(name: tcontext.meta.sectionCoreProtocol, options: options5),
          GroupItem(name: tcontext.meta.sectionCoreServices, options: options7),
        ]);
      }
      groups.add(GroupItem(name: tcontext.meta.sectionReset, options: options0));

      return groups;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("coreSettings"),
        builder: (context) => GroupScreen(
          title: tcontext.meta.settingCore,
          getOptions: getOptions,
          onDone: (context) async {
            final profile = ProfileManager.getCurrent();
            final currentPatch = ProfilePatchManager.getCurrent();
            List<String>? appendRules =
                Platform.isIOS && profile?.appendApplePushRules == true
                ? ProfilePatchManager.appendRulesApplePush()
                : null;
            final result = await ClashSettingManager.getPatchContent(
              profile?.id ?? "",
              currentPatch.id.isEmpty ||
                  currentPatch.id == kProfilePatchBuildinOverwrite,
              profile != null && profile.overwriteRules
                  ? (profile.overwriteProxyGroups
                        ? profile.rulesForProxyGroups
                        : profile.rules)
                  : null,
              profile != null && profile.overwriteProxyGroups
                  ? profile.proxyGroups
                  : null,
              appendRules,
            );
            if (!context.mounted) {
              return false;
            }
            if (result.error != null) {
              DialogUtils.showAlertDialog(context, result.error!.message);
              return false;
            }
            Navigator.push(
              context,
              MaterialPageRoute(
                settings: FileViewScreen.routSettings(),
                builder: (context) => FileViewScreen(
                  title: PathUtils.serviceCorePatchFinalFileName(),
                  content: result.data!,
                ),
              ),
            );

            return false;
          },
          onDoneIcon: Icons.file_present,
          onDoneTooltip: tcontext.meta.previewFinalConfig,
        ),
      ),
    );
    ClashSettingManager.save();
    ProfilePatchManager.save();
    ProfileManager.save();
  }

  static Future<void> showClashSettingsLanAccess(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();

      List<GroupItemOptions> options = [
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.overwrite,
            switchValue: setting.AllowLan != null,
            onSwitch: (bool value) async {
              setting.AllowLan = value ? false : null;
              if (!value) {
                setting.Authentication = null;
              }
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.enable,
            tips: "allow-lan",
            switchValue: setting.AllowLan == true,
            onSwitch: setting.AllowLan == null
                ? null
                : (bool value) async {
                    setting.AllowLan = value;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.authentication,
            tips: "authentication",
            text: (setting.Authentication != null &&
                    setting.Authentication!.isNotEmpty)
                ? setting.Authentication!.first
                : null,
            hint: "username:password",
            readOnly: setting.AllowLan != true,
            textWidthPercent: 0.5,
            onChanged: setting.AllowLan != true
                ? null
                : (String value) {
                    setting.Authentication = value.isEmpty ? null : [value];
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "skip-auth-prefixes",
            tips: "skip-auth-prefixes\n跳过局域网代理鉴权（用户名/密码）的 IP CIDR 网段（如 127.0.0.1/32）。",
            onPush: setting.AllowLan != true
                ? null
                : () async {
                    setting.SkipAuthPrefixes ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings("SkipAuthPrefixes"),
                        builder: (context) => ListAddScreen(
                          title: "skip-auth-prefixes",
                          data: setting.SkipAuthPrefixes!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "lan-allowed-ips",
            tips: "lan-allowed-ips\n允许连接局域网代理端口的 IP CIDR 白名单（留空默认允许所有）。",
            onPush: setting.AllowLan != true
                ? null
                : () async {
                    setting.LanAllowedIPs ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings("LanAllowedIPs"),
                        builder: (context) => ListAddScreen(
                          title: "lan-allowed-ips",
                          data: setting.LanAllowedIPs!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "lan-disallowed-ips",
            tips: "lan-disallowed-ips\n禁止连接局域网代理端口的 IP CIDR 黑名单。",
            onPush: setting.AllowLan != true
                ? null
                : () async {
                    setting.LanDisAllowedIPs ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings("LanDisAllowedIPs"),
                        builder: (context) => ListAddScreen(
                          title: "lan-disallowed-ips",
                          data: setting.LanDisAllowedIPs!,
                        ),
                      ),
                    );
                  },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("lanAccess"),
        builder: (context) => GroupScreen(
          title: tcontext.meta.allowLanAccess,
          getOptions: getOptions,
        ),
      ),
    );
    await ClashSettingManager.save();
  }

  static Future<void> showClashSettingsTUN(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();

      var tun = setting.Tun!;
      var extensions = setting.Extension!;
      final tunStacks = ClashTunStack.toList();
      final tunTuples = ClashTunStack.toTupleList(context);
      final tunDescriptions = ClashTunStack.getDescriptions(context);
      List<GroupItemOptions> options = [
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.overwrite,
            switchValue: tun.OverWrite,
            onSwitch: (bool value) async {
              tun.OverWrite = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.enable,
            tips: "enable",
            switchValue: tun.Enable,
            onSwitch: tun.OverWrite != true
                ? null
                : (bool value) async {
                    tun.Enable = value;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.tun.inet4Address,
            readOnly: tun.OverWrite != true || tun.Enable != true,
            text: tun.Inet4Address?.first ?? ClashSettingManager.iNet4Address,
            textWidthPercent: 0.6,
            onChanged: (String value) {
              final parts = value.trim().split('/');
              if (parts.length != 2) {
                return;
              }
              if (!NetworkUtils.isIpv4(parts[0])) {
                return;
              }
              final prefix = int.tryParse(parts[1]);
              if (prefix == null || prefix < 0 || prefix > 32) {
                return;
              }
              tun.Inet4Address = [value.trim()];
            },
          ),
        ),
        GroupItemOptions(
          stringPickerOptions: GroupItemStringPickerOptions(
            name: tcontext.tun.stack,
            tips: "stack",
            selected: tunStacks.contains(tun.Stack)
                ? tun.Stack
                : tunStacks.first,
            tupleStrings: tunTuples,
            descriptions: tunDescriptions,
            onPicker: tun.OverWrite != true || tun.Enable != true
                ? null
                : (String? selected) async {
                    tun.Stack = selected;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: "MTU",
            tips: tcontext.meta.tunMtuTips,
            hint: "1280-9000",
            readOnly: tun.OverWrite != true || tun.Enable != true,
            keyboardType: TextInputType.number,
            text: tun.MTU?.toString() ?? "1500",
            textWidthPercent: 0.6,
            onChanged: (String value) {
              final mtu = int.tryParse(value.trim());
              if (mtu == null || mtu < 1280 || mtu > 9000) {
                return;
              }
              tun.MTU = mtu;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.tun.dnsHijack,
            tips: "dns-hijack",
            switchValue: tun.DNSHijack?.isNotEmpty,
            onSwitch: tun.OverWrite != true || tun.Enable != true
                ? null
                : (bool value) async {
                    tun.DNSHijack = value
                        ? [ClashSettingManager.dnsHijack]
                        : [];
                  },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.tun.strictRoute,
            tips: "strict-route",
            switchValue: tun.StrictRoute,
            onSwitch: tun.OverWrite != true || tun.Enable != true
                ? null
                : (bool value) async {
                    tun.StrictRoute = value;
                  },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.endpointIndependentNat,
            tips: "endpoint-independent-nat",
            switchValue: tun.EndpointIndependentNat,
            onSwitch: tun.OverWrite != true || tun.Enable != true
                ? null
                : (bool value) async {
                    tun.EndpointIndependentNat = value;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.udpTimeout,
            tips: "udp-timeout",
            text: tun.UDPTimeout?.toString() ?? "",
            textWidthPercent: 0.4,
            readOnly: tun.OverWrite != true || tun.Enable != true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              tun.UDPTimeout = int.tryParse(value);
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.tun.icmpForward,
            tips: "disable-icmp-forwarding",
            switchValue: tun.DisableICMPForwarding != true,
            onSwitch: tun.OverWrite != true || tun.Enable != true
                ? null
                : (bool value) async {
                    tun.DisableICMPForwarding = !value;
                  },
          ),
        ),
        if (Platform.isLinux) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "gso",
              tips: "gso\n启用 Linux 通用分段卸载（Generic Segmentation Offload），可提升高吞吐 TUN 性能。",
              switchValue: tun.GSO ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      tun.GSO = value;
                    },
            ),
          ),
          GroupItemOptions(
            textFormFieldOptions: GroupItemTextFieldOptions(
              name: "gso-max-size",
              tips: "gso-max-size\nGSO 最大数据包字节数（默认 65536）。",
              text: tun.GSOMaxSize?.toString() ?? "",
              textWidthPercent: 0.4,
              readOnly: tun.OverWrite != true || tun.Enable != true,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (String value) {
                tun.GSOMaxSize = int.tryParse(value);
              },
            ),
          ),
        ],
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "route-address",
            tips: "route-address\n自定义需要导入 TUN 的 IP CIDR 网段（如 0.0.0.0/0、::/0）。留空使用默认全路由。",
            onPush: tun.OverWrite != true || tun.Enable != true
                ? null
                : () async {
                    tun.RouteAddress ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings("TunRouteAddress"),
                        builder: (context) => ListAddScreen(
                          title: "route-address",
                          data: tun.RouteAddress!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        if (!Platform.isIOS)
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: "route-exclude-address",
              tips: "route-exclude-address\n排除不走 TUN 的 IP CIDR 网段（如内网网段 192.168.0.0/16）。",
              onPush: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : () async {
                      tun.RouteExcludeAddress ??= [];
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          settings: ListAddScreen.routSettings(
                            "TunRouteExcludeAddress",
                          ),
                          builder: (context) => ListAddScreen(
                            title: "route-exclude-address",
                            data: tun.RouteExcludeAddress!,
                          ),
                        ),
                      );
                    },
            ),
          ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "include-interface",
            tips: "include-interface\n仅接管指定网卡名称的流量（如 eth0、wlan0）。",
            onPush: tun.OverWrite != true || tun.Enable != true
                ? null
                : () async {
                    tun.IncludeInterface ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings(
                          "TunIncludeInterface",
                        ),
                        builder: (context) => ListAddScreen(
                          title: "include-interface",
                          data: tun.IncludeInterface!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "exclude-interface",
            tips: "exclude-interface\n排除指定网卡名称，不将其流量导入 TUN。",
            onPush: tun.OverWrite != true || tun.Enable != true
                ? null
                : () async {
                    tun.ExcludeInterface ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings(
                          "TunExcludeInterface",
                        ),
                        builder: (context) => ListAddScreen(
                          title: "exclude-interface",
                          data: tun.ExcludeInterface!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        if (Platform.isAndroid || Platform.isLinux) ...[
          GroupItemOptions(
            textFormFieldOptions: GroupItemTextFieldOptions(
              name: "include-uid",
              tips: "include-uid\n仅代理指定系统 UID 的流量（多个用英文逗号分隔，如 1000,1001）。",
              text: tun.IncludeUID?.join(",") ?? "",
              textWidthPercent: 0.45,
              readOnly: tun.OverWrite != true || tun.Enable != true,
              onChanged: (String value) {
                final parsed = value
                    .split(",")
                    .map((e) => int.tryParse(e.trim()))
                    .whereType<int>()
                    .toList();
                tun.IncludeUID = parsed.isEmpty ? null : parsed;
              },
            ),
          ),
          GroupItemOptions(
            textFormFieldOptions: GroupItemTextFieldOptions(
              name: "exclude-uid",
              tips: "exclude-uid\n排除指定系统 UID 不走代理（多个用英文逗号分隔）。",
              text: tun.ExcludeUID?.join(",") ?? "",
              textWidthPercent: 0.45,
              readOnly: tun.OverWrite != true || tun.Enable != true,
              onChanged: (String value) {
                final parsed = value
                    .split(",")
                    .map((e) => int.tryParse(e.trim()))
                    .whereType<int>()
                    .toList();
                tun.ExcludeUID = parsed.isEmpty ? null : parsed;
              },
            ),
          ),
        ],
        if (Platform.isIOS || Platform.isMacOS) ...[
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "include-all-networks",
              tips: "includeAllNetworks (iOS / macOS)\n将所有网络流量强制路由进 NetworkExtension 隧道（可能导致部分系统服务异常）。",
              switchValue: extensions.Tun.includeAllNetworks ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.includeAllNetworks = value;
                    },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "exclude-local-networks",
              tips: "excludeLocalNetworks (iOS / macOS)\n排除局域网流量（AirPlay、隔空投送、本地打印等），保持局域网直连。",
              switchValue: extensions.Tun.excludeLocalNetworks ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.excludeLocalNetworks = value;
                    },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "exclude-cellular-services",
              tips: "excludeCellularServices (iOS / macOS)\n排除运营商蜂窝服务（如 VoWiFi、短信、运营商鉴权）不经过 VPN。",
              switchValue: extensions.Tun.excludeCellularServices ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.excludeCellularServices = value;
                    },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "exclude-apns",
              tips: "excludeApns (iOS / macOS)\n排除 Apple 推送通知服务（APNs），确保后台消息推送及时到达。",
              switchValue: extensions.Tun.excludeApns ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.excludeApns = value;
                    },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "exclude-device-communication",
              tips: "excludeDeviceCommunication (iOS / macOS)\n排除设备间点对点通信流量（如隔空投送、通用控制）。",
              switchValue: extensions.Tun.excludeDeviceCommunication ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.excludeDeviceCommunication = value;
                    },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "enforce-routes",
              tips: "enforceRoutes (iOS / macOS)\n强制优先使用隧道路由表，防止流量泄漏到其他接口。",
              switchValue: extensions.Tun.enforceRoutes ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.enforceRoutes = value;
                    },
            ),
          ),
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: "auto-route-use-sub-ranges-by-default",
              tips: "autoRouteUseSubRangesByDefault (iOS / macOS)\n使用细分子网段路由（替代 0.0.0.0/0），提高与系统路由共存的兼容性。",
              switchValue: extensions.Tun.autoRouteUseSubRangesByDefault ?? false,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.autoRouteUseSubRangesByDefault = value;
                    },
            ),
          ),
        ],
      ];
      List<GroupItemOptions> options1 = [];
      if (Platform.isAndroid) {
        options1.addAll([
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.tun.allowBypass,
              switchValue: extensions.Tun.httpProxy.AllowBypass,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.httpProxy.AllowBypass = value;
                    },
            ),
          ),
        ]);
      }
      if (Platform.isAndroid || Platform.isIOS) {
        options1.addAll([
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.tun.appendHttpProxy,
              switchValue: extensions.Tun.httpProxy.Enable,
              onSwitch: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : (bool value) async {
                      extensions.Tun.httpProxy.Enable = value;
                      extensions.Tun.httpProxy.Server = value
                          ? "127.0.0.1"
                          : null;
                      extensions.Tun.httpProxy.ServerPort = value
                          ? setting.MixedPort
                          : null;
                    },
            ),
          ),
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: tcontext.tun.bypassHttpProxyDomain,
              onPush: tun.OverWrite != true || tun.Enable != true
                  ? null
                  : () async {
                      extensions.Tun.httpProxy.BypassDomain ??= [];
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          settings: ListAddScreen.routSettings(
                            "HttpProxyBypassDomain",
                          ),
                          builder: (context) => ListAddScreen(
                            title: tcontext.tun.bypassHttpProxyDomain,
                            data: extensions.Tun.httpProxy.BypassDomain!,
                          ),
                        ),
                      );
                    },
            ),
          ),
        ]);
      }
      if (Platform.isIOS) {
        options1.addAll([
          GroupItemOptions(
            switchOptions: GroupItemSwitchOptions(
              name: tcontext.meta.hideVpn,
              tips: tcontext.meta.hideVpnTips,
              switchValue: tun.RouteExcludeAddress?.contains("0.0.0.0/31"),
              onSwitch: (bool value) async {
                tun.RouteExcludeAddress = value
                    ? ["0.0.0.0/31", "::/127"]
                    : null;
              },
            ),
          ),
        ]);
      }

      return [
        GroupItem(options: options),
        if (options1.isNotEmpty) GroupItem(options: options1),
      ];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("tun"),
        builder: (context) =>
            GroupScreen(title: tcontext.meta.tun, getOptions: getOptions),
      ),
    );
    await ClashSettingManager.save();
  }

  static Future<void> showClashSettingsDNS(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: DnsSettingsScreen.routSettings(),
        builder: (context) => const DnsSettingsScreen(),
      ),
    );
  }

  static Future<void> showClashSettingsHosts(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();

      List<GroupItemOptions> options = [
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.overwrite,
            switchValue: setting.OverWriteHosts,
            onSwitch: (bool value) async {
              setting.OverWriteHosts = value;
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "hosts",
            tips: "hosts",
            onPush: setting.OverWriteHosts != true
                ? null
                : () async {
                    setting.Hosts ??= {};
                    List<Tuple2<String, String>> hs = [];
                    setting.Hosts!.forEach((key, value) {
                      hs.add(Tuple2(key, value));
                    });
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: MapStringAndStringAddScreen.routSettings(),
                        builder: (context) => MapStringAndStringAddScreen(
                          title: "hosts",
                          data: hs,
                        ),
                      ),
                    );
                    setting.Hosts!.clear();
                    for (var h in hs) {
                      setting.Hosts![h.item1] = h.item2;
                    }
                  },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("hosts"),
        builder: (context) =>
            GroupScreen(title: "hosts", getOptions: getOptions),
      ),
    );
    await ClashSettingManager.save();
  }

  static Future<void> showClashSettingsNTP(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();
      var ntp = setting.NTP!;
      List<GroupItemOptions> options = [
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.overwrite,
            switchValue: ntp.OverWrite,
            onSwitch: (bool value) async {
              ntp.OverWrite = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.enable,
            switchValue: ntp.Enable,
            tips: "enable",
            onSwitch: ntp.OverWrite != true
                ? null
                : (bool value) async {
                    ntp.Enable = value;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.server,
            tips: "server",
            text: ntp.Server,
            textWidthPercent: 0.5,
            hint: tcontext.meta.required,
            readOnly: ntp.OverWrite != true || ntp.Enable != true,
            onChanged: (String value) {
              ntp.Server = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.port,
            tips: "port",
            text: ntp.Port?.toString() ?? "",
            textWidthPercent: 0.5,
            hint: tcontext.meta.required,
            readOnly: ntp.OverWrite != true || ntp.Enable != true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              ntp.Port = int.tryParse(value);
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.ntpInterval,
            tips: "interval",
            text: ntp.Interval?.toString() ?? "",
            textWidthPercent: 0.4,
            readOnly: ntp.OverWrite != true || ntp.Enable != true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              ntp.Interval = int.tryParse(value);
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.ntpWriteToSystem,
            tips: "write-to-system",
            switchValue: ntp.WriteToSystem,
            onSwitch: ntp.OverWrite != true || ntp.Enable != true
                ? null
                : (bool value) async {
                    ntp.WriteToSystem = value;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: "dialer-proxy",
            tips: "dialer-proxy\n指定用于发起 NTP 对时请求的出站代理/策略组名称（留空直连）。",
            text: ntp.DialerProxy ?? "",
            textWidthPercent: 0.5,
            readOnly: ntp.OverWrite != true || ntp.Enable != true,
            onChanged: (String value) {
              ntp.DialerProxy = value.trim().isEmpty ? null : value.trim();
            },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("ntp"),
        builder: (context) =>
            GroupScreen(title: tcontext.meta.ntp, getOptions: getOptions),
      ),
    );
    await ClashSettingManager.save();
  }

  static Future<void> showClashSettingsTLS(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();
      var tls = setting.TLS!;
      List<GroupItemOptions> options = [
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.overwrite,
            switchValue: tls.OverWrite,
            onSwitch: (bool value) async {
              tls.OverWrite = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.tls.certificate,
            tips: "certificate",
            text: tls.Certificate,
            textWidthPercent: 0.5,
            readOnly: tls.OverWrite != true,
            onChanged: (String value) {
              tls.Certificate = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.tls.privateKey,
            tips: "private-key",
            text: tls.PrivateKey,
            textWidthPercent: 0.5,
            readOnly: tls.OverWrite != true,
            onChanged: (String value) {
              tls.PrivateKey = value;
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.tls.customTrustCert,
            tips: "custom-certifactes",
            onPush: tls.OverWrite != true
                ? null
                : () async {
                    tls.CustomTrustCert ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings("CustomTrustCert"),
                        builder: (context) => ListAddScreen(
                          title: tcontext.tls.customTrustCert,
                          data: tls.CustomTrustCert!,
                        ),
                      ),
                    );
                  },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("tls"),
        builder: (context) =>
            GroupScreen(title: tcontext.meta.tls, getOptions: getOptions),
      ),
    );
    await ClashSettingManager.save();
  }

  static Future<void> showClashSettingsSniffer(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();
      var sniffer = setting.Sniffer!;
      List<GroupItemOptions> options = [
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.overwrite,
            switchValue: sniffer.OverWrite,
            onSwitch: (bool value) async {
              sniffer.OverWrite = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.enable,
            tips: "enable",
            switchValue: sniffer.Enable,
            onSwitch: sniffer.OverWrite != true
                ? null
                : (bool value) async {
                    sniffer.Enable = value;
                  },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.sniffer.overrideDest,
            tips: "override-destination",
            switchValue: sniffer.OverrideDest,
            onSwitch: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : (bool value) async {
                    sniffer.OverrideDest = value;
                  },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.forceDnsMapping,
            tips: "force-dns-mapping",
            switchValue: sniffer.ForceDnsMapping,
            onSwitch: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : (bool value) async {
                    sniffer.ForceDnsMapping = value;
                  },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.parsePureIp,
            tips: "parse-pure-ip",
            switchValue: sniffer.ParsePureIp,
            onSwitch: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : (bool value) async {
                    sniffer.ParsePureIp = value;
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "force-domain",
            tips: "force-domain\n强制执行域名嗅探的域名列表（即使已有映射也重新嗅探）。",
            onPush: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : () async {
                    sniffer.ForceDomain ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings(
                          "SnifferForceDomain",
                        ),
                        builder: (context) => ListAddScreen(
                          title: "force-domain",
                          data: sniffer.ForceDomain!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "skip-domain",
            tips: "skip-domain\n跳过嗅探的域名列表（如米家、Apple 推送等易受干扰域名）。",
            onPush: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : () async {
                    sniffer.SkipDomain ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings(
                          "SnifferSkipDomain",
                        ),
                        builder: (context) => ListAddScreen(
                          title: "skip-domain",
                          data: sniffer.SkipDomain!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "skip-src-address",
            tips: "skip-src-address\n跳过嗅探的源 IP CIDR 网段列表。",
            onPush: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : () async {
                    sniffer.SkipSrcAddress ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings(
                          "SnifferSkipSrcAddress",
                        ),
                        builder: (context) => ListAddScreen(
                          title: "skip-src-address",
                          data: sniffer.SkipSrcAddress!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "skip-dst-address",
            tips: "skip-dst-address\n跳过嗅探的目标 IP CIDR 网段列表。",
            onPush: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : () async {
                    sniffer.SkipDstAddress ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings(
                          "SnifferSkipDstAddress",
                        ),
                        builder: (context) => ListAddScreen(
                          title: "skip-dst-address",
                          data: sniffer.SkipDstAddress!,
                        ),
                      ),
                    );
                  },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: "port-whitelist",
            tips: "port-whitelist\n仅对指定端口或端口范围启用嗅探（如 80、443、8080-8880）。",
            onPush: sniffer.OverWrite != true || sniffer.Enable != true
                ? null
                : () async {
                    sniffer.Ports ??= [];
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: ListAddScreen.routSettings("SnifferPorts"),
                        builder: (context) => ListAddScreen(
                          title: "port-whitelist",
                          data: sniffer.Ports!,
                        ),
                      ),
                    );
                  },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("sniffer"),
        builder: (context) =>
            GroupScreen(title: tcontext.meta.sniffer, getOptions: getOptions),
      ),
    );
    await ClashSettingManager.save();
  }

  static Future<void> showClashSettingsDiversionTemplates(
    BuildContext context,
  ) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      List<GroupItemOptions> options = [
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.ruleProviders,
            tips: "rule-providers",
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: RuleProvidersScreen.routSettings(),
                  builder: (context) => RuleProvidersScreen(),
                ),
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.dns.geoAssetsTitle,
            tips: "geoip/geosite",
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: GeoAssetsScreen.routSettings(),
                  builder: (context) => const GeoAssetsScreen(),
                ),
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.ruleTemplates,
            tips: "rules",
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: RuleTemplatesScreen.routSettings(),
                  builder: (context) => RuleTemplatesScreen(),
                ),
              );
            },
          ),
        ),
        GroupItemOptions(
          pushOptions: GroupItemPushOptions(
            name: tcontext.meta.proxyGroupsTemplates,
            tips: "proxy-groups",
            onPush: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: ProxyGroupsTemplatesScreen.routSettings(),
                  builder: (context) => ProxyGroupsTemplatesScreen(),
                ),
              );
            },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("diversionTemplates"),
        builder: (context) => GroupScreen(
          title: tcontext.meta.diversionTemplates,
          getOptions: getOptions,
        ),
      ),
    );
  }

  static Future<void> showClashSettingsGEORuleset(BuildContext context) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      var setting = ClashSettingManager.getConfig();
      var ruleset = setting.Extension!.Ruleset;
      List<GroupItemOptions> options = [
        GroupItemOptions(
          timerIntervalPickerOptions: GroupItemTimerIntervalPickerOptions(
            name: tcontext.meta.updateInterval,
            duration: Duration(
              seconds: ruleset.UpdateInterval ?? 2 * 24 * 3600,
            ),
            showMinutes: false,
            showSeconds: false,
            showDisable: false,
            onPicker: (bool canceled, Duration? duration) async {
              if (canceled) {
                return;
              }
              if (duration == null) {
                return;
              }
              ruleset.UpdateInterval = duration.inSeconds;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.geoDownloadByProxy,
            switchValue: ruleset.EnableProxy,
            onSwitch: ruleset.UpdateInterval == null
                ? null
                : (bool value) async {
                    ruleset.EnableProxy = value;
                  },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: "GeoSite",
            text: ruleset.GeoSiteUrl,
            textWidthPercent: 0.6,
            onChanged: (String value) {
              ruleset.GeoSiteUrl = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: "GeoIp",
            text: ruleset.GeoIpUrl,
            textWidthPercent: 0.6,
            onChanged: (String value) {
              ruleset.GeoIpUrl = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: "ASN",
            text: ruleset.AsnUrl,
            textWidthPercent: 0.6,
            onChanged: (String value) {
              ruleset.AsnUrl = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.geodataMode,
            tips: "geodata-mode",
            switchValue: ClashSettingManager.getConfig().GeodataMode,
            onSwitch: (bool value) async {
              ClashSettingManager.getConfig().GeodataMode = value;
            },
          ),
        ),
        GroupItemOptions(
          switchOptions: GroupItemSwitchOptions(
            name: tcontext.meta.geoAutoUpdate,
            tips: "geo-auto-update",
            switchValue: ClashSettingManager.getConfig().GeoAutoUpdate,
            onSwitch: (bool value) async {
              ClashSettingManager.getConfig().GeoAutoUpdate = value;
            },
          ),
        ),
        GroupItemOptions(
          textFormFieldOptions: GroupItemTextFieldOptions(
            name: tcontext.meta.geoUpdateInterval,
            tips: "geo-update-interval",
            text:
                ClashSettingManager.getConfig().GeoUpdateInterval?.toString() ??
                "",
            textWidthPercent: 0.4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (String value) {
              ClashSettingManager.getConfig().GeoUpdateInterval = int.tryParse(
                value,
              );
            },
          ),
        ),
      ];

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("geo"),
        builder: (context) =>
            GroupScreen(title: "Geo RuleSet", getOptions: getOptions),
      ),
    );
    await ClashSettingManager.save();
  }

  static bool canShowVpnProvider(BoardProviderConfig provider) {
    return provider.homeUrl.isNotEmpty ||
        provider.clientServiceUrl.isNotEmpty ||
        provider.subscriptionChannelUrl.isNotEmpty;
  }

  static Future<void> showVpnProvider(
    BuildContext context,
    BoardProviderConfig provider,
    BoardSession? session,
  ) async {
    final tcontext = Translations.of(context);
    bool notice =
        BoardProviderNoticeManager.getFirstUnread(provider.id) != null;
    var widgets = [
      ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(provider.name)],
        ),
      ),
      if (provider.homeUrl.isNotEmpty) ...[
        ListTile(
          leading: const Icon(Icons.home_outlined),
          title: Text(tcontext.meta.homePage),
          onTap: () async {
            Navigator.pop(context);
            //UrlLauncherUtils.loadUrl(provider.homeUrl);
            WebviewHelper.loadUrl(
              context,
              provider.homeUrl,
              "homeUrl",
              title: tcontext.meta.homePage,
              useInappWebViewForPC: true,
              inappWebViewOpenExternal: true,
              headers: session?.headers(),
              cookies: session?.cookies(),
              localStorage: session?.localStorage(),
            );
          },
        ),
      ],
      if (provider.clientServiceUrl.isNotEmpty) ...[
        ListTile(
          leading: const Icon(Icons.contact_support_outlined),
          title: Text(tcontext.meta.onlineCustomerService),
          onTap: () async {
            Navigator.pop(context);
            UrlLauncherUtils.loadUrl(provider.clientServiceUrl);
          },
        ),
      ],
      if (provider.subscriptionChannelUrl.isNotEmpty) ...[
        ListTile(
          leading: const Icon(Icons.message_outlined),
          title: Text(tcontext.meta.subscriptionChannel),
          onTap: () async {
            Navigator.pop(context);
            UrlLauncherUtils.loadUrl(provider.subscriptionChannelUrl);
          },
        ),
      ],
      ListTile(
        leading: Icon(Icons.notification_important_outlined),
        trailing: notice
            ? Icon(Icons.fiber_manual_record, color: Colors.red, size: 12)
            : null,
        title: Text(tcontext.meta.notice),
        onTap: () async {
          Navigator.pop(context);
          onTapNotice(context, provider);
        },
      ),
    ];

    showSheet(
      context: context,
      body: SizedBox(
        height: 400,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
          child: Scrollbar(
            child: ListView.separated(
              itemBuilder: (BuildContext context, int index) {
                return widgets[index];
              },
              separatorBuilder: (BuildContext context, int index) {
                return const Divider(height: 1, thickness: 0.3);
              },
              itemCount: widgets.length,
            ),
          ),
        ),
      ),
    );
  }

  static Future<void> onTapNotice(
    BuildContext context,
    BoardProviderConfig provider,
  ) async {
    final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
      BuildContext context,
      SetStateCallback? setstate,
    ) async {
      List<GroupItemOptions> options = [];
      final notices = BoardProviderNoticeManager.getNotices(provider.id);
      for (var item in notices) {
        options.add(
          GroupItemOptions(
            pushOptions: GroupItemPushOptions(
              name: item.title,
              reddot: !item.readed,
              text: item.updateTime,
              textWidthPercent: 0.65,
              onPush: () async {
                item.readed = true;
                BoardProviderNoticeManager.setReaded();
                BoardProviderNoticeManager.save();
                setstate?.call();

                if (item.url.isNotEmpty) {
                  await WebviewHelper.loadUrl(
                    context,
                    item.url,
                    "provider_notice",
                    title: item.title,
                    useInappWebViewForPC: true,
                  );
                } else {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      settings: RichtextViewScreen.routSettings(),
                      builder: (context) => RichtextViewScreen(
                        title: item.title,
                        file: "",
                        content: item.content,
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        );
      }

      return [GroupItem(options: options)];
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: GroupScreen.routSettings("notice"),
        builder: (context) =>
            GroupScreen(title: tcontext.meta.notice, getOptions: getOptions),
      ),
    );
  }
}
