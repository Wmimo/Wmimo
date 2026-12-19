// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/app_distribution.dart';
import 'package:wmimo/app/utils/app_utils.dart';
import 'package:wmimo/app/utils/auto_update_utils.dart';
import 'package:wmimo/app/utils/crypto_utils.dart';
import 'package:wmimo/app/utils/download_utils.dart';
import 'package:wmimo/app/utils/error_reporter_utils.dart';
import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/http_utils.dart';
import 'package:wmimo/app/utils/install_referrer_utils.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/platform_utils.dart';
import 'package:wmimo/app/utils/version_compare_utils.dart';
import 'package:path/path.dart' as path;

enum AutoUpdateDownloadStage {
  idle,
  downloading,
  verifying,
}

class AutoUpdateDownloadProgress {
  final AutoUpdateDownloadStage stage;
  final int receivedBytes;
  final int totalBytes;
  final double speedBytesPerSec;

  const AutoUpdateDownloadProgress({
    this.stage = AutoUpdateDownloadStage.idle,
    this.receivedBytes = 0,
    this.totalBytes = -1,
    this.speedBytesPerSec = 0,
  });

  double? get fraction =>
      totalBytes > 0 ? (receivedBytes / totalBytes).clamp(0.0, 1.0) : null;
}

enum AutoUpdateCheckStatus {
  hasNewVersion,
  alreadyLatest,
  error,
}

class AutoUpdateCheckResult {
  final AutoUpdateCheckStatus status;
  final String? errorMessage;
  final AutoUpdateCheckVersion versionCheck;

  AutoUpdateCheckResult({
    required this.status,
    this.errorMessage,
    required this.versionCheck,
  });
}

class AutoUpdateCheckVersion {
  String latestCheck = "";
  bool newVersion = false;
  String version = "";
  String url = "";

  String sha256 = "";
  Map<String, dynamic> toJson() => {
    'latest_check': latestCheck,
    'new_version': newVersion,
    "version": version,
    "url": url,
    "sha256": sha256,
  };
  void fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return;
    }
    latestCheck = map["latest_check"]?.toString() ?? "";
    newVersion = map["new_version"] == true;
    version = map["version"]?.toString() ?? "";
    url = map["url"]?.toString() ?? "";
    sha256 = map["sha256"]?.toString() ?? "";
  }

  static AutoUpdateCheckVersion fromJsonStatic(Map<String, dynamic>? map) {
    AutoUpdateCheckVersion config = AutoUpdateCheckVersion();
    config.fromJson(map);
    return config;
  }

  String getExtension() {
    if (url.isNotEmpty) {
      final cleanUrl = url.split('?').first.toLowerCase();
      if (cleanUrl.endsWith(".pkg.tar.zst")) {
        return ".pkg.tar.zst";
      }
      if (cleanUrl.endsWith(".tar.gz")) {
        return ".tar.gz";
      }
      if (cleanUrl.endsWith(".appimage")) {
        return ".AppImage";
      }
      if (cleanUrl.endsWith(".deb")) {
        return ".deb";
      }
      if (cleanUrl.endsWith(".rpm")) {
        return ".rpm";
      }
      if (cleanUrl.endsWith(".apk")) {
        return ".apk";
      }
      if (cleanUrl.endsWith(".dmg")) {
        return ".dmg";
      }
      if (cleanUrl.endsWith(".exe")) {
        return ".exe";
      }
      if (cleanUrl.endsWith(".zip")) {
        return ".zip";
      }
      final ext = path.extension(cleanUrl);
      if (ext.isNotEmpty) {
        return ext;
      }
    }
    final channelName = InstallReferrerUtils.getBuildChannelName();
    if (Platform.isAndroid) {
      return ".apk";
    } else if (Platform.isWindows) {
      return ".exe";
    } else if (Platform.isMacOS) {
      return ".dmg";
    } else if (Platform.isLinux) {
      final linuxType =
          PlatformUtils.getLinuxPackageType(channelName: channelName);
      if (linuxType == "pacman") {
        return ".pkg.tar.zst";
      } else if (linuxType == "rpm") {
        return ".rpm";
      } else if (linuxType == "appimage") {
        return ".AppImage";
      }
      return ".deb";
    }
    return "";
  }

  Future<String> getDownloadPath() async {
    String ext = getExtension();
    if (ext.isEmpty) {
      return "";
    }
    final newPath = path.join(await PathUtils.cacheDir(), version);
    return "$newPath$ext";
  }

  void clear() {
    latestCheck = "";
    newVersion = false;
    version = "";
    url = "";
    sha256 = "";
  }
}

class AutoUpdateManager {
  static final List<void Function()> onEventCheck = [];
  static Timer? _timerChecker;
  static bool _checking = false;
  static bool _downloading = false;
  static HttpCancelToken? _activeCancelToken;
  static String? _lastDownloadError;
  static bool _lastDownloadCancelled = false;
  static final ValueNotifier<AutoUpdateDownloadProgress> downloadProgress =
      ValueNotifier<AutoUpdateDownloadProgress>(
        const AutoUpdateDownloadProgress(),
      );
  static Duration _duration = const Duration(hours: 3);
  static DateTime? _lastCheck;
  static final AutoUpdateCheckVersion _versionCheck = AutoUpdateCheckVersion();

  static String? get lastDownloadError => _lastDownloadError;
  static bool get lastDownloadCancelled => _lastDownloadCancelled;

  static void cancelDownload() {
    _lastDownloadCancelled = true;
    _activeCancelToken?.cancel();
  }

  static bool isSupport() {
    if (AppDistribution.isFdroid) {
      return false;
    }
    return Platform.isWindows ||
        Platform.isAndroid ||
        Platform.isMacOS ||
        Platform.isLinux;
  }

  static List<String> updateChannels() {
    return ["beta", "stable"];
  }

  static Future<void> init() async {
    if (AppDistribution.isFdroid) {
      _versionCheck.clear();
      return;
    }
    await load();
    String version = AppUtils.getBuildinVersion();

    if (VersionCompareUtils.compareVersion(version, _versionCheck.version) >=
        0) {
      if (_versionCheck.version.isNotEmpty) {
        if (isSupport()) {
          String downloadPath = await _versionCheck.getDownloadPath();
          if (downloadPath.isNotEmpty) {
            final appImageEnv = Platform.environment['APPIMAGE'] ?? '';
            final isRunningFromDownload =
                (appImageEnv.isNotEmpty &&
                    path.equals(
                      File(downloadPath).absolute.path,
                      File(appImageEnv).absolute.path,
                    )) ||
                path.equals(
                  File(downloadPath).absolute.path,
                  File(Platform.resolvedExecutable).absolute.path,
                );
            if (!isRunningFromDownload) {
              Future.delayed(const Duration(seconds: 10), () async {
                await FileUtils.deletePath(downloadPath);
                await FileUtils.deletePath("$downloadPath.tmp");
              });
            }
          }
        }
      }

      _versionCheck.clear();

      save();
    }
  }

  static Future<void> uninit() async {
    _timerChecker?.cancel();
    _timerChecker = null;
  }

  static void updateChannelChanged() {
    _versionCheck.clear();
    _check();
  }

  static bool isDownloading() {
    return _downloading;
  }

  static Completer<AutoUpdateCheckResult>? _activeCheckCompleter;

  static Future<AutoUpdateCheckResult> check({bool force = false}) async {
    if (AppDistribution.isFdroid) {
      _versionCheck.clear();
      return AutoUpdateCheckResult(
        status: AutoUpdateCheckStatus.alreadyLatest,
        versionCheck: _versionCheck,
      );
    }
    if (_checking && _activeCheckCompleter != null) {
      return _activeCheckCompleter!.future;
    }
    if (force) {
      _versionCheck.latestCheck = "";
    }
    return await _check(manual: force);
  }

  static AutoUpdateCheckVersion getVersionCheck() {
    return _versionCheck;
  }

  static Future<void> load() async {
    String filePath = await PathUtils.autoUpdateFilePath();
    var file = File(filePath);
    bool exists = await file.exists();
    if (!exists) {
      return;
    }
    try {
      String content = await file.readAsString();
      if (content.isNotEmpty) {
        var config = jsonDecode(content);
        _versionCheck.fromJson(config);
        if (Platform.isLinux && _versionCheck.url.isNotEmpty) {
          final expectedType = PlatformUtils.getLinuxPackageType();
          final urlLower = _versionCheck.url.toLowerCase();
          final isMismatched = (expectedType == "pacman" &&
                  !urlLower.contains(".pkg.tar.zst") &&
                  !urlLower.contains(".pacman")) ||
              (expectedType == "deb" && !urlLower.contains(".deb")) ||
              (expectedType == "rpm" && !urlLower.contains(".rpm")) ||
              (expectedType == "appimage" && !urlLower.contains(".appimage"));
          if (isMismatched) {
            String oldPath = await _versionCheck.getDownloadPath();
            if (oldPath.isNotEmpty) {
              await FileUtils.deletePath(oldPath);
            }
            _versionCheck.clear();
            await save();
          }
        }
      }
    } catch (err) {}
  }

  static Future<void> save() async {
    String filePath = await PathUtils.autoUpdateFilePath();
    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    String content = encoder.convert(_versionCheck.toJson());
    try {
      await File(filePath).writeAsString(content, flush: true);
      if (!await FileUtils.validJsonFile(filePath)) {
        await File(filePath).writeAsString(content, flush: true);
      }
    } catch (err) {
      ErrorReporterUtils.tryReportNoSpace(err.toString());
    }
  }

  /// True only when [filePath] hashes to [expected]. An empty [expected]
  /// never verifies: an installer without a published checksum must not be
  /// installed, since Linux packages are installed as root.
  @visibleForTesting
  static Future<bool> fileMatchesSha256(String filePath, String expected) async {
    final want = expected.trim().toLowerCase();
    if (want.isEmpty) {
      return false;
    }
    final hash = await CryptoUtils.getFileSha256(filePath);
    return hash != null && hash.trim().toLowerCase() == want;
  }

  static Future<bool> _verifySha256IfAvailable(String downloadPath) async {
    if (await fileMatchesSha256(downloadPath, _versionCheck.sha256)) {
      return true;
    }
    await FileUtils.deletePath(downloadPath);
    return false;
  }

  static Future<String?> checkReplace() async {
    if (!isSupport()) {
      return null;
    }
    if (_versionCheck.version.isEmpty) {
      return null;
    }
    String version = AppUtils.getBuildinVersion();
    String downloadPath = await _versionCheck.getDownloadPath();
    if (downloadPath.isEmpty) {
      return null;
    }
    if (VersionCompareUtils.compareVersion(version, _versionCheck.version) <
        0) {
      var file = File(downloadPath);
      bool exist = await file.exists();
      if (exist) {
        final verified = await _verifySha256IfAvailable(downloadPath);
        if (!verified) {
          return null;
        }
        await _sanitizeMacOSInstaller(downloadPath);
        return downloadPath;
      }
    }

    return null;
  }

  /// Whether a check at [last] is recent enough to skip a new one. A [last]
  /// in the future (clock or time zone moved back) counts as expired, so
  /// automatic checks cannot be stalled until the clock catches up.
  @visibleForTesting
  static bool isWithinCheckInterval(
    DateTime last,
    DateTime now,
    Duration interval,
  ) {
    final elapsed = now.difference(last);
    return !elapsed.isNegative && elapsed < interval;
  }

  /// Whether [filename] is an installer (or an interrupted download of one)
  /// left in the cache by an earlier version.
  @visibleForTesting
  static bool isStaleInstallerName(String filename, String ext) {
    final name = filename.toLowerCase();
    final e = ext.toLowerCase();
    if (!name.endsWith(e) && !name.endsWith('$e.tmp')) {
      return false;
    }
    return name.contains("wmimo") ||
        name.startsWith("1.") ||
        name.startsWith("2.");
  }

  static Future<void> _cleanupOldInstallers(String dirPath, String ext) async {
    final normalizedExt = ext.toLowerCase();
    final dir = Directory(dirPath);
    if (!await dir.exists()) {
      return;
    }
    try {
      await for (final entity in dir.list(followLinks: false)) {
        if (entity is! File) {
          continue;
        }
        if (isStaleInstallerName(path.basename(entity.path), normalizedExt)) {
          await FileUtils.deletePath(entity.path);
        }
      }
    } catch (err) {
      Log.w(
        "AutoUpdateManager._cleanupOldInstallers exception ${err.toString()}",
      );
    }
  }

  static Future<bool> download({bool force = false}) async {
    if (!force && !SettingManager.getConfig().autoDownloadUpdatePkg) {
      return false;
    }
    if (!isSupport()) {
      return false;
    }
    if (PathUtils.portableMode()) {
      _lastDownloadError = "portable_mode";
      return false;
    }
    if (_versionCheck.version.isEmpty || _versionCheck.url.isEmpty) {
      return false;
    }
    if (_downloading) {
      return false;
    }
    _lastDownloadError = null;
    _lastDownloadCancelled = false;
    if (_versionCheck.sha256.trim().isEmpty) {
      _lastDownloadError = "missing SHA-256 checksum";
      return false;
    }

    List<int?> ports = await VPNService.getPortsByPrefer(true);
    String version = AppUtils.getBuildinVersion();
    if (VersionCompareUtils.compareVersion(version, _versionCheck.version) <
        0) {
      String downloadPath = await _versionCheck.getDownloadPath();
      if (downloadPath.isEmpty) {
        return false;
      }
      if (await File(downloadPath).exists()) {
        final verified = await _verifySha256IfAvailable(downloadPath);
        if (verified) {
          await _sanitizeMacOSInstaller(downloadPath);
          return true;
        }
      }
      String dir = await PathUtils.cacheDir();
      final ext = _versionCheck.getExtension();
      if (ext.isEmpty) {
        return false;
      }
      await _cleanupOldInstallers(dir, ext);
      Uri? uri = Uri.tryParse(_versionCheck.url);
      if (uri == null || (!uri.isScheme("https") && !uri.isScheme("file"))) {
        _lastDownloadError = "invalid download url";
        return false;
      }
      _downloading = true;
      final cancelToken = HttpCancelToken();
      _activeCancelToken = cancelToken;
      downloadProgress.value = const AutoUpdateDownloadProgress(
        stage: AutoUpdateDownloadStage.downloading,
      );
      try {
        late ReturnResult<HttpHeaders> result;
        int lastReceivedBytes = 0;
        int lastTotalBytes = -1;
        for (var port in ports) {
          if (cancelToken.isCancelled) {
            result = ReturnResult(
              error: ReturnResultError("download cancelled"),
            );
            break;
          }
          var speedSampleTime = DateTime.now();
          int speedSampleBytes = 0;
          double currentSpeed = 0;
          result = await DownloadUtils.downloadWithPort(
            uri,
            downloadPath,
            null,
            false,
            port,
            timeout: const Duration(seconds: 30),
            idleTimeout: const Duration(seconds: 30),
            cancelToken: cancelToken,
            onProgress: (received, total) {
              lastReceivedBytes = received;
              lastTotalBytes = total;
              final now = DateTime.now();
              final elapsedMs = now.difference(speedSampleTime).inMilliseconds;
              if (elapsedMs >= 400) {
                final deltaBytes = received - speedSampleBytes;
                if (deltaBytes >= 0) {
                  currentSpeed = deltaBytes * 1000.0 / elapsedMs;
                }
                speedSampleTime = now;
                speedSampleBytes = received;
              }
              downloadProgress.value = AutoUpdateDownloadProgress(
                stage: AutoUpdateDownloadStage.downloading,
                receivedBytes: received,
                totalBytes: total,
                speedBytesPerSec: currentSpeed,
              );
            },
          );
          if (result.error == null) {
            break;
          }
          if (cancelToken.isCancelled ||
              result.error!.message.contains("404")) {
            break;
          }
        }

        if (cancelToken.isCancelled) {
          _lastDownloadCancelled = true;
          _lastDownloadError = "download cancelled";
          return false;
        }

        if (result.error != null) {
          _lastDownloadError = result.error!.message;
          if (result.error!.message.contains("404")) {
            _versionCheck.newVersion = false;
            _versionCheck.version = "";
            _versionCheck.url = "";
            _versionCheck.sha256 = "";

            save();
          }
          return false;
        }
        downloadProgress.value = AutoUpdateDownloadProgress(
          stage: AutoUpdateDownloadStage.verifying,
          receivedBytes: lastReceivedBytes,
          totalBytes: lastTotalBytes,
        );
        if (!await fileMatchesSha256(downloadPath, _versionCheck.sha256)) {
          await FileUtils.deletePath(downloadPath);
          _lastDownloadError = "SHA-256 verification failed";
          return false;
        }
        await _sanitizeMacOSInstaller(downloadPath);
        Future.delayed(const Duration(milliseconds: 300), () async {
          for (var callback in onEventCheck) {
            callback();
          }
        });
        return true;
      } finally {
        _downloading = false;
        if (identical(_activeCancelToken, cancelToken)) {
          _activeCancelToken = null;
        }
        downloadProgress.value = const AutoUpdateDownloadProgress();
      }
    }
    return false;
  }

  static Future<void> _sanitizeMacOSInstaller(String downloadPath) async {
    if (!Platform.isMacOS || downloadPath.isEmpty) {
      return;
    }
    final file = File(downloadPath);
    if (!await file.exists()) {
      return;
    }
    try {
      final clearResult = await Process.run("xattr", ["-c", downloadPath]);
      if (clearResult.exitCode == 0) {
        return;
      }
      Log.w(
        "AutoUpdateManager._sanitizeMacOSInstaller xattr -c failed, path=$downloadPath, exitCode=${clearResult.exitCode}, stderr=${clearResult.stderr.toString().trim()}",
      );

      final delQuarantine = await Process.run("xattr", [
        "-d",
        "com.apple.quarantine",
        downloadPath,
      ]);
      final delProvenance = await Process.run("xattr", [
        "-d",
        "com.apple.provenance",
        downloadPath,
      ]);
      if (delQuarantine.exitCode != 0 && delProvenance.exitCode != 0) {
        Log.w(
          "AutoUpdateManager._sanitizeMacOSInstaller fallback failed, path=$downloadPath, quarantineExit=${delQuarantine.exitCode}, provenanceExit=${delProvenance.exitCode}",
        );
      }
    } catch (err) {
      Log.w(
        "AutoUpdateManager._sanitizeMacOSInstaller exception ${err.toString()}",
      );
    }
  }

  static Future<AutoUpdateCheckResult> _check({bool manual = false}) async {
    if (AppDistribution.isFdroid) {
      _versionCheck.clear();
      return AutoUpdateCheckResult(
        status: AutoUpdateCheckStatus.alreadyLatest,
        versionCheck: _versionCheck,
      );
    }
    if (_checking && _activeCheckCompleter != null) {
      return _activeCheckCompleter!.future;
    }

    final completer = Completer<AutoUpdateCheckResult>();
    _activeCheckCompleter = completer;
    _checking = true;

    try {
      var last = DateTime.tryParse(_versionCheck.latestCheck);
      DateTime now = DateTime.now();
      if (last != null && !manual) {
        if (isWithinCheckInterval(last, now, _duration)) {
          unawaited(download());
          final res = AutoUpdateCheckResult(
            status: _versionCheck.newVersion
                ? AutoUpdateCheckStatus.hasNewVersion
                : AutoUpdateCheckStatus.alreadyLatest,
            versionCheck: _versionCheck,
          );
          if (!completer.isCompleted) completer.complete(res);
          return res;
        }
      }
      var autoUpdateChannel = SettingManager.getConfig().autoUpdateChannel;
      if (!updateChannels().contains(autoUpdateChannel)) {
        autoUpdateChannel = "stable";
      }
      _versionCheck.latestCheck = now.toUtc().toIso8601String();
      bool body =
          _lastCheck == null ||
          DateTime.now().difference(_lastCheck!).inHours > 12;
      ReturnResult<List<AutoupdateItem>> items =
          await AutoupdateUtils.getAutoupdate(body, channel: autoUpdateChannel);
      _lastCheck = DateTime.now();
      if (items.error != null) {
        _duration = const Duration(minutes: 10);
        save();
        final res = AutoUpdateCheckResult(
          status: AutoUpdateCheckStatus.error,
          errorMessage: items.error!.message,
          versionCheck: _versionCheck,
        );
        if (!completer.isCompleted) completer.complete(res);
        return res;
      }
      _duration = const Duration(hours: 3);
      if (items.data != null && items.data!.isNotEmpty) {
        final abis = VPNService.getABIs();

        String channel = await InstallReferrerUtils.getString();
        String version = AppUtils.getBuildinVersion();

        _versionCheck.newVersion = false;
        _versionCheck.version = "";
        _versionCheck.url = "";
        _versionCheck.sha256 = "";

        AutoupdateItem? matchedItem;
        for (var item in items.data!) {
          if (item.platform != Platform.operatingSystem) {
            continue;
          }
          if (!item.updateChannel.contains(autoUpdateChannel)) {
            continue;
          }
          if (item.version.isEmpty || item.url.isEmpty) {
            continue;
          }
          if (abis.isNotEmpty && item.abis.isNotEmpty) {
            bool hasAbi = false;
            for (var abi in abis) {
              abi = abi.trim();
              if (abi.isEmpty ||
                  item.abis.contains("*") ||
                  item.abis.contains(abi)) {
                hasAbi = true;
                break;
              }
            }
            if (!hasAbi) {
              continue;
            }
          }

          if (item.channels.contains("*") || item.channels.contains(channel)) {
            matchedItem = item;
            break;
          }
        }

        if (matchedItem == null && Platform.isLinux) {
          for (var item in items.data!) {
            if (item.platform != "linux" ||
                !item.updateChannel.contains(autoUpdateChannel)) {
              continue;
            }
            if (abis.isNotEmpty && item.abis.isNotEmpty) {
              final hasAbi = abis.any(
                (abi) =>
                    abi.trim().isEmpty ||
                    item.abis.contains("*") ||
                    item.abis.contains(abi.trim()),
              );
              if (!hasAbi) {
                continue;
              }
            }
            if (item.channels.contains("appimage")) {
              matchedItem = item;
              break;
            }
          }
        }

        if (matchedItem != null) {
          if (VersionCompareUtils.compareVersion(version, matchedItem.version) <
              0) {
            _versionCheck.newVersion = true;
            _versionCheck.version = matchedItem.version;
            _versionCheck.url = matchedItem.url;
            _versionCheck.sha256 = matchedItem.sha256;
          }
        }

        Future.delayed(const Duration(milliseconds: 300), () async {
          for (var callback in onEventCheck) {
            callback();
          }
        });
        save();
        unawaited(download());
      }

      final res = AutoUpdateCheckResult(
        status: _versionCheck.newVersion
            ? AutoUpdateCheckStatus.hasNewVersion
            : AutoUpdateCheckStatus.alreadyLatest,
        versionCheck: _versionCheck,
      );
      if (!completer.isCompleted) completer.complete(res);
      return res;
    } catch (err) {
      Log.w("AutoUpdateManager._check exception ${err.toString()}");
      final res = AutoUpdateCheckResult(
        status: AutoUpdateCheckStatus.error,
        errorMessage: err.toString(),
        versionCheck: _versionCheck,
      );
      if (!completer.isCompleted) completer.complete(res);
      return res;
    } finally {
      _checking = false;
      if (identical(_activeCheckCompleter, completer)) {
        _activeCheckCompleter = null;
      }
    }
  }
}
