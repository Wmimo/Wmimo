import 'dart:async';
import 'dart:convert';
import 'dart:ffi' as ffi;
import 'dart:io';
import 'package:archive/archive_io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:yaml/yaml.dart';
import 'state.dart';

enum VpnServiceWaitType {
  done,
  timeout,
  error,
}

class VpnServiceResultError {
  final int code;
  final String message;
  VpnServiceResultError(this.code, this.message);
}

class VpnServiceWaitResult {
  final VpnServiceWaitType type;
  final VpnServiceResultError? err;
  VpnServiceWaitResult({this.type = VpnServiceWaitType.done, this.err});
}

class VpnServiceConfig {
  int control_port = 9090;
  int mixed_port = 7890;
  String mode = "rule";
  String base_dir = "";
  String work_dir = "";
  String cache_dir = "";
  String core_path = "";
  String core_path_patch = "";
  String core_path_patch_final = "";
  String core_path_script = "";
  String log_level = "info";
  String log_path = "";
  String err_path = "";
  String id = "";
  String version = "";
  String name = "";
  String secret = "";
  String install_refer = "";
  bool prepare = false;
  String profile_path = "";
  String config_file_path = "";
  bool tun_mode = false;
  String tun_stack = "mixed";
  int tun_mtu = 1500;
  bool keep_vpn_on_task_removed = true;
  bool wake_lock = false;
  bool auto_connect_at_boot = false;
  bool include_all_networks = false;
  bool exclude_local_networks = false;
  bool exclude_cellular_services = false;
  bool exclude_apns = false;
  bool exclude_device_communication = false;
  bool enforce_routes = false;
  bool auto_route_use_sub_ranges_by_default = false;
  bool per_app_enable = false;
  bool per_app_whitelist = false;
  List<String> per_app_packages = [];
  String notification_content = "";
  String notification_disconnect = "";

  Map<String, dynamic> toJson() => {
        'control_port': control_port,
        'mixed_port': mixed_port,
        'mode': mode,
        'base_dir': base_dir,
        'work_dir': work_dir,
        'cache_dir': cache_dir,
        'core_path': core_path,
        'core_path_patch': core_path_patch,
        'core_path_patch_final': core_path_patch_final,
        'secret': secret,
        'log_path': log_path,
        'err_path': err_path,
        'tun_mode': tun_mode,
        'tun_stack': tun_stack,
        'tun_mtu': tun_mtu,
        'keep_vpn_on_task_removed': keep_vpn_on_task_removed,
        'wake_lock': wake_lock,
        'auto_connect_at_boot': auto_connect_at_boot,
        'per_app_enable': per_app_enable,
        'per_app_whitelist': per_app_whitelist,
        'per_app_packages': per_app_packages,
      };
  void fromJson(Map<String, dynamic> json) {
    if (json['control_port'] != null) control_port = json['control_port'];
    if (json['mixed_port'] != null) mixed_port = json['mixed_port'];
    if (json['mode'] != null) mode = json['mode'];
    if (json['base_dir'] != null) base_dir = json['base_dir'];
    if (json['work_dir'] != null) work_dir = json['work_dir'];
    if (json['cache_dir'] != null) cache_dir = json['cache_dir'];
    if (json['core_path'] != null) core_path = json['core_path'];
    if (json['core_path_patch'] != null) {
      core_path_patch = json['core_path_patch'];
    }
    if (json['core_path_patch_final'] != null) core_path_patch_final = json['core_path_patch_final'];
    if (json['secret'] != null) secret = json['secret'];
    if (json['log_path'] != null) log_path = json['log_path'];
    if (json['err_path'] != null) err_path = json['err_path'];
    if (json['tun_mode'] != null) tun_mode = json['tun_mode'];
    if (json['tun_stack'] != null) tun_stack = json['tun_stack'];
    if (json['tun_mtu'] != null) tun_mtu = json['tun_mtu'];
    if (json['keep_vpn_on_task_removed'] != null) {
      keep_vpn_on_task_removed = json['keep_vpn_on_task_removed'];
    }
    if (json['wake_lock'] != null) wake_lock = json['wake_lock'];
    if (json['auto_connect_at_boot'] != null) {
      auto_connect_at_boot = json['auto_connect_at_boot'];
    }
    if (json['per_app_enable'] != null) per_app_enable = json['per_app_enable'];
    if (json['per_app_whitelist'] != null) per_app_whitelist = json['per_app_whitelist'];
    if (json['per_app_packages'] != null) {
      per_app_packages = (json['per_app_packages'] as List).map((e) => e.toString()).toList();
    }
  }
}

// WinINet FFI Bindings for instant Windows proxy refresh
typedef _InternetSetOptionC = ffi.Int32 Function(
  ffi.Pointer<ffi.Void> hInternet,
  ffi.Uint32 dwOption,
  ffi.Pointer<ffi.Void> lpBuffer,
  ffi.Uint32 dwBufferLength,
);
typedef _InternetSetOptionDart = int Function(
  ffi.Pointer<ffi.Void> hInternet,
  int dwOption,
  ffi.Pointer<ffi.Void> lpBuffer,
  int dwBufferLength,
);

void _refreshWinINetSettings() {
  if (Platform.isWindows) {
    try {
      final wininet = ffi.DynamicLibrary.open('wininet.dll');
      final _InternetSetOptionDart internetSetOption = wininet
          .lookup<ffi.NativeFunction<_InternetSetOptionC>>('InternetSetOptionW')
          .asFunction();
      // INTERNET_OPTION_SETTINGS_CHANGED = 39
      // INTERNET_OPTION_REFRESH = 37
      internetSetOption(ffi.nullptr, 39, ffi.nullptr, 0);
      internetSetOption(ffi.nullptr, 37, ffi.nullptr, 0);
    } catch (_) {}
  }
}

class FlutterVpnService {
  static FlutterVpnServiceState _state = FlutterVpnServiceState.disconnected;
  static final List<void Function(FlutterVpnServiceState, Map<String, String>)> _listeners = [];
  static Process? _coreProcess;
  static VpnServiceConfig? _savedConfig;
  static String? _savedTunnelServicePath;
  static String? _savedConfigFilePath;

  @visibleForTesting
  static bool debugForceNativeStatusQuery = false;

  @visibleForTesting
  static void debugResetStateForTest([
    FlutterVpnServiceState initial = FlutterVpnServiceState.disconnected,
  ]) {
    _state = initial;
    _isOperating = false;
    _trafficMonitoring = false;
    debugForceNativeStatusQuery = false;
  }

  static Future<FlutterVpnServiceState> get currentState async {
    if ((Platform.isAndroid || Platform.isIOS || debugForceNativeStatusQuery) &&
        !_isOperating) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        final statusStr = await platform.invokeMethod<String>('getVpnStatus');
        if (statusStr != null && statusStr.isNotEmpty) {
          FlutterVpnServiceState? nativeState;
          switch (statusStr) {
            case 'connected':
              nativeState = FlutterVpnServiceState.connected;
              break;
            case 'connecting':
              nativeState = FlutterVpnServiceState.connecting;
              break;
            case 'disconnecting':
              nativeState = FlutterVpnServiceState.disconnecting;
              break;
            case 'disconnected':
              nativeState = FlutterVpnServiceState.disconnected;
              break;
          }
          if (nativeState != null && nativeState != _state) {
            if (nativeState == FlutterVpnServiceState.connected &&
                !_trafficMonitoring &&
                _savedConfig != null) {
              _startTrafficMonitor(
                _savedConfig!.control_port,
                _savedConfig!.secret,
              );
            } else if (nativeState == FlutterVpnServiceState.disconnected &&
                _trafficMonitoring) {
              _stopTrafficMonitor();
            }
            _notifyState(
              nativeState,
              nativeState == FlutterVpnServiceState.disconnected
                  ? const {'source': 'native'}
                  : const {},
            );
          }
        }
      } catch (_) {}
    }
    return _state;
  }

  static Future<String> getSystemVersion() async {
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        final ver = await platform.invokeMethod<String>('getSystemVersion');
        if (ver != null && ver.trim().isNotEmpty) {
          return ver.trim();
        }
      } catch (_) {}
    }
    final raw = Platform.operatingSystemVersion;
    final match = RegExp(r'\d+(?:\.\d+)*').firstMatch(raw);
    return match?.group(0) ?? "1.0.0";
  }

  static Future<String> getABIs() async {
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        final dynamic res = await platform.invokeMethod('getSupportedAbis');
        if (res is List && res.isNotEmpty) {
          return "[${res.map((e) => e.toString()).join(', ')}]";
        } else if (res is String && res.trim().isNotEmpty) {
          return res.trim();
        }
      } catch (_) {}
    }
    final ver = Platform.version.toLowerCase();
    if (ver.contains('arm64') || ver.contains('aarch64')) {
      return Platform.isAndroid ? "[arm64-v8a]" : "[arm64]";
    }
    if (ver.contains('arm')) {
      return "[armeabi-v7a]";
    }
    if (ver.contains('x64') || ver.contains('x86_64')) {
      return "[x86_64]";
    }
    return "[arm64-v8a, armeabi-v7a, x86_64]";
  }

  static Future<bool> isRunAsAdmin() async {
    if (Platform.isWindows) {
      try {
        final res = await Process.run('net', ['session']);
        return res.exitCode == 0;
      } catch (_) {
        return false;
      }
    } else if (Platform.isLinux || Platform.isMacOS) {
      try {
        final res = await Process.run('id', ['-u']);
        return res.stdout.toString().trim() == '0';
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  static Future<void> firewallAddApp(String path, String name) async {
    if (Platform.isWindows && path.isNotEmpty && File(path).existsSync()) {
      try {
        await Process.run('netsh', [
          'advfirewall',
          'firewall',
          'add',
          'rule',
          'name=$name',
          'dir=in',
          'action=allow',
          'program=$path',
          'enable=yes',
        ]);
      } catch (_) {}
    }
  }

  static Future<void> firewallAddPorts(List<int> ports, String name) async {
    if (Platform.isWindows && ports.isNotEmpty) {
      try {
        final validPorts = ports.where((p) => p > 0).join(',');
        if (validPorts.isNotEmpty) {
          await Process.run('netsh', [
            'advfirewall',
            'firewall',
            'add',
            'rule',
            'name=$name',
            'dir=in',
            'action=allow',
            'protocol=TCP',
            'localport=$validPorts',
            'enable=yes',
          ]);
        }
      } catch (_) {}
    }
  }

  static Future<bool> isServiceAuthorized(String path) async {
    if (Platform.isMacOS) {
      try {
        final result = await Process.run('stat', ['-f', '%u %p', path]);
        if (result.exitCode == 0) {
          final parts = result.stdout.toString().trim().split(RegExp(r'\s+'));
          if (parts.isNotEmpty) {
            final uid = parts[0];
            final mode = parts.length > 1 ? parts[1] : '';
            if (uid == '0' && (mode.contains('4755') || mode.contains('4750') || mode.startsWith('104') || mode.startsWith('4'))) {
              return true;
            }
          }
        }
      } catch (_) {}
      try {
        final lsRes = await Process.run('ls', ['-l', path]);
        if (lsRes.exitCode == 0) {
          final out = lsRes.stdout.toString();
          if (out.contains('root') && (out.startsWith('-rws') || out.startsWith('-r-s') || out.contains('rws') || out.contains('r-s'))) {
            return true;
          }
        }
      } catch (_) {}
      return false;
    } else if (Platform.isLinux) {
      try {
        final capRes = await Process.run('getcap', [path]);
        if (capRes.exitCode == 0 && capRes.stdout.toString().contains('cap_net_admin')) {
          return true;
        }
      } catch (_) {}
      try {
        final statRes = await Process.run('stat', ['-c', '%u %a', path]);
        if (statRes.exitCode == 0) {
          final parts = statRes.stdout.toString().trim().split(RegExp(r'\s+'));
          if (parts.length >= 2 && parts[0] == '0' && (parts[1].startsWith('4') || parts[1] == '4755')) {
            return true;
          }
        }
      } catch (_) {}
      return false;
    }
    return true;
  }

  /// Runs [executable] with [args] via `sudo -S`, piping [password] over stdin
  /// instead of invoking a shell (`sh -c`), preventing command injection and
  /// avoiding password exposure in process arguments.
  static Future<int> _runWithSudo(
    String password,
    String executable,
    List<String> args,
  ) async {
    final process = await Process.start('sudo', ['-S', '-k', executable, ...args]);
    unawaited(process.stdout.drain<void>());
    unawaited(process.stderr.drain<void>());
    try {
      process.stdin.writeln(password);
      await process.stdin.flush();
      await process.stdin.close();
    } catch (_) {}
    return process.exitCode;
  }

  static Future<VpnServiceResultError?> authorizeService(String path, String password) async {
    if (Platform.isMacOS) {
      if (password.isNotEmpty) {
        try {
          if (await _runWithSudo(password, 'chown', ['root:admin', path]) == 0 &&
              await _runWithSudo(password, 'chmod', ['4755', path]) == 0) {
            return null;
          }
        } catch (_) {}
      }
      try {
        const script =
            'do shell script "chown root:admin " & quoted form of (system attribute "WMIMO_SERVICE_PATH") & " && chmod 4755 " & quoted form of (system attribute "WMIMO_SERVICE_PATH") with administrator privileges';
        final res = await Process.run(
          'osascript',
          ['-e', script],
          environment: {'WMIMO_SERVICE_PATH': path},
        );
        if (res.exitCode == 0) return null;
        return VpnServiceResultError(res.exitCode, res.stderr.toString().trim().isNotEmpty ? res.stderr.toString().trim() : "macOS 提权授权被取消或失败");
      } catch (e) {
        return VpnServiceResultError(500, "提权执行异常: $e");
      }
    } else if (Platform.isLinux) {
      String setcapBin = 'setcap';
      for (final candidate in ['/usr/sbin/setcap', '/sbin/setcap']) {
        if (File(candidate).existsSync()) {
          setcapBin = candidate;
          break;
        }
      }
      // 1. Try pkexec first (invokes native graphical PolicyKit authentication dialog)
      try {
        final res = await Process.run('pkexec', [setcapBin, 'cap_net_admin,cap_net_bind_service=+ep', path]);
        if (res.exitCode == 0) return null;
      } catch (_) {}

      // 2. If password provided, try sudo via stdin without shell interpolation
      if (password.isNotEmpty) {
        try {
          if (await _runWithSudo(password, setcapBin, ['cap_net_admin,cap_net_bind_service=+ep', path]) == 0) {
            return null;
          }
          if (await _runWithSudo(password, 'chown', ['root:root', path]) == 0 &&
              await _runWithSudo(password, 'chmod', ['+sx', path]) == 0) {
            return null;
          }
        } catch (_) {}
      }
      return VpnServiceResultError(1, "Linux 提权失败，请检查密码或执行 sudo $setcapBin cap_net_admin,cap_net_bind_service=+ep $path");
    }
    return null;
  }

  static Future<VpnServiceResultError?> installService() async => null;
  static Future<VpnServiceResultError?> uninstallService() async => null;
  static Future<void> hideDockIcon(bool hide) async {
    if (Platform.isMacOS) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        await platform.invokeMethod('hideDockIcon', {'hide': hide});
      } catch (_) {}
    }
  }
  static Future<Directory?> getAppGroupDirectory(String identifier) async {
    if (Platform.isIOS || Platform.isMacOS) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        final String? path = await platform.invokeMethod<String>('getAppGroupDirectory', {'groupId': identifier});
        if (path != null && path.isNotEmpty) {
          final dir = Directory(path);
          if (!dir.existsSync()) {
            dir.createSync(recursive: true);
          }
          return dir;
        }
      } catch (_) {}
    }
    return null;
  }

  static void prepareConfig({
    dynamic config,
    dynamic tunnelServicePath,
    dynamic configFilePath,
    dynamic systemExtension,
    dynamic bundleIdentifier,
    dynamic controlKind,
    dynamic uiServerAddress,
    dynamic uiLocalizedDescription,
    dynamic notifyTitle,
    dynamic notifyStop,
    dynamic notifyDescription,
    dynamic providerBundleIdentifier,
    dynamic excludePorts,
  }) {
    if (config is VpnServiceConfig) {
      _savedConfig = config;
    }
    if (tunnelServicePath is String) {
      _savedTunnelServicePath = tunnelServicePath;
    }
    if (configFilePath is String) {
      _savedConfigFilePath = configFilePath;
    }
    if (_state == FlutterVpnServiceState.connected &&
        !_trafficMonitoring &&
        _savedConfig != null) {
      _startTrafficMonitor(_savedConfig!.control_port, _savedConfig!.secret);
    }
  }

  static Future<String> _resolveWorkDir([String? fallbackExePath]) async {
    if (_savedConfig?.base_dir.isNotEmpty == true &&
        Directory(_savedConfig!.base_dir).existsSync()) {
      return _savedConfig!.base_dir;
    }
    if (_savedConfig?.work_dir.isNotEmpty == true &&
        Directory(_savedConfig!.work_dir).existsSync()) {
      return _savedConfig!.work_dir;
    }
    try {
      final appSupport = await getApplicationSupportDirectory();
      return appSupport.path;
    } catch (_) {
      if (fallbackExePath != null && fallbackExePath.isNotEmpty) {
        return File(fallbackExePath).parent.path;
      }
      return '';
    }
  }

  static Future<void> syncAndroidNativeStartConfig({
    String? configFile,
    String? workDir,
  }) async {
    if (!Platform.isAndroid || _savedConfig == null) return;
    try {
      final resolvedConfig = (configFile != null && configFile.isNotEmpty)
          ? configFile
          : await _resolveConfigFile();
      if (resolvedConfig.isEmpty || !File(resolvedConfig).existsSync()) {
        return;
      }
      final resolvedWorkDir = (workDir != null && workDir.isNotEmpty)
          ? workDir
          : await _resolveWorkDir();
      const widgetChannel = MethodChannel('com.wmimo.app/widget');
      await widgetChannel.invokeMethod('saveNativeStartConfig', {
        'configPath': resolvedConfig,
        'workDir': resolvedWorkDir,
        'logPath': _savedConfig!.log_path,
        'mixedPort': _savedConfig!.mixed_port,
        'controlPort': _savedConfig!.control_port,
        'controlSecret': _savedConfig!.secret,
        'mode': _savedConfig!.mode,
        'perAppEnable': _savedConfig!.per_app_enable,
        'perAppWhitelist': _savedConfig!.per_app_whitelist,
        'perAppPackages': _savedConfig!.per_app_packages,
        'mtu': _savedConfig!.tun_mtu,
        'keepVpnOnTaskRemoved': _savedConfig!.keep_vpn_on_task_removed,
        'wakeLock': _savedConfig!.wake_lock,
        'autoConnectAtBoot': _savedConfig!.auto_connect_at_boot,
        'notificationContent': _savedConfig!.notification_content,
        'notificationDisconnect': _savedConfig!.notification_disconnect,
      });
    } catch (_) {}
  }

  static Future<String> _resolveCorePath() async {
    if (Platform.isIOS) {
      return "ios-embedded-core";
    }

    if (_savedTunnelServicePath != null &&
        _savedTunnelServicePath!.isNotEmpty &&
        File(_savedTunnelServicePath!).existsSync()) {
      return _savedTunnelServicePath!;
    }

    // Android: nativeLibraryDir is the ONLY location allowed for ELF execution on Android 10+
    if (Platform.isAndroid) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        final String? nativeLibPath = await platform.invokeMethod<String>('getNativeLibraryPath', {'libName': 'libwmimoService.so'});
        if (nativeLibPath != null && nativeLibPath.isNotEmpty && File(nativeLibPath).existsSync()) {
          return nativeLibPath;
        }
      } catch (_) {}

      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        final String? nativeDir = await platform.invokeMethod<String>('getNativeLibraryDir');
        if (nativeDir != null && nativeDir.isNotEmpty) {
          final androidLibCandidates = [
            '$nativeDir/libwmimoService.so',
            '$nativeDir/libmihomo.so',
            '$nativeDir/libclash.so',
          ];
          for (final c in androidLibCandidates) {
            if (File(c).existsSync()) {
              return c;
            }
          }
          final dir = Directory(nativeDir);
          if (dir.existsSync()) {
            for (final f in dir.listSync()) {
              if (f is File && f.path.endsWith('.so') && (f.path.contains('wmimo') || f.path.contains('clash') || f.path.contains('mihomo'))) {
                return f.path;
              }
            }
          }
        }
      } catch (_) {}

      final fallbackAndroidPaths = [
        "/data/data/com.wmimo.app/lib/libwmimoService.so",
        "/data/user/0/com.wmimo.app/lib/libwmimoService.so",
      ];
      for (final p in fallbackAndroidPaths) {
        if (File(p).existsSync()) {
          return p;
        }
      }
    }

    final currentDir = Directory.current.path;
    final exeName = Platform.isWindows ? "wmimoService.exe" : "wmimoService";
    final exeDir = File(Platform.resolvedExecutable).parent.path;
    final candidates = [
      '$exeDir/$exeName',
      '$exeDir/data/$exeName',
      '$exeDir/lib/$exeName',
      '$currentDir/$exeName',
      '$currentDir/bind/windows/core/$exeName',
      '$currentDir/bind/linux/core/$exeName',
      '$currentDir/bind/macos/core/$exeName',
      '$currentDir/build/windows/x64/runner/Release/$exeName',
      '$currentDir/mihomo.exe',
      '$currentDir/clash.exe',
      '$currentDir/mihomo',
      '$currentDir/clash',
    ];

    if (Platform.environment['APPDIR'] != null) {
      candidates.insert(0, '${Platform.environment['APPDIR']}/usr/bin/$exeName');
    }

    // Check app support and documents directories (for desktop)
    try {
      final appSupport = await getApplicationSupportDirectory();
      candidates.insert(0, '${appSupport.path}/core/$exeName');
      candidates.insert(1, '${appSupport.path}/$exeName');
      final appDoc = await getApplicationDocumentsDirectory();
      candidates.insert(2, '${appDoc.path}/core/$exeName');
    } catch (_) {}

    for (var path in candidates) {
      if (File(path).existsSync()) {
        if (!Platform.isWindows) {
          try {
            await Process.run('chmod', ['755', path]);
          } catch (_) {}
        }
        return path;
      }
    }

    // Attempt to extract from Flutter assets
    try {
      final extracted = await _extractCoreFromAssets();
      if (extracted != null && File(extracted).existsSync()) {
        return extracted;
      }
    } catch (_) {}

    // Fallback: auto-download from MetaCubeX releases
    try {
      final downloaded = await _autoDownloadCore();
      if (downloaded != null && File(downloaded).existsSync()) {
        return downloaded;
      }
    } catch (_) {}

    return _savedTunnelServicePath ?? exeName;
  }

  static Future<String?> _extractCoreFromAssets() async {
    try {
      final exeName = Platform.isWindows ? "wmimoService.exe" : "wmimoService";
      final appSupport = await getApplicationSupportDirectory();
      final targetFile = File("${appSupport.path}/core/$exeName");
      if (!targetFile.parent.existsSync()) {
        targetFile.parent.createSync(recursive: true);
      }

      List<String> assetCandidates = [];
      if (Platform.isAndroid) {
        assetCandidates = [
          "assets/core/android/arm64-v8a/wmimoService",
          "assets/core/android/armeabi-v7a/wmimoService",
          "assets/core/android/x86_64/wmimoService",
        ];
      } else if (Platform.isLinux) {
        assetCandidates = ["assets/core/linux/wmimoService"];
      } else if (Platform.isMacOS) {
        assetCandidates = [
          "assets/core/macos/wmimoService",
          "assets/core/macos/wmimoService_arm64",
          "assets/core/macos/wmimoService_amd64",
        ];
      } else if (Platform.isWindows) {
        assetCandidates = ["assets/core/windows/wmimoService.exe"];
      }

      for (final asset in assetCandidates) {
        try {
          final data = await rootBundle.load(asset);
          if (data.lengthInBytes > 0) {
            final buffer = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
            await targetFile.writeAsBytes(buffer, flush: true);
            if (!Platform.isWindows) {
              try {
                await Process.run('chmod', ['755', targetFile.path]);
              } catch (_) {}
            }
            return targetFile.path;
          }
        } catch (_) {}
      }
    } catch (_) {}
    return null;
  }

  static Future<String?> _autoDownloadCore() async {
    HttpClient? client;
    try {
      final exeName = Platform.isWindows ? "wmimoService.exe" : "wmimoService";
      final appSupport = await getApplicationSupportDirectory();
      final targetFile = File("${appSupport.path}/core/$exeName");
      if (!targetFile.parent.existsSync()) {
        targetFile.parent.createSync(recursive: true);
      }

      const String kVersion = 'v1.19.36';
      const String kBaseUrl = 'https://github.com/MetaCubeX/mihomo/releases/download/$kVersion';
      final ver = Platform.version.toLowerCase();
      final isArm64 = ver.contains('arm64') || ver.contains('aarch64');

      String? url;
      if (Platform.isWindows) {
        final arch = isArm64 ? 'arm64' : 'amd64';
        url = '$kBaseUrl/mihomo-windows-$arch-$kVersion.zip';
      } else if (Platform.isLinux) {
        final arch = isArm64 ? 'arm64' : 'amd64';
        url = '$kBaseUrl/mihomo-linux-$arch-$kVersion.gz';
      } else if (Platform.isMacOS) {
        final arch = isArm64 ? 'arm64' : 'amd64';
        url = '$kBaseUrl/mihomo-darwin-$arch-$kVersion.gz';
      }

      if (url == null) return null;

      client = HttpClient()..connectionTimeout = const Duration(seconds: 30);
      final req = await client.getUrl(Uri.parse(url));
      req.followRedirects = true;
      final resp = await req.close().timeout(const Duration(seconds: 60));
      if (resp.statusCode == 200) {
        final bytes = await resp.fold<List<int>>([], (prev, elem) => prev..addAll(elem));
        List<int>? decompressed;
        if (url.endsWith('.gz')) {
          decompressed = gzip.decode(bytes);
        } else if (url.endsWith('.zip')) {
          final archive = ZipDecoder().decodeBytes(bytes);
          for (final entry in archive) {
            if (entry.isFile && entry.name.toLowerCase().endsWith('.exe')) {
              decompressed = entry.content as List<int>;
              break;
            }
          }
        }
        if (decompressed != null && decompressed.isNotEmpty) {
          await targetFile.writeAsBytes(decompressed, flush: true);
          if (!Platform.isWindows) {
            try {
              await Process.run('chmod', ['755', targetFile.path]);
            } catch (_) {}
          }
          return targetFile.path;
        }
      }
    } catch (_) {
    } finally {
      client?.close(force: true);
    }
    return null;
  }

  static void _ensureWintunAvailable(String workDir, String coreExePath) {
    if (!Platform.isWindows) return;
    try {
      final currentDir = Directory.current.path;
      final ver = Platform.version.toLowerCase();
      final isArm64 = ver.contains('arm64') || ver.contains('aarch64');
      final candidateSources = [
        if (isArm64) "$currentDir/bind/windows/core_arm64/wintun.dll",
        "$currentDir/bind/windows/core/wintun.dll",
        "$currentDir/wintun.dll",
        "${File(coreExePath).parent.path}/wintun.dll",
      ];

      File? sourceFile;
      for (final src in candidateSources) {
        if (File(src).existsSync()) {
          sourceFile = File(src);
          break;
        }
      }

      if (sourceFile != null && sourceFile.existsSync()) {
        final destDirs = [
          workDir,
          File(coreExePath).parent.path,
        ];
        for (final d in destDirs) {
          if (Directory(d).existsSync()) {
            final dest = File("$d/wintun.dll");
            if (!dest.existsSync()) {
              sourceFile.copySync(dest.path);
            }
          }
        }
      }
    } catch (_) {}
  }

  static Future<String> resolveConfigFile() => _resolveConfigFile();

  static dynamic _yamlToDart(dynamic value) {
    if (value is YamlMap) {
      final result = <String, dynamic>{};
      for (final entry in value.entries) {
        result[entry.key.toString()] = _yamlToDart(entry.value);
      }
      return result;
    }
    if (value is YamlList) {
      return value.map(_yamlToDart).toList();
    }
    return value;
  }

  static Map<String, dynamic> _deepMergeMap(
    Map<String, dynamic> base,
    Map<String, dynamic> overlay,
  ) {
    final merged = Map<String, dynamic>.from(base);
    overlay.forEach((key, val) {
      final existing = merged[key];
      if (existing is Map && val is Map) {
        merged[key] = _deepMergeMap(
          Map<String, dynamic>.from(existing),
          Map<String, dynamic>.from(val),
        );
      } else if (val is Map) {
        merged[key] = _deepMergeMap({}, Map<String, dynamic>.from(val));
      } else if (val is List) {
        merged[key] = List<dynamic>.from(val);
      } else {
        merged[key] = val;
      }
    });
    return merged;
  }

  static String _yamlQuote(String value) {
    final escaped = value
        .replaceAll('\\', '\\\\')
        .replaceAll('"', '\\"')
        .replaceAll('\r', '\\r')
        .replaceAll('\n', '\\n')
        .replaceAll('\t', '\\t');
    return '"$escaped"';
  }

  static final RegExp _plainYamlScalarRe = RegExp(r'^[A-Za-z_][A-Za-z0-9._/,+-]*$');
  static const Set<String> _yamlReservedWords = {
    'true',
    'false',
    'null',
    'yes',
    'no',
    'on',
    'off',
  };

  static String _formatYamlScalar(dynamic value) {
    if (value == null) return 'null';
    if (value is bool || value is num) return value.toString();
    final str = value.toString();
    if (_plainYamlScalarRe.hasMatch(str) &&
        !_yamlReservedWords.contains(str.toLowerCase())) {
      return str;
    }
    return _yamlQuote(str);
  }

  static void _writeYamlEntry(
    StringBuffer buf,
    String key,
    dynamic val,
    int indent,
  ) {
    final pad = '  ' * indent;
    final keyStr = RegExp(r'^[A-Za-z0-9_.-]+$').hasMatch(key)
        ? key
        : _yamlQuote(key);
    if (val is Map) {
      if (val.isEmpty) {
        buf.writeln('$pad$keyStr: {}');
        return;
      }
      buf.writeln('$pad$keyStr:');
      val.forEach((k, v) {
        _writeYamlEntry(buf, k.toString(), v, indent + 1);
      });
    } else if (val is List) {
      if (val.isEmpty) {
        buf.writeln('$pad$keyStr: []');
        return;
      }
      buf.writeln('$pad$keyStr:');
      _writeYamlListItems(buf, val, indent + 1);
    } else {
      buf.writeln('$pad$keyStr: ${_formatYamlScalar(val)}');
    }
  }

  static void _writeYamlListItems(
    StringBuffer buf,
    List<dynamic> list,
    int indent,
  ) {
    final pad = '  ' * indent;
    for (final item in list) {
      if (item is Map) {
        if (item.isEmpty) {
          buf.writeln('$pad- {}');
          continue;
        }
        bool first = true;
        item.forEach((k, v) {
          final keyStr = RegExp(r'^[A-Za-z0-9_.-]+$').hasMatch(k.toString())
              ? k.toString()
              : _yamlQuote(k.toString());
          if (first) {
            first = false;
            if (v is Map && v.isNotEmpty) {
              buf.writeln('$pad- $keyStr:');
              v.forEach((ck, cv) {
                _writeYamlEntry(buf, ck.toString(), cv, indent + 2);
              });
            } else if (v is List && v.isNotEmpty) {
              buf.writeln('$pad- $keyStr:');
              _writeYamlListItems(buf, v, indent + 2);
            } else if (v is Map) {
              buf.writeln('$pad- $keyStr: {}');
            } else if (v is List) {
              buf.writeln('$pad- $keyStr: []');
            } else {
              buf.writeln('$pad- $keyStr: ${_formatYamlScalar(v)}');
            }
          } else {
            _writeYamlEntry(buf, k.toString(), v, indent + 1);
          }
        });
      } else if (item is List) {
        if (item.isEmpty) {
          buf.writeln('$pad- []');
        } else {
          buf.writeln('$pad-');
          _writeYamlListItems(buf, item, indent + 1);
        }
      } else {
        buf.writeln('$pad- ${_formatYamlScalar(item)}');
      }
    }
  }

  static String _sanitizePort53Line(String line) {
    return line.replaceAllMapped(
      RegExp(r':53(?=$|[\s"\x27,#\]}])'),
      (_) => ':1053',
    );
  }

  static Future<String> _resolveConfigFile() async {
    String profileFile = "";
    if (_savedConfig?.core_path != null &&
        _savedConfig!.core_path.isNotEmpty &&
        File(_savedConfig!.core_path).existsSync()) {
      profileFile = _savedConfig!.core_path;
    } else if (_savedConfigFilePath != null &&
        _savedConfigFilePath!.isNotEmpty &&
        File(_savedConfigFilePath!).existsSync()) {
      profileFile = _savedConfigFilePath!;
    } else if (_savedConfig?.core_path_patch_final != null &&
        _savedConfig!.core_path_patch_final.isNotEmpty &&
        File(_savedConfig!.core_path_patch_final).existsSync()) {
      profileFile = _savedConfig!.core_path_patch_final;
    }

    String profileContent = "";
    if (profileFile.isNotEmpty && File(profileFile).existsSync()) {
      try {
        profileContent = await File(profileFile).readAsString();
      } catch (_) {}
    }

    if (profileContent.isEmpty) {
      return profileFile;
    }

    Map<String, dynamic>? patchJson;
    if (_savedConfig?.core_path_patch_final != null &&
        _savedConfig!.core_path_patch_final.isNotEmpty &&
        File(_savedConfig!.core_path_patch_final).existsSync()) {
      try {
        final patchStr =
            await File(_savedConfig!.core_path_patch_final).readAsString();
        if (patchStr.trim().isNotEmpty) {
          final decoded = jsonDecode(patchStr);
          if (decoded is Map) {
            patchJson = Map<String, dynamic>.from(decoded);
          }
        }
      } catch (_) {}
    }

    if (_savedConfig?.core_path_patch != null &&
        _savedConfig!.core_path_patch.isNotEmpty &&
        File(_savedConfig!.core_path_patch).existsSync()) {
      try {
        final yamlPatchStr =
            await File(_savedConfig!.core_path_patch).readAsString();
        if (yamlPatchStr.trim().isNotEmpty) {
          final parsed = _yamlToDart(loadYaml(yamlPatchStr));
          if (parsed is Map) {
            final yamlMap = Map<String, dynamic>.from(parsed);
            // If the user's YAML overwrite explicitly defines proxy-groups,
            // rule-providers, or sub-rules without Wmimo's internal
            // overwrite-* flags, enable them instead of letting the default
            // `false` values from service_core_patch_final.json silently drop
            // the entire section.
            if (yamlMap['proxy-groups'] is List &&
                (yamlMap['proxy-groups'] as List).isNotEmpty &&
                !yamlMap.containsKey('overwrite-proxy-groups')) {
              yamlMap['overwrite-proxy-groups'] = true;
            }
            if (yamlMap['rule-providers'] is Map &&
                (yamlMap['rule-providers'] as Map).isNotEmpty &&
                !yamlMap.containsKey('overwrite-rule-providers')) {
              yamlMap['overwrite-rule-providers'] = true;
            }
            if (yamlMap['sub-rules'] is Map &&
                (yamlMap['sub-rules'] as Map).isNotEmpty &&
                !yamlMap.containsKey('overwrite-sub-rules')) {
              yamlMap['overwrite-sub-rules'] = true;
            }
            patchJson = _deepMergeMap(
              patchJson ?? <String, dynamic>{},
              yamlMap,
            );
          } else if (parsed != null) {
            stderr.writeln(
              '[wmimo] Ignoring YAML patch (${_savedConfig!.core_path_patch}): root must be a mapping, got ${parsed.runtimeType}',
            );
          }
        }
      } catch (e) {
        stderr.writeln(
          '[wmimo] Failed to parse YAML patch (${_savedConfig!.core_path_patch}): $e',
        );
      }
    }

    final patch = patchJson;
    final noOverwrite = patch?['wmimo-no-overwrite'] == true;
    final port = _savedConfig?.control_port ?? 9090;
    final mixedPort =
        _savedConfig?.mixed_port ?? (patch?['mixed-port'] ?? 7890);
    final secret = _savedConfig?.secret ?? '';
    final mode = (_savedConfig?.mode.isNotEmpty == true)
        ? _savedConfig!.mode
        : (patch?['mode']?.toString() ?? 'rule');
    final tunMode = _savedConfig?.tun_mode ?? false;

    final logLevel = patch?['log-level']?.toString() ?? 'info';
    final allowLan = patch?['allow-lan'] ?? false;
    final unifiedDelay = patch?['unified-delay'] ?? true;
    final fingerprint =
        patch?['global-client-fingerprint']?.toString() ?? '';

    final headerBuf = StringBuffer()
      ..writeln('mixed-port: $mixedPort')
      ..writeln('allow-lan: $allowLan')
      ..writeln('mode: ${_formatYamlScalar(mode)}')
      ..writeln('log-level: ${_formatYamlScalar(logLevel)}')
      ..writeln('external-controller: 127.0.0.1:$port')
      ..writeln('secret: ${_yamlQuote(secret)}')
      ..writeln('unified-delay: $unifiedDelay');

    if (patch != null && patch.containsKey('ipv6')) {
      headerBuf.writeln('ipv6: ${patch['ipv6'] == true}');
    } else if (!noOverwrite) {
      headerBuf.writeln('ipv6: false');
    }
    if (patch != null && patch.containsKey('tcp-concurrent')) {
      headerBuf.writeln('tcp-concurrent: ${patch['tcp-concurrent'] == true}');
    } else if (!noOverwrite) {
      headerBuf.writeln('tcp-concurrent: true');
    }
    if (patch != null && patch.containsKey('find-process-mode')) {
      headerBuf.writeln(
        'find-process-mode: ${_formatYamlScalar(patch['find-process-mode'])}',
      );
    } else if (!noOverwrite) {
      headerBuf.writeln('find-process-mode: always');
    }
    if (fingerprint.isNotEmpty &&
        fingerprint != 'none' &&
        fingerprint != 'no-overwrite') {
      headerBuf.writeln(
        'global-client-fingerprint: ${_formatYamlScalar(fingerprint)}',
      );
    }

    String normalizeGeoUrl(String? raw, String fallback) {
      final t = raw?.trim() ?? '';
      if (t.isEmpty ||
          t.endsWith('/geo/geoip') ||
          t.endsWith('/geo/geosite') ||
          t.endsWith('/geo/asn') ||
          t.endsWith('/meta/asn')) {
        return fallback;
      }
      return t;
    }

    final geox = (patch != null && patch['geox-url'] is Map)
        ? (patch['geox-url'] as Map)
        : const {};
    final geoip = normalizeGeoUrl(
      geox['geoip']?.toString(),
      'https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/geoip.dat',
    );
    final geosite = normalizeGeoUrl(
      geox['geosite']?.toString(),
      'https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/geosite.dat',
    );
    final mmdb = normalizeGeoUrl(
      geox['mmdb']?.toString(),
      'https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/country.mmdb',
    );
    final asn = normalizeGeoUrl(
      geox['asn']?.toString(),
      'https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/GeoLite2-ASN.mmdb',
    );
    headerBuf
      ..writeln('geox-url:')
      ..writeln('  geoip: ${_yamlQuote(geoip)}')
      ..writeln('  geosite: ${_yamlQuote(geosite)}')
      ..writeln('  mmdb: ${_yamlQuote(mmdb)}')
      ..writeln('  asn: ${_yamlQuote(asn)}');

    final overriddenTopLevelKeys = <String>[
      'mixed-port',
      'allow-lan',
      'mode',
      'log-level',
      'external-controller',
      'external-controller-pipe',
      'external-controller-unix',
      'external-controller-tls',
      'external-controller-cors',
      'external-ui',
      'external-ui-url',
      'external-ui-name',
      'bind-address',
      'secret',
      'unified-delay',
      'global-client-fingerprint',
      'port',
      'socks-port',
      'redir-port',
      'tproxy-port',
      'interface-name',
      'routing-mark',
      'geox-url',
    ];
    if (!noOverwrite || (patch != null && patch.containsKey('ipv6'))) {
      overriddenTopLevelKeys.add('ipv6');
    }
    if (!noOverwrite || (patch != null && patch.containsKey('tcp-concurrent'))) {
      overriddenTopLevelKeys.add('tcp-concurrent');
    }
    if (!noOverwrite ||
        (patch != null && patch.containsKey('find-process-mode'))) {
      overriddenTopLevelKeys.add('find-process-mode');
    }

    const simplePatchKeys = [
      'authentication',
      'skip-auth-prefixes',
      'lan-allowed-ips',
      'lan-disallowed-ips',
      'inbound-tfo',
      'inbound-mptcp',
      'geodata-mode',
      'geodata-loader',
      'geosite-matcher',
      'geo-auto-update',
      'geo-update-interval',
      'global-ua',
      'etag-support',
      'keep-alive-idle',
      'keep-alive-interval',
      'disable-keep-alive',
    ];
    if (patch != null) {
      for (final key in simplePatchKeys) {
        final val = patch[key];
        if (val == null) continue;
        if (val is List && val.isEmpty) continue;
        if (val is String && val.isEmpty) continue;
        _writeYamlEntry(headerBuf, key, val, 0);
        overriddenTopLevelKeys.add(key);
      }
    }

    if (patch != null && patch['profile'] is Map) {
      final profileMap = Map<String, dynamic>.from(patch['profile'] as Map);
      profileMap.remove('overwrite');
      if (profileMap.isNotEmpty) {
        _writeYamlEntry(headerBuf, 'profile', profileMap, 0);
        overriddenTopLevelKeys.add('profile');
      }
    } else {
      _writeYamlEntry(
        headerBuf,
        'profile',
        {'store-selected': true, 'store-fake-ip': true},
        0,
      );
      overriddenTopLevelKeys.add('profile');
    }

    if (patch != null &&
        patch['hosts'] is Map &&
        (patch['hosts'] as Map).isNotEmpty &&
        patch['overwrite-hosts'] != false) {
      _writeYamlEntry(headerBuf, 'hosts', patch['hosts'], 0);
      overriddenTopLevelKeys.add('hosts');
    }

    bool emitDns = false;
    if (patch != null && patch['dns'] is Map) {
      final dnsMap = Map<String, dynamic>.from(patch['dns'] as Map);
      if (dnsMap['overwrite'] == true ||
          (!dnsMap.containsKey('overwrite') && dnsMap['enable'] == true)) {
        emitDns = true;
        final overwriteNsPolicy = dnsMap['overwrite-nameserver-policy'];
        dnsMap.remove('overwrite');
        dnsMap.remove('overwrite-nameserver-policy');
        if (overwriteNsPolicy == false) {
          dnsMap.remove('nameserver-policy');
        }
        if (dnsMap['fallback-filter'] is Map) {
          final ff = Map<String, dynamic>.from(dnsMap['fallback-filter'] as Map);
          if (ff.containsKey('domageositein') && !ff.containsKey('geosite')) {
            ff['geosite'] = ff.remove('domageositein');
          } else {
            ff.remove('domageositein');
          }
          dnsMap['fallback-filter'] = ff;
        }
        if (!tunMode && dnsMap['listen'] is String) {
          dnsMap['listen'] = _sanitizePort53Line(dnsMap['listen'] as String);
        }
        _writeYamlEntry(headerBuf, 'dns', dnsMap, 0);
        overriddenTopLevelKeys.add('dns');
      }
    }

    if (patch != null && patch['sniffer'] is Map) {
      final sniffer = Map<String, dynamic>.from(patch['sniffer'] as Map);
      if (sniffer['enable'] == true && sniffer['overwrite'] != false) {
        sniffer.remove('overwrite');
        _writeYamlEntry(headerBuf, 'sniffer', sniffer, 0);
        overriddenTopLevelKeys.add('sniffer');
      }
    }

    if (patch != null && patch['ntp'] is Map) {
      final ntp = Map<String, dynamic>.from(patch['ntp'] as Map);
      if (ntp['enable'] == true && ntp['overwrite'] != false) {
        ntp.remove('overwrite');
        if (ntp.containsKey('server-port') && !ntp.containsKey('port')) {
          ntp['port'] = ntp.remove('server-port');
        }
        _writeYamlEntry(headerBuf, 'ntp', ntp, 0);
        overriddenTopLevelKeys.add('ntp');
      }
    }

    if (patch != null && patch['tls'] is Map) {
      final tls = Map<String, dynamic>.from(patch['tls'] as Map);
      if (tls['overwrite'] != false) {
        tls.remove('overwrite');
        final hasCert = tls['certificate']?.toString().isNotEmpty == true ||
            tls['private-key']?.toString().isNotEmpty == true ||
            (tls['custom-certifactes'] is List &&
                (tls['custom-certifactes'] as List).isNotEmpty);
        if (hasCert) {
          _writeYamlEntry(headerBuf, 'tls', tls, 0);
          overriddenTopLevelKeys.add('tls');
        }
      }
    }

    final tunPatch = (patch != null && patch['tun'] is Map)
        ? Map<String, dynamic>.from(patch['tun'] as Map)
        : <String, dynamic>{};
    final tunStack = (_savedConfig?.tun_stack.isNotEmpty == true)
        ? _savedConfig!.tun_stack
        : (tunPatch['stack']?.toString().isNotEmpty == true
            ? tunPatch['stack'].toString()
            : 'mixed');
    final tunMtu = (_savedConfig?.tun_mtu ?? 1500).clamp(1280, 9000);

    if (tunMode && !Platform.isAndroid) {
      tunPatch.remove('overwrite');
      tunPatch['enable'] = true;
      tunPatch['stack'] = tunStack;
      tunPatch['mtu'] = tunMtu;
      if (tunPatch['dns-hijack'] is! List ||
          (tunPatch['dns-hijack'] as List).isEmpty) {
        tunPatch['dns-hijack'] = ['any:53', 'tcp://any:53'];
      }
      tunPatch.putIfAbsent('auto-route', () => true);
      tunPatch.putIfAbsent('auto-detect-interface', () => true);
      tunPatch.putIfAbsent('strict-route', () => false);
      _writeYamlEntry(headerBuf, 'tun', tunPatch, 0);
      overriddenTopLevelKeys.add('tun');
    } else {
      // A subscription may ship its own `tun:` block. Keeping it would let the
      // core take over system routing while the app shows TUN as off; on
      // Android the VpnService already provides the tunnel.
      headerBuf
        ..writeln('tun:')
        ..writeln('  enable: false');
      overriddenTopLevelKeys.add('tun');
    }

    final emitProxyGroups = patch != null &&
        patch['proxy-groups'] is List &&
        (patch['proxy-groups'] as List).isNotEmpty &&
        patch['overwrite-proxy-groups'] != false;
    if (emitProxyGroups) {
      overriddenTopLevelKeys.add('proxy-groups');
    }

    final emitRuleProviders = patch != null &&
        patch['rule-providers'] is Map &&
        (patch['rule-providers'] as Map).isNotEmpty &&
        patch['overwrite-rule-providers'] != false;
    if (emitRuleProviders) {
      overriddenTopLevelKeys.add('rule-providers');
    }

    final emitSubRules = patch != null &&
        patch['sub-rules'] is Map &&
        (patch['sub-rules'] as Map).isNotEmpty &&
        patch['overwrite-sub-rules'] == true;
    if (emitSubRules) {
      overriddenTopLevelKeys.add('sub-rules');
    }

    final overwriteRules = patch != null && patch['overwrite-rules'] == true;
    if (overwriteRules) {
      overriddenTopLevelKeys.add('rules');
    }

    bool inOverriddenBlock = false;
    final List<String> resultLines = [];
    final normalizedProfile =
        profileContent.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final rawLines = normalizedProfile.split('\n');

    for (int i = 0; i < rawLines.length; i++) {
      final rawLine = rawLines[i];
      final trimmed = rawLine.trim();

      if (trimmed == '---' || trimmed == '...') {
        inOverriddenBlock = false;
      } else if (rawLine.isNotEmpty &&
          !rawLine.startsWith(' ') &&
          !rawLine.startsWith('\t') &&
          // A list item written at column 0 (`rules:\n- MATCH,X`) belongs to
          // the key above it, not to a new top-level key.
          rawLine != '-' &&
          !rawLine.startsWith('- ') &&
          !trimmed.startsWith('#')) {
        inOverriddenBlock = false;
        for (final key in overriddenTopLevelKeys) {
          if (trimmed.startsWith('$key:') ||
              trimmed.startsWith('$key :') ||
              trimmed.startsWith('"$key":') ||
              trimmed.startsWith("'$key':") ||
              trimmed.startsWith('"$key" :') ||
              trimmed.startsWith("'$key' :") ||
              trimmed == key ||
              trimmed == '"$key"' ||
              trimmed == "'$key'") {
            inOverriddenBlock = true;
            break;
          }
        }
      }

      if (inOverriddenBlock) {
        continue;
      }

      String processedLine = rawLine;
      if (!tunMode) {
        if ((trimmed.startsWith('listen:') || trimmed.startsWith('bind-address:')) &&
            trimmed.contains(':53')) {
          processedLine = _sanitizePort53Line(rawLine);
        }
      }

      resultLines.add(processedLine);
    }

    final header = headerBuf.toString();
    var filteredLines = resultLines.join('\n');

    if (!emitDns &&
        !RegExp(r'^dns\s*:', multiLine: true).hasMatch(filteredLines) &&
        !filteredLines.contains('nameserver:')) {
      filteredLines += '''\n
dns:
  enable: true
  listen: 127.0.0.1:1053
  enhanced-mode: fake-ip
  fake-ip-range: 198.18.0.1/16
  nameserver:
    - 223.5.5.5
    - 119.29.29.29
    - 8.8.8.8
    - 1.1.1.1
  fallback:
    - 1.0.0.1
    - 8.8.4.4
''';
    }

    // Ensure fallback proxy-groups if not defined in subscription or patch
    if (!emitProxyGroups &&
        !RegExp(r'^proxy-groups\s*:', multiLine: true).hasMatch(filteredLines) &&
        !filteredLines.contains('"proxy-groups":')) {
      final List<String> proxyNames = [];
      final lines = filteredLines.split('\n');
      final nameRegex = RegExp(r'^\s*-\s*(?:name:\s*["'']?([^"''\n]+)["'']?|{[^}]*name:\s*["'']?([^,"''}\n]+))');
      for (var l in lines) {
        final match = nameRegex.firstMatch(l);
        if (match != null) {
          final n = (match.group(1) ?? match.group(2) ?? "").trim();
          final upperN = n.toUpperCase();
          if (n.isNotEmpty &&
              upperN != "DIRECT" &&
              upperN != "REJECT" &&
              upperN != "REJECT-DROP" &&
              upperN != "PASS" &&
              upperN != "PASS-RULE" &&
              upperN != "COMPATIBLE" &&
              upperN != "GLOBAL" &&
              upperN != "PROXY") {
            if (!proxyNames.contains(n)) {
              proxyNames.add(n);
            }
          }
        }
      }

      if (proxyNames.isNotEmpty) {
        final hkNodes = proxyNames.where((n) {
          final u = n.toUpperCase();
          return n.contains("香港") || u.contains("HK") || u.contains("HONG KONG");
        }).toList();
        final jpNodes = proxyNames.where((n) {
          final u = n.toUpperCase();
          return n.contains("日本") || u.contains("JP") || u.contains("JAPAN") || n.contains("东京") || n.contains("大阪");
        }).toList();
        final sgNodes = proxyNames.where((n) {
          final u = n.toUpperCase();
          return n.contains("新加坡") || u.contains("SG") || u.contains("SINGAPORE") || n.contains("狮城");
        }).toList();
        final twNodes = proxyNames.where((n) {
          final u = n.toUpperCase();
          return n.contains("台湾") || u.contains("TW") || u.contains("TAIWAN") || n.contains("台北");
        }).toList();
        final usNodes = proxyNames.where((n) {
          final u = n.toUpperCase();
          return n.contains("美国") || u.contains("US") || u.contains("USA") || n.contains("美") || u.contains("UNITED STATES");
        }).toList();
        final krNodes = proxyNames.where((n) {
          final u = n.toUpperCase();
          return n.contains("韩国") || u.contains("KR") || u.contains("KOREA") || n.contains("首尔");
        }).toList();

        final buf = StringBuffer('\nproxy-groups:\n');
        buf.writeln('  - name: 节点选择');
        buf.writeln('    type: select');
        buf.writeln('    proxies:');
        buf.writeln('      - 自动选择');
        buf.writeln('      - 负载均衡');
        buf.writeln('      - 故障转移');
        for (var p in proxyNames) {
          buf.writeln('      - ${_yamlQuote(p)}');
        }
        buf.writeln('      - DIRECT');

        buf.writeln('  - name: 自动选择');
        buf.writeln('    type: url-test');
        buf.writeln('    url: http://www.gstatic.com/generate_204');
        buf.writeln('    interval: 300');
        buf.writeln('    proxies:');
        for (var p in proxyNames) {
          buf.writeln('      - ${_yamlQuote(p)}');
        }

        buf.writeln('  - name: 负载均衡');
        buf.writeln('    type: load-balance');
        buf.writeln('    strategy: round-robin');
        buf.writeln('    url: http://www.gstatic.com/generate_204');
        buf.writeln('    interval: 300');
        buf.writeln('    proxies:');
        for (var p in proxyNames) {
          buf.writeln('      - ${_yamlQuote(p)}');
        }

        buf.writeln('  - name: 故障转移');
        buf.writeln('    type: fallback');
        buf.writeln('    url: http://www.gstatic.com/generate_204');
        buf.writeln('    interval: 300');
        buf.writeln('    proxies:');
        for (var p in proxyNames) {
          buf.writeln('      - ${_yamlQuote(p)}');
        }

        if (hkNodes.isNotEmpty) {
          buf.writeln('  - name: 🇭🇰 香港节点');
          buf.writeln('    type: select');
          buf.writeln('    proxies:');
          for (var p in hkNodes) {
            buf.writeln('      - ${_yamlQuote(p)}');
          }
        }
        if (jpNodes.isNotEmpty) {
          buf.writeln('  - name: 🇯🇵 日本节点');
          buf.writeln('    type: select');
          buf.writeln('    proxies:');
          for (var p in jpNodes) {
            buf.writeln('      - ${_yamlQuote(p)}');
          }
        }
        if (sgNodes.isNotEmpty) {
          buf.writeln('  - name: 🇸🇬 新加坡节点');
          buf.writeln('    type: select');
          buf.writeln('    proxies:');
          for (var p in sgNodes) {
            buf.writeln('      - ${_yamlQuote(p)}');
          }
        }
        if (twNodes.isNotEmpty) {
          buf.writeln('  - name: 🇹🇼 台湾节点');
          buf.writeln('    type: select');
          buf.writeln('    proxies:');
          for (var p in twNodes) {
            buf.writeln('      - ${_yamlQuote(p)}');
          }
        }
        if (usNodes.isNotEmpty) {
          buf.writeln('  - name: 🇺🇸 美国节点');
          buf.writeln('    type: select');
          buf.writeln('    proxies:');
          for (var p in usNodes) {
            buf.writeln('      - ${_yamlQuote(p)}');
          }
        }
        if (krNodes.isNotEmpty) {
          buf.writeln('  - name: 🇰🇷 韩国节点');
          buf.writeln('    type: select');
          buf.writeln('    proxies:');
          for (var p in krNodes) {
            buf.writeln('      - ${_yamlQuote(p)}');
          }
        }

        buf.writeln('  - name: GLOBAL');
        buf.writeln('    type: select');
        buf.writeln('    proxies:');
        buf.writeln('      - 节点选择');
        buf.writeln('      - 自动选择');
        buf.writeln('      - 负载均衡');
        buf.writeln('      - 故障转移');
        for (var p in proxyNames) {
          buf.writeln('      - ${_yamlQuote(p)}');
        }
        buf.writeln('      - DIRECT');

        filteredLines += buf.toString();

        if (!filteredLines.contains('rules:') && !filteredLines.contains('"rules":')) {
          filteredLines += '''\n
rules:
  - MATCH,节点选择
''';
        }
      }
    }

    // Apply client-fingerprint to proxies if configured (Modern Mihomo sets it per proxy node)
    if (fingerprint.isNotEmpty &&
        fingerprint != 'none' &&
        fingerprint != 'no-overwrite') {
      final fpRegex = RegExp(r'client-fingerprint:\s*[^,}\s#]+');
      final lines = filteredLines.split('\n');
      final newLines = <String>[];
      bool inProxies = false;
      bool blockHasTlsHint = false;
      bool blockHasFp = false;
      int? proxyItemIndentLen;
      String? blockIndent;
      String? blockFieldIndent;

      void flushMultilineProxy() {
        if (blockIndent != null &&
            blockHasTlsHint &&
            !blockHasFp &&
            blockFieldIndent != null) {
          newLines.add(
            '${blockFieldIndent}client-fingerprint: ${_formatYamlScalar(fingerprint)}',
          );
        }
        blockIndent = null;
        blockFieldIndent = null;
        blockHasTlsHint = false;
        blockHasFp = false;
      }

      for (final line in lines) {
        final tr = line.trim();
        if (RegExp(r'^proxies\s*:(?:\s*#.*)?$').hasMatch(line)) {
          flushMultilineProxy();
          inProxies = true;
          proxyItemIndentLen = null;
          newLines.add(line);
          continue;
        }
        if (inProxies &&
            tr.isNotEmpty &&
            !tr.startsWith('#') &&
            !line.startsWith(' ') &&
            !line.startsWith('\t') &&
            !tr.startsWith('-')) {
          flushMultilineProxy();
          inProxies = false;
          proxyItemIndentLen = null;
        }

        if (!inProxies) {
          newLines.add(line);
          continue;
        }

        final inlineStart = RegExp(r'^(\s*)-\s*\{').firstMatch(line);
        if (inlineStart != null) {
          final itemIndentLen = inlineStart.group(1)!.length;
          if (proxyItemIndentLen == null || itemIndentLen <= proxyItemIndentLen) {
            proxyItemIndentLen ??= itemIndentLen;
            flushMultilineProxy();
            String updated = line;
            if (fpRegex.hasMatch(line)) {
              updated = line.replaceAll(
                fpRegex,
                'client-fingerprint: ${_formatYamlScalar(fingerprint)}',
              );
            } else if (line.contains('type:') &&
                (line.contains('tls') ||
                    line.contains('sni:') ||
                    line.contains('servername:') ||
                    line.contains(': 443'))) {
              final braceIdx = line.lastIndexOf('}');
              if (braceIdx >= 0) {
                updated =
                    '${line.substring(0, braceIdx)}, client-fingerprint: ${_formatYamlScalar(fingerprint)}${line.substring(braceIdx)}';
              }
            }
            newLines.add(updated);
            continue;
          }
        }

        final listItemMatch = RegExp(r'^(\s*)(-\s+)\S').firstMatch(line);
        if (listItemMatch != null) {
          final itemIndent = listItemMatch.group(1)!;
          // Only treat list items at the top-level proxy indent as new proxy
          // entries; deeper "- ..." items (e.g. alpn: - h2) belong to the
          // current proxy node and must NOT flush or start a new block.
          if (proxyItemIndentLen == null ||
              itemIndent.length <= proxyItemIndentLen) {
            proxyItemIndentLen ??= itemIndent.length;
            flushMultilineProxy();
            blockIndent = itemIndent;
            blockFieldIndent = ' ' * (itemIndent.length + listItemMatch.group(2)!.length);
            blockHasTlsHint = tr.contains('type:') &&
                (tr.contains('tls') ||
                    tr.contains('sni:') ||
                    tr.contains('servername:') ||
                    tr.contains(': 443'));
            blockHasFp = fpRegex.hasMatch(line);
            newLines.add(
              blockHasFp
                  ? line.replaceAll(
                      fpRegex,
                      'client-fingerprint: ${_formatYamlScalar(fingerprint)}',
                    )
                  : line,
            );
            continue;
          }
        }

        if (blockIndent != null) {
          if (fpRegex.hasMatch(line)) {
            blockHasFp = true;
            newLines.add(
              line.replaceAll(
                fpRegex,
                'client-fingerprint: ${_formatYamlScalar(fingerprint)}',
              ),
            );
            continue;
          }
          if ((tr.startsWith('tls:') && tr.contains('true')) ||
              tr.startsWith('sni:') ||
              tr.startsWith('servername:') ||
              tr == 'port: 443') {
            blockHasTlsHint = true;
          }
        }
        newLines.add(line);
      }
      flushMultilineProxy();
      filteredLines = newLines.join('\n');
    }

    final tailBuf = StringBuffer();
    if (emitProxyGroups) {
      _writeYamlEntry(tailBuf, 'proxy-groups', patch['proxy-groups'], 0);
    }
    if (emitRuleProviders) {
      _writeYamlEntry(tailBuf, 'rule-providers', patch['rule-providers'], 0);
    }
    if (emitSubRules) {
      _writeYamlEntry(tailBuf, 'sub-rules', patch['sub-rules'], 0);
    }

    final mergedRules = <dynamic>[];
    final extMap = (patch != null && patch['extension'] is Map)
        ? (patch['extension'] as Map)
        : null;
    if (extMap != null && extMap['append_rules'] is List) {
      for (final r in extMap['append_rules'] as List) {
        final s = r?.toString().trim() ?? '';
        if (s.isNotEmpty) mergedRules.add(s);
      }
    }
    if (patch != null && patch['rules'] is List) {
      for (final r in patch['rules'] as List) {
        final s = r?.toString().trim() ?? '';
        if (s.isNotEmpty) mergedRules.add(s);
      }
    }

    if (mergedRules.isNotEmpty) {
      final rulesItemsBuf = StringBuffer();
      _writeYamlListItems(rulesItemsBuf, mergedRules, 1);
      var rulesItemsStr = rulesItemsBuf.toString().trimRight();
      if (!overwriteRules &&
          RegExp(r'^rules\s*:(?:[ \t]*#.*)?\n(?:[ \t]*(?:#.*)?\n)*-(?: |$)',
                  multiLine: true)
              .hasMatch(filteredLines)) {
        // The profile writes its rules at column 0; items inserted above them
        // must use the same indentation or the document stops being valid.
        final flushBuf = StringBuffer();
        _writeYamlListItems(flushBuf, mergedRules, 0);
        rulesItemsStr = flushBuf.toString().trimRight();
      }
      if (overwriteRules) {
        tailBuf.writeln('rules:');
        tailBuf.writeln(rulesItemsStr);
      } else {
        final rulesEmptyRe = RegExp(r'^rules\s*:\s*\[\s*\].*$', multiLine: true);
        final rulesHeaderRe = RegExp(r'^rules\s*:(?:\s*#.*)?$', multiLine: true);
        if (rulesEmptyRe.hasMatch(filteredLines)) {
          filteredLines = filteredLines.replaceFirst(
            rulesEmptyRe,
            'rules:\n$rulesItemsStr',
          );
        } else if (rulesHeaderRe.hasMatch(filteredLines)) {
          filteredLines = filteredLines.replaceFirst(
            rulesHeaderRe,
            'rules:\n$rulesItemsStr',
          );
        } else {
          tailBuf.writeln('rules:');
          tailBuf.writeln(rulesItemsStr);
        }
      }
    }

    final tailStr = tailBuf.toString().trimRight();
    if (tailStr.isNotEmpty) {
      filteredLines = '${filteredLines.trimRight()}\n\n$tailStr\n';
    }

    final baseDir = _savedConfig?.base_dir.isNotEmpty == true
        ? _savedConfig!.base_dir
        : Directory.current.path;
    try {
      if (!Directory(baseDir).existsSync()) {
        Directory(baseDir).createSync(recursive: true);
      }
    } catch (_) {}
    final runtimePath = '$baseDir/runtime_active_config.yaml';
    final tmpPath = '$runtimePath.tmp';
    try {
      final combined = '${header.trimRight()}\n\n${filteredLines.trimLeft()}';
      await File(tmpPath).writeAsString(combined, flush: true);
      await File(tmpPath).rename(runtimePath);
      return runtimePath;
    } catch (_) {
      try {
        final tmpFile = File(tmpPath);
        if (tmpFile.existsSync()) {
          await tmpFile.delete();
        }
      } catch (_) {}
      return profileFile;
    }
  }

  // Real-time Traffic Monitoring
  static int _lastUp = 0;
  static int _lastDown = 0;
  static bool _trafficMonitoring = false;
  static int _trafficGeneration = 0;
  static StreamSubscription? _trafficSub;
  static HttpClient? _trafficClient;

  static void _startTrafficMonitor(int port, String secret) {
    _trafficGeneration++;
    _trafficMonitoring = true;
    _listenTraffic(port, secret, _trafficGeneration);
  }

  static void _listenTraffic(int port, String secret, int gen) {
    if (!_trafficMonitoring || gen != _trafficGeneration) return;
    _trafficSub?.cancel();
    _trafficSub = null;
    _trafficClient?.close(force: true);
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 3);
    _trafficClient = client;
    client.getUrl(Uri.parse("http://127.0.0.1:$port/traffic")).then((req) {
      if (secret.isNotEmpty) {
        req.headers.set('Authorization', 'Bearer $secret');
      }
      return req.close();
    }).then((resp) {
      if (!_trafficMonitoring || gen != _trafficGeneration) {
        client.close(force: true);
        return;
      }
      _trafficSub = resp
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen((line) {
        if (gen != _trafficGeneration) return;
        try {
          if (line.trim().isNotEmpty) {
            final json = jsonDecode(line.trim());
            _lastUp = json['up'] ?? 0;
            _lastDown = json['down'] ?? 0;
          }
        } catch (_) {}
      }, onDone: () {
        if (_trafficMonitoring && gen == _trafficGeneration) {
          Future.delayed(
            const Duration(seconds: 1),
            () => _listenTraffic(port, secret, gen),
          );
        }
      }, onError: (_) {
        if (_trafficMonitoring && gen == _trafficGeneration) {
          Future.delayed(
            const Duration(seconds: 1),
            () => _listenTraffic(port, secret, gen),
          );
        }
      });
    }).catchError((_) {
      if (_trafficMonitoring && gen == _trafficGeneration) {
        Future.delayed(
          const Duration(seconds: 1),
          () => _listenTraffic(port, secret, gen),
        );
      }
    });
  }

  static void _stopTrafficMonitor() {
    _trafficGeneration++;
    _trafficMonitoring = false;
    _trafficSub?.cancel();
    _trafficSub = null;
    _trafficClient?.close(force: true);
    _trafficClient = null;
    _lastUp = 0;
    _lastDown = 0;
  }

  static String? _pidFilePath([String? workDir]) {
    final dir = (workDir != null && workDir.isNotEmpty)
        ? workDir
        : (_savedConfig?.work_dir.isNotEmpty == true
            ? _savedConfig!.work_dir
            : (_savedConfig?.base_dir.isNotEmpty == true
                ? _savedConfig!.base_dir
                : null));
    if (dir == null || dir.isEmpty) return null;
    return '$dir/wmimoService.pid';
  }

  /// Whether [name], a process name or executable path, is the core binary.
  @visibleForTesting
  static bool isCoreProcessName(String? name) {
    if (name == null) return false;
    final base = name.trim().split(RegExp(r'[\\/]')).last.toLowerCase();
    return base == 'wmimoservice' || base == 'wmimoservice.exe';
  }

  /// The name of the running process [pid], or null when it is gone or cannot
  /// be determined. Callers must treat null as "do not touch".
  static Future<String?> _processName(int pid) async {
    try {
      if (Platform.isLinux || Platform.isAndroid) {
        final comm = File('/proc/$pid/comm');
        return await comm.exists() ? (await comm.readAsString()).trim() : null;
      }
      if (Platform.isMacOS) {
        final res = await Process.run('ps', ['-p', '$pid', '-o', 'comm=']);
        final out = res.stdout.toString().trim();
        return res.exitCode == 0 && out.isNotEmpty ? out : null;
      }
      if (Platform.isWindows) {
        final res = await Process.run('tasklist', [
          '/FI',
          'PID eq $pid',
          '/FO',
          'CSV',
          '/NH',
        ]);
        final line = res.stdout
            .toString()
            .split('\n')
            .map((l) => l.trim())
            .firstWhere((l) => l.startsWith('"'), orElse: () => '');
        // "Image Name","PID",...: the PID column guards against a loose match.
        final cols = line.split('","');
        if (cols.length < 2) return null;
        return cols[1] == '$pid' ? cols[0].replaceAll('"', '') : null;
      }
    } catch (_) {}
    return null;
  }

  static Future<void> cleanupOrphanedCore([String? workDir]) async {
    if (Platform.isIOS) return;
    final pidPath = _pidFilePath(workDir);
    if (pidPath == null) return;
    final pidFile = File(pidPath);
    if (!pidFile.existsSync()) return;
    try {
      final raw = (await pidFile.readAsString()).trim();
      final pid = int.tryParse(raw);
      // The PID file outlives a reboot or crash. By now the number may belong to
      // an unrelated program, so only a process that is still the core is killed.
      if (pid != null &&
          pid > 0 &&
          pid != dartPid() &&
          isCoreProcessName(await _processName(pid))) {
        if (Platform.isWindows) {
          await Process.run('taskkill', ['/F', '/PID', '$pid']);
        } else {
          final killed = Process.killPid(pid, ProcessSignal.sigterm);
          if (killed) {
            await Future.delayed(const Duration(milliseconds: 150));
            try {
              Process.killPid(pid, ProcessSignal.sigkill);
            } catch (_) {}
          }
        }
      }
    } catch (_) {}
    try {
      if (pidFile.existsSync()) {
        await pidFile.delete();
      }
    } catch (_) {}
  }

  static int dartPid() {
    return pid;
  }

  static bool _isOperating = false;
  static bool _cancelRequested = false;
  static String activeNodeName = "";
  static String activeMode = "";
  static String activeProfileName = "";

  static Future<void> updateNotification({
    String? nodeName,
    String? mode,
    String? profileName,
  }) async {
    if (nodeName != null && nodeName.isNotEmpty) activeNodeName = nodeName;
    if (mode != null && mode.isNotEmpty) activeMode = mode;
    if (profileName != null && profileName.isNotEmpty) activeProfileName = profileName;
  }

  static void _notifyState(
    FlutterVpnServiceState newState, [
    Map<String, String> params = const {},
  ]) {
    _state = newState;
    for (var l in _listeners) {
      try {
        l(_state, params);
      } catch (_) {}
    }
  }

  static Future<void> _stopInternal() async {
    _stopTrafficMonitor();
    activeNodeName = "";
    activeMode = "";
    activeProfileName = "";
    final wasConnectedWithoutDartProc =
        Platform.isAndroid &&
        _coreProcess == null &&
        _state == FlutterVpnServiceState.connected;
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        await platform.invokeMethod('stopVpnService');
      } catch (_) {}
    }
    if (wasConnectedWithoutDartProc) {
      await Future.delayed(const Duration(milliseconds: 150));
    }
    if (Platform.isAndroid) {
      try {
        const widgetChannel = MethodChannel('com.wmimo.app/widget');
        await widgetChannel.invokeMethod('registerCorePid', {'pid': 0});
      } catch (_) {}
    }
    final proc = _coreProcess;
    _coreProcess = null;
    if (proc != null) {
      try {
        proc.kill(ProcessSignal.sigterm);
        await proc.exitCode.timeout(
          const Duration(milliseconds: 300),
          onTimeout: () {
            try {
              proc.kill(ProcessSignal.sigkill);
            } catch (_) {}
            return -1;
          },
        );
      } catch (_) {
        try {
          proc.kill();
        } catch (_) {}
      }
    }
    await cleanupOrphanedCore();
    if (Platform.isWindows) {
      try {
        await Process.run('taskkill', ['/F', '/IM', 'wmimoService.exe']);
      } catch (_) {}
    }
    // Stopping must not wipe a proxy the user set up themselves (a corporate
    // proxy, desktop settings, TUN-only use). Clear it only while it still
    // points at this core's port.
    if (await getSystemProxyEnable({
      'port': _savedConfig?.mixed_port ?? 7890,
    })) {
      await cleanSystemProxy();
    }
  }

  static Future<VpnServiceWaitResult> start(Duration timeout) async {
    if (_isOperating) {
      if (_state == FlutterVpnServiceState.connected) {
        return VpnServiceWaitResult(type: VpnServiceWaitType.done);
      }
      return VpnServiceWaitResult(
        type: VpnServiceWaitType.error,
        err: VpnServiceResultError(409, "操作进行中，请稍候"),
      );
    }
    _isOperating = true;
    _cancelRequested = false;
    _notifyState(FlutterVpnServiceState.connecting);

    try {
      final coreExe = await _resolveCorePath();
      final configFile = await _resolveConfigFile();

      if (!Platform.isIOS && !File(coreExe).existsSync()) {
        _notifyState(FlutterVpnServiceState.disconnected);
        return VpnServiceWaitResult(
          type: VpnServiceWaitType.error,
          err: VpnServiceResultError(404, "Mihomo 内核执行文件未找到: $coreExe"),
        );
      }

      if (configFile.isEmpty || !File(configFile).existsSync()) {
        _notifyState(FlutterVpnServiceState.disconnected);
        return VpnServiceWaitResult(
          type: VpnServiceWaitType.error,
          err: VpnServiceResultError(404, "配置文件未找到: $configFile"),
        );
      }

      await _stopInternal();

      if (Platform.isIOS) {
        try {
          final mixedPort = _savedConfig?.mixed_port ?? 7890;
          final controlPort = _savedConfig?.control_port ?? 9090;
          final secret = _savedConfig?.secret ?? "";

          // Sync config file to App Group shared container if accessible
          try {
            final groupDir = await getAppGroupDirectory("group.com.wmimo.app");
            if (groupDir != null) {
              final targetConfig = File("${groupDir.path}/config.json");
              await File(configFile).copy(targetConfig.path);
            }
          } catch (_) {}

          const platform = MethodChannel('com.wmimo.app/native_helper');
          final dynamic success = await platform.invokeMethod('startVpnService', {
            'mixedPort': mixedPort,
            'configPath': configFile,
          });

          if (success == true) {
            final stopwatch = Stopwatch()..start();
            String lastStatus = 'connecting';
            bool connected = false;
            while (stopwatch.elapsed < timeout && !_cancelRequested) {
              try {
                final statusStr =
                    await platform.invokeMethod<String>('getVpnStatus');
                if (statusStr != null && statusStr.isNotEmpty) {
                  lastStatus = statusStr;
                  if (statusStr == 'connected') {
                    connected = true;
                    break;
                  }
                  if (statusStr == 'disconnected' &&
                      stopwatch.elapsed > const Duration(seconds: 2)) {
                    break;
                  }
                }
              } catch (_) {}
              await Future.delayed(const Duration(milliseconds: 200));
            }

            if (_cancelRequested) {
              await _stopInternal();
              _notifyState(FlutterVpnServiceState.disconnected);
              return VpnServiceWaitResult(
                type: VpnServiceWaitType.error,
                err: VpnServiceResultError(499, "操作已取消"),
              );
            }

            if (connected) {
              _startTrafficMonitor(controlPort, secret);
              _notifyState(FlutterVpnServiceState.connected);
              return VpnServiceWaitResult(type: VpnServiceWaitType.done);
            } else {
              await _stopInternal();
              _notifyState(FlutterVpnServiceState.disconnected);
              return VpnServiceWaitResult(
                type: VpnServiceWaitType.error,
                err: VpnServiceResultError(
                  500,
                  "iOS NetworkExtension VPN 启动未就绪 ($lastStatus)",
                ),
              );
            }
          } else {
            _notifyState(FlutterVpnServiceState.disconnected);
            return VpnServiceWaitResult(
              type: VpnServiceWaitType.error,
              err: VpnServiceResultError(500, "iOS NetworkExtension VPN 启动失败"),
            );
          }
        } catch (e) {
          _notifyState(FlutterVpnServiceState.disconnected);
          return VpnServiceWaitResult(
            type: VpnServiceWaitType.error,
            err: VpnServiceResultError(500, "iOS NetworkExtension VPN 启动异常: $e"),
          );
        }
      }

      final workDir = await _resolveWorkDir(coreExe);
      if (Platform.isAndroid) {
        unawaited(
          syncAndroidNativeStartConfig(configFile: configFile, workDir: workDir),
        );
      }

      _ensureWintunAvailable(workDir, coreExe);

      final args = ['-d', workDir, '-f', configFile];
      final spawnedProcess = await Process.start(coreExe, args, mode: ProcessStartMode.normal);
      _coreProcess = spawnedProcess;
      final pidPath = _pidFilePath(workDir);
      if (pidPath != null) {
        try {
          await File(pidPath).writeAsString('${spawnedProcess.pid}', flush: true);
        } catch (_) {}
      }
      if (Platform.isAndroid) {
        try {
          const widgetChannel = MethodChannel('com.wmimo.app/widget');
          unawaited(
            widgetChannel
                .invokeMethod('registerCorePid', {'pid': spawnedProcess.pid})
                .catchError((_) => null),
          );
        } catch (_) {}
      }

      final outBuffer = StringBuffer();
      final errBuffer = StringBuffer();
      const int maxLogBytes = 5 * 1024 * 1024;
      final String logPath = _savedConfig?.log_path ?? '';
      IOSink? logSink;
      int currentLogBytes = 0;
      bool rotatingLog = false;
      bool logClosed = false;

      if (logPath.isNotEmpty) {
        try {
          final logFile = File(logPath);
          if (logFile.existsSync()) {
            currentLogBytes = logFile.lengthSync();
            if (currentLogBytes > maxLogBytes) {
              final oldFile = File('$logPath.old');
              if (oldFile.existsSync()) {
                oldFile.deleteSync();
              }
              logFile.renameSync(oldFile.path);
              currentLogBytes = 0;
            }
          }
          logSink = logFile.openWrite(mode: FileMode.append);
        } catch (_) {}
      }

      void writeCoreLog(String data) {
        if (logClosed || logPath.isEmpty || logSink == null) return;
        try {
          logSink!.write(data);
          currentLogBytes += data.length;
        } catch (_) {}
        if (currentLogBytes > maxLogBytes && !rotatingLog) {
          rotatingLog = true;
          final oldSink = logSink;
          logSink = null;
          () async {
            try {
              await oldSink?.flush();
              await oldSink?.close();
              if (logClosed) return;
              final logFile = File(logPath);
              final oldFile = File('$logPath.old');
              if (await oldFile.exists()) {
                await oldFile.delete();
              }
              if (await logFile.exists()) {
                await logFile.rename(oldFile.path);
              }
              currentLogBytes = 0;
              if (!logClosed) {
                logSink = logFile.openWrite(mode: FileMode.append);
              }
            } catch (_) {
              if (!logClosed && logSink == null) {
                try {
                  logSink = File(logPath).openWrite(mode: FileMode.append);
                } catch (_) {}
              }
            } finally {
              rotatingLog = false;
            }
          }();
        }
      }

      spawnedProcess.stdout
          .transform(const Utf8Decoder(allowMalformed: true))
          .listen((data) {
        if (outBuffer.length < 16384) {
          outBuffer.write(data);
        }
        writeCoreLog(data);
      });
      spawnedProcess.stderr
          .transform(const Utf8Decoder(allowMalformed: true))
          .listen((data) {
        if (errBuffer.length < 16384) {
          errBuffer.write(data);
        }
        writeCoreLog(data);
      });
      spawnedProcess.exitCode.then((code) async {
        logClosed = true;
        try {
          await logSink?.flush();
          await logSink?.close();
          logSink = null;
        } catch (_) {}
        if (pidPath != null) {
          try {
            final f = File(pidPath);
            if (f.existsSync() && f.readAsStringSync().trim() == '${spawnedProcess.pid}') {
              await f.delete();
            }
          } catch (_) {}
        }
        if (identical(_coreProcess, spawnedProcess)) {
          _coreProcess = null;
          _stopTrafficMonitor();
          _notifyState(FlutterVpnServiceState.disconnected);
        }
      });

      final port = _savedConfig?.control_port ?? 9090;
      final secret = _savedConfig?.secret ?? "";
      bool ready = false;
      final stopwatch = Stopwatch()..start();

      while (stopwatch.elapsed < timeout) {
        if (_coreProcess == null || _cancelRequested) {
          break;
        }
        HttpClient? client;
        try {
          client = HttpClient()
            ..connectionTimeout = const Duration(milliseconds: 200);
          final req = await client
              .getUrl(Uri.parse("http://127.0.0.1:$port/version"));
          if (secret.isNotEmpty) {
            req.headers.set('Authorization', 'Bearer $secret');
          }
          final resp = await req.close();
          if (resp.statusCode == 200) {
            ready = true;
            break;
          }
        } catch (_) {
        } finally {
          client?.close(force: true);
        }
        await Future.delayed(const Duration(milliseconds: 100));
      }

      if (_cancelRequested) {
        await _stopInternal();
        _notifyState(FlutterVpnServiceState.disconnected);
        return VpnServiceWaitResult(
          type: VpnServiceWaitType.error,
          err: VpnServiceResultError(499, "操作已取消"),
        );
      }

      if (!ready) {
        final errorDetail = errBuffer.toString().trim().isNotEmpty
            ? errBuffer.toString().trim()
            : outBuffer.toString().trim();
        await _stopInternal();
        _notifyState(FlutterVpnServiceState.disconnected);
        return VpnServiceWaitResult(
          type: VpnServiceWaitType.error,
          err: VpnServiceResultError(
            500,
            errorDetail.isNotEmpty
                ? "核心启动失败: $errorDetail"
                : "等待核心启动超时 (端口 $port 无响应)",
          ),
        );
      }

      // Verify TUN mode initialization on Windows
      if (Platform.isWindows && (_savedConfig?.tun_mode ?? false)) {
        final logs = "${errBuffer.toString()}\n${outBuffer.toString()}";
        if (logs.contains("configure tun interface: Access is denied") ||
            logs.contains("Start TUN listening error")) {
          await _stopInternal();
          _notifyState(FlutterVpnServiceState.disconnected);
          return VpnServiceWaitResult(
            type: VpnServiceWaitType.error,
            err: VpnServiceResultError(
              403,
              "tunCreateAdapterFailedAdmin",
            ),
          );
        }
      }

      // Start Real-time Traffic Listener
      _startTrafficMonitor(port, secret);

      if (Platform.isAndroid) {
        try {
          const platform = MethodChannel('com.wmimo.app/native_helper');
          await platform.invokeMethod(
            'startVpnService',
            _buildAndroidVpnServiceArgs(),
          );
        } catch (_) {}
      }

      _notifyState(FlutterVpnServiceState.connected);
      return VpnServiceWaitResult(type: VpnServiceWaitType.done);
    } catch (e) {
      await _stopInternal();
      _notifyState(FlutterVpnServiceState.disconnected);
      return VpnServiceWaitResult(
        type: VpnServiceWaitType.error,
        err: VpnServiceResultError(500, "启动核心异常: $e"),
      );
    } finally {
      _isOperating = false;
    }
  }

  static Future<VpnServiceWaitResult> restart(Duration timeout) async {
    await stop();
    return await start(timeout);
  }

  static Future<void> stop() async {
    _cancelRequested = true;
    if (_isOperating) {
      await _stopInternal();
      _notifyState(FlutterVpnServiceState.disconnected);
      return;
    }
    _isOperating = true;
    _notifyState(FlutterVpnServiceState.disconnecting);
    try {
      await _stopInternal();
      _notifyState(FlutterVpnServiceState.disconnected);
    } finally {
      _isOperating = false;
    }
  }

  static Map<String, dynamic> _buildAndroidVpnServiceArgs({
    bool? perAppEnable,
    bool? perAppWhitelist,
    List<String>? perAppPackages,
  }) {
    final mtu = (_savedConfig?.tun_mtu ?? 1500).clamp(1280, 9000);
    return {
      'mixedPort': _savedConfig?.mixed_port ?? 7890,
      'mtu': mtu,
      'keepVpnOnTaskRemoved': _savedConfig?.keep_vpn_on_task_removed ?? true,
      'wakeLock': _savedConfig?.wake_lock ?? false,
      'autoConnectAtBoot': _savedConfig?.auto_connect_at_boot ?? false,
      'notificationContent': _savedConfig?.notification_content,
      'notificationDisconnect': _savedConfig?.notification_disconnect,
      'perAppEnable': perAppEnable ?? (_savedConfig?.per_app_enable ?? false),
      'perAppWhitelist':
          perAppWhitelist ?? (_savedConfig?.per_app_whitelist ?? false),
      'perAppPackages':
          perAppPackages ?? (_savedConfig?.per_app_packages ?? []),
    };
  }

  /// Updates Android VPN keep-alive preference on task removal.
  static Future<bool> updateVpnKeepAlive(bool keepAlive) async {
    if (_savedConfig != null) {
      _savedConfig!.keep_vpn_on_task_removed = keepAlive;
    }
    if (!Platform.isAndroid) return false;
    unawaited(syncAndroidNativeStartConfig());
    try {
      const platform = MethodChannel('com.wmimo.app/native_helper');
      final ok = await platform.invokeMethod<bool>('updateVpnKeepAlive', {
        'keepVpnOnTaskRemoved': keepAlive,
      });
      return ok ?? true;
    } catch (_) {
      return false;
    }
  }

  /// Updates Android VPN per-app routing live without restarting the Mihomo core process.
  static Future<bool> updateAndroidPerApp({
    required bool enable,
    required bool whitelist,
    required List<String> packages,
  }) async {
    final cleaned = packages.map((e) => e.trim()).where((e) => e.isNotEmpty).toSet().toList();
    if (_savedConfig != null) {
      _savedConfig!.per_app_enable = enable;
      _savedConfig!.per_app_whitelist = whitelist;
      _savedConfig!.per_app_packages = cleaned;
    }
    if (Platform.isAndroid) {
      unawaited(syncAndroidNativeStartConfig());
    }
    final stateNow = await currentState;
    if (!Platform.isAndroid || stateNow != FlutterVpnServiceState.connected) {
      return false;
    }
    try {
      const platform = MethodChannel('com.wmimo.app/native_helper');
      await platform.invokeMethod(
        'startVpnService',
        _buildAndroidVpnServiceArgs(
          perAppEnable: enable,
          perAppWhitelist: whitelist,
          perAppPackages: cleaned,
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> setAlwaysOn(bool enable) async {
    if (Platform.isIOS || Platform.isMacOS) {
      try {
        const platform = MethodChannel('com.wmimo.app/native_helper');
        await platform.invokeMethod('setAlwaysOn', {'enable': enable});
      } catch (_) {}
    }
  }

  /// Updates Android wake lock preference live without restarting the VPN.
  static Future<bool> updateWakeLock(bool enable) async {
    if (!Platform.isAndroid) return false;
    try {
      const platform = MethodChannel('com.wmimo.app/native_helper');
      final ok = await platform.invokeMethod<bool>('updateWakeLock', {
        'wakeLock': enable,
      });
      return ok ?? true;
    } catch (_) {
      return false;
    }
  }

  /// Updates Android auto-connect-at-boot preference immediately in SharedPreferences.
  static Future<bool> updateAutoConnectAtBoot(bool enable) async {
    if (!Platform.isAndroid) return false;
    try {
      const platform = MethodChannel('com.wmimo.app/native_helper');
      final ok = await platform.invokeMethod<bool>('updateAutoConnectAtBoot', {
        'autoConnectAtBoot': enable,
      });
      return ok ?? true;
    } catch (_) {
      return false;
    }
  }

  /// Opens Android system VPN settings so the user can configure OS Always-on VPN.
  static Future<bool> openAndroidVpnSettings() async {
    if (!Platform.isAndroid) return false;
    try {
      const platform = MethodChannel('com.wmimo.app/native_helper');
      final ok = await platform.invokeMethod<bool>('openVpnSettings');
      return ok ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<String?> setExcludeFromRecents(bool enable) async {
    if (!Platform.isAndroid) return null;
    try {
      const platform = MethodChannel('com.wmimo.app/native_helper');
      return await platform.invokeMethod<String>('setExcludeFromRecents', {
        'enable': enable,
      });
    } catch (e) {
      return e.toString();
    }
  }

  static Future<void> setSystemProxy(dynamic options) async {
    String host = "127.0.0.1";
    int port = 7890;
    final List<String> extraBypass = [];

    try {
      if (options != null) {
        if (options is Map) {
          host = options['host']?.toString() ?? host;
          final p = options['port'];
          if (p is int) {
            port = p;
          } else if (p != null) {
            port = int.tryParse(p.toString()) ?? port;
          }
          final rawBypass = options['bypassDomains'] ?? options['bypassDomain'];
          if (rawBypass is Iterable) {
            for (var item in rawBypass) {
              if (item != null) {
                final s = item.toString().trim();
                if (s.isNotEmpty) extraBypass.add(s);
              }
            }
          } else if (rawBypass is String && rawBypass.trim().isNotEmpty) {
            for (var item in rawBypass.split(RegExp(r'[;,]'))) {
              final s = item.trim();
              if (s.isNotEmpty) extraBypass.add(s);
            }
          }
        } else {
          try {
            host = options.host?.toString() ?? host;
          } catch (_) {}
          try {
            final p = options.port;
            if (p is int) {
              port = p;
            } else if (p != null) {
              port = int.tryParse(p.toString()) ?? port;
            }
          } catch (_) {}

          dynamic rawBypass;
          try {
            rawBypass = options.bypassDomains;
          } catch (_) {}
          if (rawBypass == null) {
            try {
              rawBypass = options.bypassDomain;
            } catch (_) {}
          }

          if (rawBypass is Iterable) {
            for (var item in rawBypass) {
              if (item != null) {
                final s = item.toString().trim();
                if (s.isNotEmpty) extraBypass.add(s);
              }
            }
          } else if (rawBypass is String && rawBypass.trim().isNotEmpty) {
            for (var item in rawBypass.split(RegExp(r'[;,]'))) {
              final s = item.trim();
              if (s.isNotEmpty) extraBypass.add(s);
            }
          }
        }
      }
    } catch (_) {}

    if (Platform.isWindows) {
      final defaultWindowsBypass = [
        "<local>",
        "localhost",
        "127.*",
        "10.*",
        "172.16.*",
        "172.17.*",
        "172.18.*",
        "172.19.*",
        "172.20.*",
        "172.21.*",
        "172.22.*",
        "172.23.*",
        "172.24.*",
        "172.25.*",
        "172.26.*",
        "172.27.*",
        "172.28.*",
        "172.29.*",
        "172.30.*",
        "172.31.*",
        "192.168.*",
      ];
      final allWindowsBypass = <String>{};
      allWindowsBypass.addAll(defaultWindowsBypass);
      for (var item in extraBypass) {
        if (item.isNotEmpty) {
          allWindowsBypass.add(item);
        }
      }
      final bypass = allWindowsBypass.join(";");

      try {
        await Process.run('reg', [
          'add',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings',
          '/v',
          'ProxyEnable',
          '/t',
          'REG_DWORD',
          '/d',
          '1',
          '/f'
        ]);
        await Process.run('reg', [
          'add',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings',
          '/v',
          'ProxyServer',
          '/t',
          'REG_SZ',
          '/d',
          '$host:$port',
          '/f'
        ]);
        await Process.run('reg', [
          'add',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings',
          '/v',
          'ProxyOverride',
          '/t',
          'REG_SZ',
          '/d',
          bypass,
          '/f'
        ]);
        _refreshWinINetSettings();
      } catch (_) {}
    } else if (Platform.isMacOS) {
      try {
        final services = await _getMacNetworkServices();
        final defaultMacBypass = [
          "localhost",
          "127.0.0.1",
          "192.168.0.0/16",
          "10.0.0.0/8",
          "172.16.0.0/12",
          "*.local",
        ];
        final allMacBypass = <String>{...defaultMacBypass, ...extraBypass}.toList();
        for (final service in services) {
          await Process.run('networksetup', ['-setwebproxy', service, host, '$port']);
          await Process.run('networksetup', ['-setsecurewebproxy', service, host, '$port']);
          await Process.run('networksetup', ['-setsocksfirewallproxy', service, host, '$port']);
          await Process.run('networksetup', ['-setproxybypassdomains', service, ...allMacBypass]);
          await Process.run('networksetup', ['-setwebproxystate', service, 'on']);
          await Process.run('networksetup', ['-setsecurewebproxystate', service, 'on']);
          await Process.run('networksetup', ['-setsocksfirewallproxystate', service, 'on']);
        }
      } catch (_) {}
    } else if (Platform.isLinux) {
      final defaultLinuxBypass = [
        'localhost',
        '127.0.0.0/8',
        '::1',
        '10.0.0.0/8',
        '192.168.0.0/16',
        '172.16.0.0/12',
      ];
      final allLinuxBypass = <String>{...defaultLinuxBypass, ...extraBypass}.toList();
      final linuxBypassGSettings = "[${allLinuxBypass.map((e) => "'${e.replaceAll("'", r"\'")}'").join(', ')}]";
      try {
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy', 'mode', 'manual']);
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy.http', 'host', host]);
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy.http', 'port', '$port']);
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy.https', 'host', host]);
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy.https', 'port', '$port']);
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy.socks', 'host', host]);
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy.socks', 'port', '$port']);
        await Process.run('gsettings', [
          'set',
          'org.gnome.system.proxy',
          'ignore-hosts',
          linuxBypassGSettings,
        ]);
      } catch (_) {}

      // KDE Plasma support
      try {
        final kwrite = (await Process.run('which', ['kwriteconfig6'])).exitCode == 0 ? 'kwriteconfig6' : 'kwriteconfig5';
        await Process.run(kwrite, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'ProxyType', '1']);
        await Process.run(kwrite, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'httpProxy', 'http://$host:$port']);
        await Process.run(kwrite, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'httpsProxy', 'http://$host:$port']);
        await Process.run(kwrite, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'socksProxy', 'socks5://$host:$port']);
        await Process.run(kwrite, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'NoProxyFor', allLinuxBypass.join(',')]);
        final qdbus = (await Process.run('which', ['qdbus6'])).exitCode == 0 ? 'qdbus6' : 'qdbus';
        await Process.run(qdbus, ['org.kde.kded6', '/kded', 'org.kde.kded6.reparseConfiguration', 'kioslaverc']);
        await Process.run(qdbus, ['org.kde.kded5', '/kded', 'org.kde.kded5.reparseConfiguration', 'kioslaverc']);
      } catch (_) {}

      // Inject into systemd user session environment so child terminals & sessions recognize proxy
      try {
        final bypassStr = allLinuxBypass.join(',');
        await Process.run('systemctl', [
          '--user',
          'import-environment',
          'http_proxy', 'https_proxy', 'all_proxy', 'no_proxy',
          'HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY', 'NO_PROXY'
        ], environment: {
          'http_proxy': 'http://$host:$port',
          'https_proxy': 'http://$host:$port',
          'all_proxy': 'socks5://$host:$port',
          'no_proxy': bypassStr,
          'HTTP_PROXY': 'http://$host:$port',
          'HTTPS_PROXY': 'http://$host:$port',
          'ALL_PROXY': 'socks5://$host:$port',
          'NO_PROXY': bypassStr,
        });
      } catch (_) {}
    }
  }

  static Future<void> cleanSystemProxy() async {
    if (Platform.isWindows) {
      try {
        await Process.run('reg', [
          'add',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings',
          '/v',
          'ProxyEnable',
          '/t',
          'REG_DWORD',
          '/d',
          '0',
          '/f'
        ]);
        _refreshWinINetSettings();
      } catch (_) {}
    } else if (Platform.isMacOS) {
      try {
        final services = await _getMacNetworkServices();
        for (final service in services) {
          await Process.run('networksetup', ['-setwebproxystate', service, 'off']);
          await Process.run('networksetup', ['-setsecurewebproxystate', service, 'off']);
          await Process.run('networksetup', ['-setsocksfirewallproxystate', service, 'off']);
        }
      } catch (_) {}
    } else if (Platform.isLinux) {
      try {
        await Process.run('gsettings', ['set', 'org.gnome.system.proxy', 'mode', 'none']);
      } catch (_) {}
      try {
        final kwrite = (await Process.run('which', ['kwriteconfig6'])).exitCode == 0 ? 'kwriteconfig6' : 'kwriteconfig5';
        await Process.run(kwrite, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'ProxyType', '0']);
        final qdbus = (await Process.run('which', ['qdbus6'])).exitCode == 0 ? 'qdbus6' : 'qdbus';
        await Process.run(qdbus, ['org.kde.kded6', '/kded', 'org.kde.kded6.reparseConfiguration', 'kioslaverc']);
        await Process.run(qdbus, ['org.kde.kded5', '/kded', 'org.kde.kded5.reparseConfiguration', 'kioslaverc']);
      } catch (_) {}
      try {
        await Process.run('systemctl', [
          '--user',
          'unset-environment',
          'http_proxy', 'https_proxy', 'all_proxy', 'no_proxy',
          'HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY', 'NO_PROXY'
        ]);
      } catch (_) {}
    }
  }

  /// Whether a stored proxy address such as `http://127.0.0.1:7890` ends in
  /// [port] and, when given, names [host]. Used to tell our own proxy settings
  /// from ones the user configured.
  @visibleForTesting
  static bool proxyUrlMatches(String url, String? host, int port) {
    final u = url.trim().replaceAll('"', '').replaceAll("'", '');
    if (!RegExp('[: ]$port/?\$').hasMatch(u)) return false;
    return host == null || host.isEmpty || u.contains(host);
  }

  static Future<bool> getSystemProxyEnable(dynamic options) async {
    String? expectedHost;
    int? expectedPort;
    try {
      if (options is Map) {
        expectedHost = options['host']?.toString();
        final p = options['port'];
        expectedPort = p is int ? p : int.tryParse(p?.toString() ?? '');
      } else if (options != null) {
        try {
          expectedHost = options.host?.toString();
        } catch (_) {}
        try {
          final p = options.port;
          expectedPort = p is int ? p : int.tryParse(p?.toString() ?? '');
        } catch (_) {}
      }
    } catch (_) {}

    if (Platform.isWindows) {
      try {
        final result = await Process.run('reg', [
          'query',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings',
          '/v',
          'ProxyEnable'
        ]);
        if (result.stdout != null && result.stdout.toString().contains('0x1')) {
          if (expectedPort != null) {
            final serverRes = await Process.run('reg', [
              'query',
              r'HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings',
              '/v',
              'ProxyServer'
            ]);
            final out = serverRes.stdout?.toString() ?? '';
            if (out.contains(':$expectedPort') &&
                (expectedHost == null ||
                    expectedHost.isEmpty ||
                    out.contains(expectedHost))) {
              return true;
            }
            return false;
          }
          return true;
        }
      } catch (_) {}
    } else if (Platform.isMacOS) {
      try {
        final services = await _getMacNetworkServices();
        for (final service in services) {
          final res = await Process.run('networksetup', ['-getwebproxy', service]);
          final out = res.stdout?.toString() ?? '';
          if (out.contains('Enabled: Yes')) {
            if (expectedPort != null && !out.contains('Port: $expectedPort')) {
              continue;
            }
            if (expectedHost != null &&
                expectedHost.isNotEmpty &&
                !out.contains('Server: $expectedHost')) {
              continue;
            }
            return true;
          }
        }
      } catch (_) {}
    } else if (Platform.isLinux) {
      try {
        final res = await Process.run('gsettings', ['get', 'org.gnome.system.proxy', 'mode']);
        if (res.stdout != null && res.stdout.toString().contains('manual')) {
          if (expectedPort != null) {
            final portRes = await Process.run('gsettings', ['get', 'org.gnome.system.proxy.http', 'port']);
            if (portRes.stdout?.toString().trim() != '$expectedPort') {
              return false;
            }
          }
          return true;
        }
      } catch (_) {}
      try {
        final kread = (await Process.run('which', ['kreadconfig6'])).exitCode == 0 ? 'kreadconfig6' : 'kreadconfig5';
        final res = await Process.run(kread, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'ProxyType']);
        if (res.stdout != null && res.stdout.toString().trim() == '1') {
          if (expectedPort == null) return true;
          final http = await Process.run(kread, ['--file', 'kioslaverc', '--group', 'Proxy Settings', '--key', 'httpProxy']);
          if (proxyUrlMatches(http.stdout?.toString() ?? '', expectedHost, expectedPort)) {
            return true;
          }
        }
      } catch (_) {}
      try {
        final envRes = await Process.run('systemctl', ['--user', 'show-environment']);
        final env = envRes.stdout?.toString() ?? '';
        for (final line in env.split('\n')) {
          final l = line.trim();
          if (!l.startsWith('http_proxy=') && !l.startsWith('HTTP_PROXY=')) {
            continue;
          }
          if (expectedPort == null ||
              proxyUrlMatches(l.substring(l.indexOf('=') + 1), expectedHost, expectedPort)) {
            return true;
          }
        }
      } catch (_) {}
    }
    return false;
  }

  static Future<List<String>> _getMacNetworkServices() async {
    List<String> services = [];
    try {
      final res = await Process.run('networksetup', ['-listallnetworkservices']);
      if (res.exitCode == 0 && res.stdout != null) {
        final lines = res.stdout.toString().split('\n');
        // Line 0 is a localized header ("An asterisk (*) denotes..."), so always skip it.
        for (int i = 1; i < lines.length; i++) {
          final line = lines[i].trim();
          if (line.isNotEmpty && !line.startsWith('*')) {
            services.add(line);
          }
        }
      }
    } catch (_) {}
    if (services.isEmpty) {
      services = ['Wi-Fi', 'Ethernet'];
    }
    return services;
  }

  static Future<String> clashiApiConnections(bool full) async {
    final port = _savedConfig?.control_port ?? 9090;
    final secret = _savedConfig?.secret ?? "";
    HttpClient? client;
    try {
      client = HttpClient()..connectionTimeout = const Duration(milliseconds: 600);
      final req = await client.getUrl(Uri.parse("http://127.0.0.1:$port/connections"));
      if (secret.isNotEmpty) {
        req.headers.set('Authorization', 'Bearer $secret');
      }
      final resp = await req.close();
      final body = await resp.transform(utf8.decoder).join();
      return body;
    } catch (_) {
      return "{}";
    } finally {
      client?.close(force: true);
    }
  }

  static Future<String> clashiApiTraffic() async {
    return jsonEncode({"up": _lastUp, "down": _lastDown});
  }

  static Future<void> autoStartCreate(
    dynamic name,
    dynamic exec, {
    dynamic processArgs,
    dynamic runElevated,
  }) async {
    final taskName = name.toString();
    final execPath = exec.toString();
    if (Platform.isWindows) {
      final argsStr = processArgs != null ? processArgs.toString().trim() : '';
      final cmd = argsStr.isNotEmpty ? '"$execPath" $argsStr' : '"$execPath"';
      if (runElevated == true) {
        try {
          await Process.run('reg', [
            'delete',
            r'HKCU\Software\Microsoft\Windows\CurrentVersion\Run',
            '/v',
            taskName,
            '/f',
          ]);
        } catch (_) {}
        try {
          final res = await Process.run('schtasks', [
            '/Create',
            '/TN',
            taskName,
            '/TR',
            cmd,
            '/SC',
            'ONLOGON',
            '/RL',
            'HIGHEST',
            '/F',
          ]);
          if (res.exitCode == 0) {
            return;
          }
        } catch (_) {}
      }
      try {
        await Process.run('schtasks', ['/Delete', '/TN', taskName, '/F']);
      } catch (_) {}
      try {
        await Process.run('reg', [
          'add',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Run',
          '/v',
          taskName,
          '/t',
          'REG_SZ',
          '/d',
          cmd,
          '/f',
        ]);
      } catch (_) {}
    }
  }

  static Future<void> autoStartDelete(String name) async {
    if (Platform.isWindows) {
      try {
        await Process.run('schtasks', ['/Delete', '/TN', name, '/F']);
      } catch (_) {}
      try {
        await Process.run('reg', [
          'delete',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Run',
          '/v',
          name,
          '/f',
        ]);
      } catch (_) {}
    }
  }

  static Future<bool> autoStartIsActive(String name) async {
    if (Platform.isWindows) {
      try {
        final taskRes = await Process.run('schtasks', ['/Query', '/TN', name]);
        if (taskRes.exitCode == 0 &&
            taskRes.stdout.toString().contains(name)) {
          return true;
        }
      } catch (_) {}
      try {
        final res = await Process.run('reg', [
          'query',
          r'HKCU\Software\Microsoft\Windows\CurrentVersion\Run',
          '/v',
          name,
        ]);
        return res.exitCode == 0 && res.stdout.toString().contains(name);
      } catch (_) {
        return false;
      }
    }
    return false;
  }

  static void onStateChanged(
      void Function(FlutterVpnServiceState, Map<String, String>) callback) {
    _listeners.add(callback);
  }
}
