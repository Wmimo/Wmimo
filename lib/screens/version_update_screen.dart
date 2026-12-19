
import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:app_installer/app_installer.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/auto_update_manager.dart';
import 'package:wmimo/app/utils/app_distribution.dart';
import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/theme_config.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/framework.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class VersionUpdateScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routSettings() {
    return const RouteSettings(name: "VersionUpdateScreen");
  }

  const VersionUpdateScreen({super.key});

  @override
  State<VersionUpdateScreen> createState() => _VersionUpdateScreenState();
}

class _VersionUpdateScreenState
    extends LasyRenderingState<VersionUpdateScreen> {
  bool _installing = false;
  bool _downloading = false;
  String? _installerPath;

  @override
  void initState() {
    super.initState();
    AutoUpdateManager.onEventCheck.add(_onUpdateEvent);
    _checkStatus();
  }

  @override
  void dispose() {
    AutoUpdateManager.onEventCheck.remove(_onUpdateEvent);
    super.dispose();
  }

  void _onUpdateEvent() {
    if (mounted) {
      _checkStatus();
    }
  }

  Future<void> _checkStatus() async {
    final path = await AutoUpdateManager.checkReplace();
    final downloading = AutoUpdateManager.isDownloading();
    if (mounted) {
      setState(() {
        _installerPath = path;
        _downloading = downloading;
      });
    }
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) {
      return "$bytes B";
    }
    final kb = bytes / 1024;
    if (kb < 1024) {
      return "${kb.toStringAsFixed(1)} KB";
    }
    final mb = kb / 1024;
    return "${mb.toStringAsFixed(1)} MB";
  }

  String _formatSpeed(double bytesPerSec) {
    if (bytesPerSec <= 0) {
      return "";
    }
    return "${_formatBytes(bytesPerSec.round())}/s";
  }

  Future<void> _openDownloadUrl() async {
    final url = AutoUpdateManager.getVersionCheck().url;
    if (url.isEmpty) {
      return;
    }
    await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  }

  Future<void> _startDownload() async {
    if (PathUtils.portableMode()) {
      await _openDownloadUrl();
      return;
    }
    setState(() {
      _downloading = true;
    });
    final success = await AutoUpdateManager.download(force: true);
    if (!mounted) return;
    if (!success) {
      setState(() {
        _downloading = false;
      });
      if (AutoUpdateManager.lastDownloadCancelled) {
        return;
      }
      final tcontext = Translations.of(context);
      final detail = AutoUpdateManager.lastDownloadError;
      final message = (detail != null && detail.isNotEmpty)
          ? "${tcontext.meta.downloadFailedTip}\n$detail"
          : tcontext.meta.downloadFailedTip;
      DialogUtils.showAlertDialog(
        context,
        message,
        showCopy: true,
      );
    } else {
      await _checkStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    var checkVersion = AutoUpdateManager.getVersionCheck();

    return Scaffold(
      appBar: AppBar(
        title: Text(tcontext.meta.autoUpdate),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: ThemeDefine.kColorBlue.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.system_update_rounded,
                    color: ThemeDefine.kColorBlue,
                    size: 38,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _installerPath != null
                      ? tcontext.VersionUpdateScreen.versionReady(
                          p: checkVersion.version,
                        )
                      : tcontext.meta.discoveredNewVersion(version: checkVersion.version),
                  style: const TextStyle(
                    fontSize: ThemeConfig.kFontSizeListItem,
                    fontWeight: ThemeConfig.kFontWeightListItem,
                    color: ThemeDefine.kColorBlue,
                  ),
                ),
                const SizedBox(height: 30),
                if (_installing) ...[
                  const SizedBox(
                    width: 28,
                    height: 28,
                    child: RepaintBoundary(
                      child: CircularProgressIndicator(
                        color: ThemeDefine.kColorGreenBright,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(tcontext.meta.preparingUpdate),
                ] else if (_installerPath != null) ...[
                  SizedBox(
                    height: 45.0,
                    width: 200,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ThemeDefine.kColorBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        await checkReplace();
                      },
                      child: Text(tcontext.VersionUpdateScreen.update),
                    ),
                  ),
                ] else if (_downloading) ...[
                  ValueListenableBuilder<AutoUpdateDownloadProgress>(
                    valueListenable: AutoUpdateManager.downloadProgress,
                    builder: (context, progress, _) {
                      final isVerifying =
                          progress.stage == AutoUpdateDownloadStage.verifying;
                      final fraction = isVerifying ? null : progress.fraction;
                      final speedText = _formatSpeed(progress.speedBytesPerSec);
                      String statusDetail = "";
                      if (isVerifying) {
                        statusDetail = "SHA-256...";
                      } else if (progress.totalBytes > 0) {
                        final pct = ((progress.fraction ?? 0) * 100)
                            .toStringAsFixed(0);
                        statusDetail =
                            "${_formatBytes(progress.receivedBytes)} / ${_formatBytes(progress.totalBytes)} ($pct%)";
                        if (speedText.isNotEmpty) {
                          statusDetail = "$statusDetail • $speedText";
                        }
                      } else if (progress.receivedBytes > 0) {
                        statusDetail = _formatBytes(progress.receivedBytes);
                        if (speedText.isNotEmpty) {
                          statusDetail = "$statusDetail • $speedText";
                        }
                      }
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 260,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: fraction,
                                minHeight: 8,
                                color: ThemeDefine.kColorBlue,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(tcontext.meta.downloadingPackage),
                          if (statusDetail.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              statusDetail,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context).hintColor,
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  if (checkVersion.url.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: _openDownloadUrl,
                      child: Text(tcontext.meta.downloadFromWeb),
                    ),
                  ],
                ] else ...[
                  SizedBox(
                    height: 45.0,
                    width: 200,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ThemeDefine.kColorBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _startDownload,
                      child: Text(tcontext.meta.downloadUpdateNow),
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (checkVersion.url.isNotEmpty)
                    TextButton(
                      onPressed: _openDownloadUrl,
                      child: Text(tcontext.meta.downloadFromWeb),
                    ),
                ],
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    if (_downloading || AutoUpdateManager.isDownloading()) {
                      AutoUpdateManager.cancelDownload();
                      setState(() {
                        _downloading = false;
                      });
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    tcontext.VersionUpdateScreen.cancel,
                    style: TextStyle(
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> checkReplace() async {
    String? installer = await AutoUpdateManager.checkReplace();
    if (!mounted) {
      return;
    }
    if (installer == null) {
      await _checkStatus();
      if (_installerPath == null) {
        await _startDownload();
      }
      return;
    }
    if (_installing) {
      return;
    }
    _installing = true;
    setState(() {});
    // The VPN is stopped so the installer can replace the running files. Once
    // the app is on its way out that is fine; on every other exit (cancelled
    // prompt, failed install, an exception) the user must get the connection
    // back, otherwise they are left offline with the app still open.
    var wasRunning = false;
    try {
      wasRunning = await VPNService.getStarted();
    } catch (err) {
      Log.w("VersionUpdateScreen.checkReplace getStarted exception $err");
    }
    var leaving = false;
    try {
      await VPNService.stop();
      if (Platform.isWindows) {
        await launchUrl(Uri.file(installer));
        await Future.delayed(const Duration(milliseconds: 500));
        leaving = true;
        await ServicesBinding.instance.exitApplication(AppExitType.required);
      } else if (Platform.isMacOS) {
        await launchUrl(Uri.file(installer));
        await Future.delayed(const Duration(milliseconds: 500));
        leaving = true;
        await ServicesBinding.instance.exitApplication(AppExitType.required);
      } else if (Platform.isAndroid && !AppDistribution.isFdroid) {
        await AppInstaller.installApk(installer);
      } else if (Platform.isLinux) {
        if (!mounted) {
          return;
        }

        final lowerInstaller = installer.toLowerCase();
        if (lowerInstaller.endsWith(".appimage")) {
          await Process.run("chmod", ["+x", installer]);
          await Process.start(installer, [], mode: ProcessStartMode.detached);
          leaving = true;
          await ServicesBinding.instance.exitApplication(AppExitType.required);
          return;
        }

        final isPacman = lowerInstaller.endsWith(".pkg.tar.zst") ||
            lowerInstaller.endsWith(".pacman");
        final isRpm = lowerInstaller.endsWith(".rpm");
        final isDeb = lowerInstaller.endsWith(".deb");

        if (isDeb && !File('/usr/bin/dpkg').existsSync()) {
          await FileUtils.deletePath(installer);
          AutoUpdateManager.getVersionCheck().clear();
          await AutoUpdateManager.save();
          if (mounted) {
            final tcontext = Translations.of(context);
            DialogUtils.showAlertDialog(
              context,
              tcontext.VersionUpdateScreen.dpkgNotFoundError,
              showCopy: true,
              showFAQ: true,
              withVersion: true,
            );
          }
          _installing = false;
          setState(() {});
          return;
        }

        List<String> installCmd;
        if (isPacman) {
          installCmd = ["pacman", "-U", "--noconfirm", installer];
        } else if (isRpm) {
          installCmd = ["rpm", "-Uvh", "--replacepkgs", installer];
        } else if (isDeb) {
          installCmd = ["dpkg", "-i", installer];
        } else {
          if (File('/usr/bin/pacman').existsSync()) {
            installCmd = ["pacman", "-U", "--noconfirm", installer];
          } else if (File('/usr/bin/rpm').existsSync()) {
            installCmd = ["rpm", "-Uvh", "--replacepkgs", installer];
          } else {
            installCmd = ["dpkg", "-i", installer];
          }
        }

        int exitCode = -1;
        bool hasPkexec = File('/usr/bin/pkexec').existsSync();
        if (hasPkexec) {
          try {
            final pkexecRes = await Process.run("pkexec", installCmd);
            exitCode = pkexecRes.exitCode;
          } catch (_) {
            hasPkexec = false;
          }
        }

        if (!hasPkexec) {
          String? password = await DialogUtils.showPasswordInputDialog(context);
          if (password == null || password.isEmpty) {
            _installing = false;
            setState(() {});
            return;
          }
          final process = await Process.start("sudo", ["-S", ...installCmd]);
          process.stdin.writeln(password);
          await process.stdin.flush();
          await process.stdin.close();
          final drainStdout = process.stdout.drain<void>();
          final drainStderr = process.stderr.drain<void>();
          exitCode = await process.exitCode;
          await Future.wait([drainStdout, drainStderr]);
        }

        if (exitCode != 0) {
          _installing = false;
          if (!mounted) {
            return;
          }
          setState(() {});
          final tcontext = Translations.of(context);
          DialogUtils.showAlertDialog(
            context,
            tcontext.meta.installFailedWithCode(
              installer: installer,
              code: exitCode.toString(),
            ),
            showCopy: true,
            showFAQ: true,
            withVersion: true,
          );
          return;
        }
        leaving = true;
        await ServicesBinding.instance.exitApplication(AppExitType.required);
      }
    } catch (err) {
      Log.w("VersionUpdateScreen.checkReplace exception ${err.toString()}");
      _installing = false;
      if (!mounted) {
        return;
      }
      DialogUtils.showAlertDialog(
        context,
        err.toString(),
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
      setState(() {});
    } finally {
      if (wasRunning && !leaving) {
        unawaited(_restoreVpn());
      }
    }
    _installing = false;
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _restoreVpn() async {
    try {
      final err = await VPNService.start(const Duration(seconds: 60));
      if (err != null) {
        Log.w("VersionUpdateScreen restore VPN failed: ${err.message}");
      }
    } catch (err) {
      Log.w("VersionUpdateScreen restore VPN exception $err");
    }
  }
}
