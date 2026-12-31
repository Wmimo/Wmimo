// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:ffi' as ffi;

import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/download_utils.dart';
import 'package:wmimo/app/utils/file_utils.dart';
import 'package:wmimo/app/utils/http_utils.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/platform_utils.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart' as path;
import 'package:flutter_js/flutter_js.dart';
import 'package:wmimo/app/utils/emoji_utils.dart';
import 'package:wmimo/app/utils/stored_secret.dart';
import 'package:yaml/yaml.dart';

const int kRemarkMaxLength = 32;
const String kProfilePatchBuildinOverwrite = "profile_patch_buildin_overwrite";
const String kProfilePatchBuildinNoOverwrite =
    "profile_patch_buildin_no_overwrite";

enum ProfilePatchFileType {
  yaml(name: "yaml"),
  js(name: "js");

  const ProfilePatchFileType({required this.name});
  final String name;

  static List<String> getTypes() {
    return [yaml.name, js.name];
  }
}

class ProfilePatchSetting {
  ProfilePatchSetting({
    this.id = "",
    this.remark = "",
    this.updateInterval,
    this.update,
    this.updateFailed,
    this.url = "",
    this.type = ProfilePatchFileType.yaml,
    this.appendPatchBuildin = "",
  });
  String id = "";
  String remark = "";
  Duration? updateInterval;
  DateTime? update;
  DateTime? updateFailed;
  String url;
  ProfilePatchFileType type = ProfilePatchFileType.yaml;
  String appendPatchBuildin = "";

  Map<String, dynamic> toJson() => {
    'id': id,
    'remark': remark,
    'update_interval': updateInterval?.inSeconds,
    'update': update.toString(),
    'url': StoredSecret.encrypt(url),
    'type': type.name,
    'append_patch_buildin': appendPatchBuildin,
  };
  void fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return;
    }

    id = map['id'] ?? '';
    remark = map['remark'] ?? '';
    var updateIntervalTime = map['update_interval'];
    if (updateIntervalTime is int) {
      if (updateIntervalTime < 60) {
        updateIntervalTime = 24 * 3600;
      }
      updateInterval = Duration(seconds: updateIntervalTime);
    }
    final updateTime = map['update'];
    if (updateTime is String) {
      update = DateTime.tryParse(updateTime);
    }
    final rawUrl = map['url']?.toString() ?? '';
    url = StoredSecret.decrypt(rawUrl);
    if (rawUrl.isNotEmpty && !StoredSecret.isEncrypted(rawUrl)) {
      ProfilePatchManager.markPlaintextSecretFound();
    }
    type = ProfilePatchFileType.values.firstWhere(
      (e) => e.name == map['type'],
      orElse: () => ProfilePatchFileType.yaml,
    );
    appendPatchBuildin = map['append_patch_buildin'] ?? "";
    if (appendPatchBuildin != "" &&
        appendPatchBuildin != kProfilePatchBuildinNoOverwrite &&
        appendPatchBuildin != kProfilePatchBuildinOverwrite) {
      appendPatchBuildin = "";
    }
  }

  String getType() {
    if (id == kProfilePatchBuildinOverwrite ||
        id == kProfilePatchBuildinNoOverwrite) {
      return "Buildin";
    }

    if (url.isNotEmpty) {
      return "URL";
    }
    return "Local";
  }

  bool isRemote() {
    return url.isNotEmpty;
  }

  bool isBuildIn() {
    return id.isEmpty ||
        id == kProfilePatchBuildinOverwrite ||
        id == kProfilePatchBuildinNoOverwrite;
  }

  String getShowName(BuildContext context) {
    final tcontext = Translations.of(context);
    if (id.isEmpty || id == kProfilePatchBuildinOverwrite) {
      return tcontext.profilePatchMode.overwrite;
    }
    if (id == kProfilePatchBuildinNoOverwrite) {
      return tcontext.profilePatchMode.noOverwrite;
    }
    if (remark.trim().isNotEmpty) {
      return remark.trim();
    }
    if (url.isNotEmpty) {
      final uri = Uri.tryParse(url);
      if (uri != null) {
        if (uri.fragment.isNotEmpty) {
          try {
            return Uri.decodeComponent(uri.fragment);
          } catch (_) {}
        }
        if (uri.host.isNotEmpty) {
          return uri.host;
        }
      }
    }
    return id.replaceAll('.yaml', '').replaceAll('.js', '');
  }

  ProfilePatchSetting clone() {
    return ProfilePatchSetting(
      id: id,
      remark: remark,
      updateInterval: updateInterval,
      update: update,
      updateFailed: updateFailed,
      url: url,
      type: type,
      appendPatchBuildin: appendPatchBuildin,
    );
  }
}

class ProfilePatchConfig {
  String _currentId = "";
  List<ProfilePatchSetting> profiles = [];
  Set<String> enabledGlobalScripts = {};

  Map<String, dynamic> toJson() => {
    'current_id': _currentId,
    'profile_patchs': profiles,
    'enabled_global_scripts': enabledGlobalScripts.toList(),
  };

  void fromJson(Map<String, dynamic>? map) {
    profiles.clear();
    enabledGlobalScripts.clear();
    if (map == null) {
      return;
    }
    _currentId = map['current_id'] ?? '';
    final p = map['profile_patchs'];
    if (p is List) {
      for (var value in p) {
        ProfilePatchSetting ps = ProfilePatchSetting();
        ps.fromJson(value);
        profiles.add(ps);
      }
    }
    final eg = map['enabled_global_scripts'];
    if (eg is List) {
      for (var value in eg) {
        if (value is String && value.isNotEmpty) {
          enabledGlobalScripts.add(value);
        }
      }
    }
  }
}

class ProfilePatchManager {
  static const String yamlExtension = "yaml";
  static const String urlComment = StoredSecret.urlComment;
  static bool _plaintextSecretFound = false;

  static void markPlaintextSecretFound() {
    _plaintextSecretFound = true;
  }

  static final ProfilePatchConfig _config = ProfilePatchConfig();

  static final List<void Function(String)> onEventCurrentChanged = [];
  static final List<void Function(String)> onEventAdd = [];
  static final List<void Function(String)> onEventRemove = [];
  static final List<void Function(String, bool)> onEventUpdate = [];
  static final Set<String> updating = {};
  static Timer? _timerChecker;
  static bool _saving = false;
  static bool _hasPendingSave = false;

  static Future<void> init() async {
    await load();
    if (PlatformUtils.isPC()) {
      _timerChecker = Timer.periodic(const Duration(minutes: 30), (timer) {
        updateByTicker();
      });
    }
  }

  static Future<void> uninit() async {
    _timerChecker?.cancel();
    _timerChecker = null;
  }

  static List<String> appendRulesApplePush() {
    return [
      "DOMAIN-SUFFIX,push.apple.com,{PROXY}",
      "DOMAIN-SUFFIX,akadns.net,{PROXY}",
      "DOMAIN-KEYWORD,apple.com.edgekey.net,{PROXY}",
      "IP-CIDR,17.249.0.0/16,{PROXY},no-resolve",
      "IP-CIDR,17.252.0.0/16,{PROXY},no-resolve",
      "IP-CIDR,17.57.144.0/22,{PROXY},no-resolve",
      "IP-CIDR,17.188.128.0/18,{PROXY},no-resolve",
      "IP-CIDR,17.188.20.0/23,{PROXY},no-resolve",
      "IP-CIDR6,2620:149:a44::/48,{PROXY},no-resolve",
      "IP-CIDR6,2403:300:a42::/48,{PROXY},no-resolve",
      "IP-CIDR6,2403:300:a51::/48,{PROXY},no-resolve",
      "IP-CIDR6,2a01:b740:a42::/48,{PROXY},no-resolve",
    ];
  }

  static Future<void> reload() async {
    final dir = await PathUtils.profilePatchsDir();
    List<String> ids = [];
    List<String> idsToDelete = [];
    for (var profile in _config.profiles) {
      ids.add(profile.id);
    }
    _config._currentId = kProfilePatchBuildinOverwrite;
    _config.profiles = [];
    _config.enabledGlobalScripts.clear();
    await load();
    for (var id in ids) {
      int index = _config.profiles.indexWhere((value) {
        return value.id == id;
      });
      if (index < 0) {
        idsToDelete.add(id);
      }
    }
    for (var id in idsToDelete) {
      final filePath = path.join(dir, id);
      await FileUtils.deletePath(filePath);
    }
  }

  static Future<void> save() async {
    if (_saving) {
      _hasPendingSave = true;
      return;
    }
    _saving = true;
    try {
      do {
        _hasPendingSave = false;
        String filePath = await PathUtils.profilePatchsConfigFilePath();
        const JsonEncoder encoder = JsonEncoder.withIndent('  ');
        String content = encoder.convert(_config);
        try {
          final tmpPath = "$filePath.tmp";
          await File(tmpPath).writeAsString(content, flush: true);
          try {
            await File(tmpPath).rename(filePath);
          } catch (_) {
            await File(filePath).writeAsString(content, flush: true);
            await FileUtils.deletePath(tmpPath);
          }
        } catch (err) {
          Log.w("ProfilePatchManager.save exception ${err.toString()} ");
        }
      } while (_hasPendingSave);
    } finally {
      _saving = false;
    }
  }

  static Future<void> load() async {
    String dir = await PathUtils.profilePatchsDir();
    String filePath = await PathUtils.profilePatchsConfigFilePath();
    var file = File(filePath);
    bool exists = await file.exists();
    if (exists) {
      try {
        String content = await file.readAsString();
        if (content.isNotEmpty) {
          var config = jsonDecode(content);
          _config.fromJson(config);
          for (int i = 0; i < _config.profiles.length; ++i) {
            final filePath = path.join(dir, _config.profiles[i].id);
            try {
              if (!await File(filePath).exists()) {
                _config.profiles.removeAt(i);
                --i;
              }
            } catch (err) {
              _config.profiles.removeAt(i);
              --i;
            }
          }
        }
      } catch (err) {
        Log.w("ProfilePatchManager.load exception ${err.toString()} ");
      }
    } else {
      await save();
    }
    Set<String> existProfiles = {};

    var files = FileUtils.recursionFile(
      dir,
      extensionFilter: {".yaml", ".yml", ".js"},
    );
    for (var file in files) {
      existProfiles.add(path.basename(file));
    }
    for (int i = 0; i < _config.profiles.length; ++i) {
      if (!existProfiles.contains(_config.profiles[i].id)) {
        _config.profiles.removeAt(i);
        --i;
      }
    }
    for (var existValue in existProfiles) {
      int index = _config.profiles.indexWhere((value) {
        return value.id == existValue;
      });
      if (index < 0) {
        _config.profiles.add(
          ProfilePatchSetting(
            id: existValue,
            remark: existValue,
            type: path.extension(existValue) == ".js"
                ? ProfilePatchFileType.js
                : ProfilePatchFileType.yaml,
          ),
        );
      }
    }

    if (_config._currentId.isNotEmpty &&
        _config._currentId != kProfilePatchBuildinOverwrite &&
        _config._currentId != kProfilePatchBuildinNoOverwrite) {
      int index = _config.profiles.indexWhere((value) {
        return value.id == _config._currentId;
      });

      if (index < 0) {
        _config._currentId = kProfilePatchBuildinOverwrite;
      }
    }

    if (_plaintextSecretFound) {
      _plaintextSecretFound = false;
      await save();
      for (final profile in _config.profiles) {
        if (profile.url.isEmpty) {
          continue;
        }
        await StoredSecret.rewriteUrlCommentFile(
          path.join(dir, profile.id),
          profile.url,
        );
      }
    }
  }

  static ProfilePatchSetting getBuildinOverwrite() {
    return ProfilePatchSetting(
      id: kProfilePatchBuildinOverwrite,
      type: ProfilePatchFileType.yaml,
    );
  }

  static ProfilePatchSetting getBuildinNoOverwrite() {
    return ProfilePatchSetting(
      id: kProfilePatchBuildinNoOverwrite,
      type: ProfilePatchFileType.yaml,
    );
  }

  static ProfilePatchSetting getCurrent() {
    if (_config._currentId.isEmpty ||
        _config._currentId == kProfilePatchBuildinOverwrite) {
      return ProfilePatchSetting(
        id: kProfilePatchBuildinOverwrite,
        remark: "",
        type: ProfilePatchFileType.yaml,
      );
    }
    if (_config._currentId == kProfilePatchBuildinNoOverwrite) {
      return ProfilePatchSetting(
        id: kProfilePatchBuildinNoOverwrite,
        remark: "",
        type: ProfilePatchFileType.yaml,
      );
    }
    int index = _config.profiles.indexWhere((value) {
      return value.id == _config._currentId;
    });
    if (index < 0) {
      return ProfilePatchSetting(
        id: kProfilePatchBuildinOverwrite,
        remark: "",
        type: ProfilePatchFileType.yaml,
      );
    }
    return _config.profiles[index];
  }

  static Future<ReturnResultError?> prepare(ProfilePatchSetting profile) async {
    String dir = await PathUtils.profilePatchsDir();
    final filePath = path.join(dir, profile.id);
    try {
      if (!await File(filePath).exists()) {
        if (profile.isRemote()) {
          return await update(profile.id);
        }
        return ReturnResultError("file not exist: $filePath");
      }
      return await validFileContentFormat(filePath);
    } catch (err) {
      return ReturnResultError(err.toString());
    }
  }

  static void setCurrent(String id) {
    if (_config._currentId == id) {
      return;
    }
    if (kProfilePatchBuildinOverwrite == id ||
        kProfilePatchBuildinNoOverwrite == id) {
      _config._currentId = id;
      for (var event in onEventCurrentChanged) {
        event(id);
      }
      return;
    }
    int index = _config.profiles.indexWhere((value) {
      return value.id == id;
    });
    if (index < 0) {
      return;
    }
    _config._currentId = id;
    for (var event in onEventCurrentChanged) {
      event(id);
    }
  }

  static List<ProfilePatchSetting> getProfiles() {
    return _config.profiles;
  }

  static ProfilePatchSetting getProfilePatch(String id) {
    if (id == kProfilePatchBuildinOverwrite) {
      return ProfilePatchSetting(
        id: kProfilePatchBuildinOverwrite,
        remark: "",
        type: ProfilePatchFileType.yaml,
      );
    }
    if (id == kProfilePatchBuildinNoOverwrite) {
      return ProfilePatchSetting(
        id: kProfilePatchBuildinNoOverwrite,
        remark: "",
        type: ProfilePatchFileType.yaml,
      );
    }

    int index = _config.profiles.indexWhere((value) {
      return value.id == id;
    });
    if (index < 0) {
      return getCurrent();
    }
    return _config.profiles[index];
  }

  static bool existProfilePatch(String id) {
    if (id == kProfilePatchBuildinOverwrite) {
      return true;
    }
    if (id == kProfilePatchBuildinNoOverwrite) {
      return true;
    }

    int index = _config.profiles.indexWhere((value) {
      return value.id == id;
    });
    if (index < 0) {
      return false;
    }
    return true;
  }

  static List<ProfilePatchSetting> getProfilePatchs() {
    return _config.profiles;
  }

  static Future<ReturnResultError?> addLocal(
    String filePath, {
    String remark = "",
    ProfilePatchFileType type = ProfilePatchFileType.yaml,
  }) async {
    final id = type == ProfilePatchFileType.yaml
        ? "${filePath.hashCode}.yaml"
        : "${filePath.hashCode}.js";
    final savePath = path.join(await PathUtils.profilePatchsDir(), id);
    final file = File(filePath);
    if (!await file.exists()) {
      return ReturnResultError("file not exist: $filePath");
    }

    if (remark.trim().isEmpty) {
      remark = path.basenameWithoutExtension(filePath);
      if (remark.trim().isEmpty) {
        final now = DateTime.now();
        remark =
            "Patch-${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}";
      }
    }
    if (remark.length > kRemarkMaxLength) {
      remark = remark.substring(0, kRemarkMaxLength);
    }

    try {
      await file.copy(savePath);
      int index = _config.profiles.indexWhere((value) {
        return value.id == id;
      });
      if (index < 0) {
        _config.profiles.add(
          ProfilePatchSetting(id: id, remark: remark, type: type),
        );
      } else {
        _config.profiles[index] = ProfilePatchSetting(
          id: id,
          remark: remark,
          type: type,
        );
      }

      for (var event in onEventAdd) {
        event(id);
      }

      await save();
      return null;
    } catch (err) {
      return ReturnResultError("addLocalProfile exception: ${err.toString()}");
    }
  }

  static Future<ReturnResultError?> validFileContentFormat(
    String filepath,
  ) async {
    String? content = await FileUtils.readAsStringWithMaxLength(filepath, 100);
    if (content != null) {
      content = content.trimLeft();
      final filename = path.basename(filepath);
      if (content.startsWith("<!DOCTYPE html>") ||
          content.startsWith("<html")) {
        return ReturnResultError(
          "$filename:invalid content format:\n\n$content",
        );
      }
    }
    return null;
  }

  static Future<ReturnResult<String>> addRemote(
    String url, {
    String remark = "",
    ProfilePatchFileType type = ProfilePatchFileType.yaml,
  }) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      return ReturnResult(error: ReturnResultError("invalid url"));
    }
    final id = type == ProfilePatchFileType.yaml
        ? "${url.hashCode}.yaml"
        : "${url.hashCode}.js";
    final savePath = path.join(await PathUtils.profilePatchsDir(), id);
    final userAgent = SettingManager.getConfig().userAgent();
    List<int?> ports = await VPNService.getPortsByPrefer(true);
    late ReturnResult<HttpHeaders> result;
    for (var port in ports) {
      result = await DownloadUtils.downloadWithPort(
        uri,
        savePath,
        userAgent,
        false,
        port,
        timeout: const Duration(seconds: 30),
      );
      if (result.error == null) {
        break;
      }
    }
    if (result.error != null) {
      return ReturnResult(error: result.error);
    }
    final err = await validFileContentFormat(savePath);
    if (err != null) {
      FileUtils.deletePath(savePath);
      return ReturnResult(error: err);
    }
    if (type == ProfilePatchFileType.yaml) {
      await FileUtils.append(savePath, "\n${StoredSecret.encodeUrlComment(url)}\n");
    }

    if (remark.trim().isEmpty) {
      if (uri.fragment.isNotEmpty) {
        try {
          remark = Uri.decodeComponent(uri.fragment).trim();
        } catch (_) {
          remark = uri.fragment.trim();
        }
      }
    }
    if (remark.trim().isEmpty) {
      for (var key in ["name", "title", "remark", "tag"]) {
        final val = uri.queryParameters[key];
        if (val != null && val.trim().isNotEmpty) {
          try {
            remark = Uri.decodeComponent(val.trim());
            break;
          } catch (_) {}
        }
      }
    }
    if (remark.trim().isEmpty) {
      final result = await HttpUtils.httpGetTitle(url, userAgent);
      if (result.data != null &&
          result.data!.isNotEmpty &&
          result.data!.length <= kRemarkMaxLength) {
        remark = result.data!;
      } else {
        remark = uri.host;
      }
    }
    if (remark.length > kRemarkMaxLength) {
      remark = remark.substring(0, kRemarkMaxLength);
    }

    int index = _config.profiles.indexWhere((value) {
      return value.id == id;
    });
    final profile = ProfilePatchSetting(
      id: id,
      remark: remark,
      updateInterval: const Duration(days: 1),
      update: DateTime.now(),
      url: url,
      type: type,
    );

    if (index < 0) {
      _config.profiles.add(profile);
    } else {
      _config.profiles[index] = profile;
    }

    for (var event in onEventAdd) {
      event(id);
    }

    if (_config._currentId.isEmpty) {
      setCurrent(id);
    }

    await save();
    return ReturnResult(data: id);
  }

  static Future<void> updateAll() async {
    for (var profile in _config.profiles) {
      update(profile.id);
    }
  }

  static Future<ReturnResultError?> update(String id) async {
    if (updating.contains(id)) {
      return null;
    }
    int index = _config.profiles.indexWhere((value) {
      return value.id == id;
    });
    if (index < 0) {
      return null;
    }
    ProfilePatchSetting profile = _config.profiles[index];
    if (!profile.isRemote()) {
      return null;
    }
    final uri = Uri.tryParse(profile.url);
    if (uri == null) {
      return null;
    }
    updating.add(id);
    Future.delayed(const Duration(milliseconds: 10), () async {
      for (var event in onEventUpdate) {
        event(id, false);
      }
    });

    final userAgent = SettingManager.getConfig().userAgent();
    final savePath = path.join(await PathUtils.profilePatchsDir(), id);
    final savePathTmp = "$savePath.tmp";
    List<int?> ports = await VPNService.getPortsByPrefer(true);
    late ReturnResult<HttpHeaders> result;
    for (var port in ports) {
      result = await DownloadUtils.downloadWithPort(
        uri,
        savePathTmp,
        userAgent,
        false,
        port,
        timeout: const Duration(seconds: 30),
      );
      if (result.error == null) {
        break;
      }
    }
    if (result.error == null) {
      profile.update = DateTime.now();
      profile.updateFailed = null;
      if (profile.type == ProfilePatchFileType.yaml) {
        final err = await validFileContentFormat(savePathTmp);
        if (err != null) {
          profile.updateFailed = DateTime.now();
          updating.remove(id);
          await FileUtils.deletePath(savePathTmp);

          Future.delayed(const Duration(milliseconds: 10), () async {
            for (var event in onEventUpdate) {
              event(id, true);
            }
          });
          return err;
        }
      }

      String renameError = "";
      for (var i = 0; i < 3; ++i) {
        try {
          await File(savePathTmp).rename(savePath);
          renameError = "";
          break;
        } catch (err) {
          renameError = err.toString();
          await Future.delayed(const Duration(seconds: 1));
        }
      }
      if (renameError.isNotEmpty) {
        profile.updateFailed = DateTime.now();
        updating.remove(id);
        await FileUtils.deletePath(savePathTmp);

        Future.delayed(const Duration(milliseconds: 10), () async {
          for (var event in onEventUpdate) {
            event(id, true);
          }
        });
        return ReturnResultError(
          "Rename file from [$savePathTmp] to [$savePath] failed: $renameError",
        );
      }
      if (profile.type == ProfilePatchFileType.yaml) {
        await FileUtils.append(
          savePath,
          "\n${StoredSecret.encodeUrlComment(profile.url)}\n",
        );
      }
      if (profile.remark.isEmpty) {
        final result = await HttpUtils.httpGetTitle(profile.url, userAgent);
        if (result.data == null || result.data!.length > 32) {
          profile.remark = uri.host;
        } else {
          profile.remark = result.data!;
        }
      }
    } else {
      profile.updateFailed = DateTime.now();
    }
    await save();
    updating.remove(id);
    Future.delayed(const Duration(milliseconds: 10), () async {
      for (var event in onEventUpdate) {
        event(id, true);
      }
    });
    return result.error;
  }

  static Future<void> updateByTicker() async {
    DateTime now = DateTime.now();
    for (var profile in _config.profiles) {
      if (!profile.isRemote() || profile.updateInterval == null) {
        continue;
      }
      if (profile.update == null ||
          now.difference(profile.update!).inSeconds >=
              profile.updateInterval!.inSeconds) {
        if (profile.updateFailed == null ||
            now.difference(profile.updateFailed!).inSeconds >=
                profile.updateInterval!.inSeconds) {
          update(profile.id);
        }
      }
    }
  }

  static Future<void> remove(String id) async {
    for (int i = 0; i < _config.profiles.length; ++i) {
      if (id == _config.profiles[i].id) {
        _config.profiles.removeAt(i);
        --i;
      }
    }

    _config.enabledGlobalScripts.remove(id);

    for (var event in onEventRemove) {
      event(id);
    }
    if (_config._currentId == id) {
      _config._currentId = _config.profiles.isEmpty
          ? kProfilePatchBuildinOverwrite
          : _config.profiles.first.id;

      for (var event in onEventCurrentChanged) {
        event(_config._currentId);
      }
    }

    final filePath = path.join(await PathUtils.profilePatchsDir(), id);
    await FileUtils.deletePath(filePath);
    await save();
  }

  static Future<void> removeAllProfile() async {
    var dir = await PathUtils.profilePatchsDir();
    for (var profile in _config.profiles) {
      final filePath = path.join(dir, profile.id);
      await FileUtils.deletePath(filePath);
    }
    _config.profiles.clear();
    _config.enabledGlobalScripts.clear();
    _config._currentId = "";
    for (var event in onEventCurrentChanged) {
      event(_config._currentId);
    }
    await save();
  }

  static Future<String> getProfilePatchPath(String id) async {
    if (id.isEmpty) {
      id = _config._currentId;
    }
    if (id == kProfilePatchBuildinOverwrite ||
        id == kProfilePatchBuildinNoOverwrite) {
      return "";
    }
    int index = _config.profiles.indexWhere((value) {
      return value.id == id;
    });
    if (index < 0) {
      return "";
    }

    final filePath = path.join(await PathUtils.profilePatchsDir(), id);
    return filePath;
  }

  /// Validates user-edited YAML or JS patch content before saving.
  /// Returns `null` when valid, or a human-readable error description when invalid.
  static String? validatePatchContent(
    ProfilePatchFileType type,
    String content,
  ) {
    final trimmed = content.trim();
    if (type == ProfilePatchFileType.yaml) {
      if (trimmed.isEmpty) {
        return null;
      }
      try {
        final parsed = loadYaml(trimmed);
        if (parsed != null && parsed is! YamlMap && parsed is! Map) {
          return "YAML patch root must be a key-value mapping (object), got ${parsed.runtimeType}.";
        }
        return null;
      } catch (e) {
        return "Invalid YAML syntax: $e";
      }
    } else {
      if (trimmed.isEmpty) {
        return "JavaScript patch cannot be empty (expected a main(config, profileName) function).";
      }
      final hasMain = RegExp(
        r'\bfunction\s+main\s*\(|\b(?:const|let|var)\s+main\s*=|\bmain\s*=\s*(?:async\s*)?\(',
      ).hasMatch(trimmed);
      if (!hasMain) {
        return "JavaScript patch must define a `main(config, profileName)` function.";
      }
      return null;
    }
  }

  static const String defaultJsScriptTemplate = '''// Clash / Mihomo 脚本覆写模板
// 入口函数：main(config, profileName)
// 返回修改后的 config 对象（或 YAML 字符串）

function main(config, profileName) {
  // 示例 1：在最前面追加自定义分流规则
  // const extraRules = [
  //   "DOMAIN-SUFFIX,example.com,DIRECT",
  // ];
  // config.rules = [...extraRules, ...(config.rules || [])];

  // 示例 2：修改 DNS 或代理组配置
  // if (config.dns) {
  //   config.dns.ipv6 = false;
  // }

  return config;
}
''';

  static const String _sampleTestYaml = '''mixed-port: 7890
mode: rule
proxies:
  - name: "Sample-Node"
    type: ss
    server: example.com
    port: 443
    cipher: aes-128-gcm
    password: demo
proxy-groups:
  - name: "PROXY"
    type: select
    proxies:
      - "Sample-Node"
      - DIRECT
rules:
  - MATCH,PROXY
''';

  static bool isGlobalScriptEnabled(String id) {
    return _config.enabledGlobalScripts.contains(id);
  }

  static Future<void> setGlobalScriptEnabled(String id, bool enabled) async {
    final exists = _config.profiles.any(
      (p) => p.id == id && p.type == ProfilePatchFileType.js,
    );
    if (!exists) {
      _config.enabledGlobalScripts.remove(id);
      return;
    }
    if (enabled) {
      _config.enabledGlobalScripts.add(id);
    } else {
      _config.enabledGlobalScripts.remove(id);
    }
    for (var event in onEventCurrentChanged) {
      event(_config._currentId);
    }
    await save();
  }

  /// Returns globally enabled JS script IDs in list order (drag-to-reorder).
  static List<String> getEnabledGlobalScriptIds() {
    if (_config.enabledGlobalScripts.isEmpty) {
      return const [];
    }
    final ordered = <String>[];
    for (final p in _config.profiles) {
      if (p.type == ProfilePatchFileType.js &&
          _config.enabledGlobalScripts.contains(p.id)) {
        ordered.add(p.id);
      }
    }
    return ordered;
  }

  /// Auto-detects whether a patch file/URL/content is a JavaScript script.
  static ProfilePatchFileType detectPatchType({
    String? fileNameOrUrl,
    String? content,
  }) {
    if (fileNameOrUrl != null && fileNameOrUrl.trim().isNotEmpty) {
      final raw = fileNameOrUrl.trim();
      final uri = Uri.tryParse(raw);
      final targetPath = (uri != null && uri.path.isNotEmpty ? uri.path : raw)
          .toLowerCase();
      if (targetPath.endsWith('.js') ||
          targetPath.endsWith('.mjs') ||
          targetPath.endsWith('.cjs')) {
        return ProfilePatchFileType.js;
      }
      if (targetPath.endsWith('.yaml') || targetPath.endsWith('.yml')) {
        return ProfilePatchFileType.yaml;
      }
    }
    final sample = (content ?? fileNameOrUrl ?? '').trim();
    if (sample.isNotEmpty) {
      final hasJsMain = RegExp(
        r'\bfunction\s+main\s*\(|\b(?:const|let|var)\s+main\s*=|\bmain\s*=\s*(?:async\s*)?\(',
      ).hasMatch(sample);
      if (hasJsMain) {
        return ProfilePatchFileType.js;
      }
    }
    return ProfilePatchFileType.yaml;
  }

  /// Creates a new local JavaScript script patch file from template or content.
  static Future<ReturnResult<String>> createLocalScript({
    String remark = "",
    String? content,
  }) async {
    final now = DateTime.now();
    final id = "script_${now.microsecondsSinceEpoch}.js";
    final savePath = path.join(await PathUtils.profilePatchsDir(), id);
    String finalRemark = remark.trim();
    if (finalRemark.isEmpty) {
      finalRemark =
          "Script-${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}";
    }
    if (finalRemark.length > kRemarkMaxLength) {
      finalRemark = finalRemark.substring(0, kRemarkMaxLength);
    }
    try {
      await File(savePath).writeAsString(
        content ?? defaultJsScriptTemplate,
        flush: true,
      );
      _config.profiles.add(
        ProfilePatchSetting(
          id: id,
          remark: finalRemark,
          type: ProfilePatchFileType.js,
        ),
      );
      for (var event in onEventAdd) {
        event(id);
      }
      await save();
      return ReturnResult(data: id);
    } catch (err) {
      return ReturnResult(
        error: ReturnResultError("createLocalScript exception: $err"),
      );
    }
  }

  /// Dry-runs a JavaScript script against [corePath] (or a built-in sample
  /// config when [corePath] is missing/null) and returns the resulting YAML.
  static Future<ReturnResult<String>> testScriptContent(
    String scriptContent, {
    String? corePath,
    String profileName = 'Sample',
  }) async {
    final validationErr = validatePatchContent(
      ProfilePatchFileType.js,
      scriptContent,
    );
    if (validationErr != null) {
      return ReturnResult(error: ReturnResultError(validationErr));
    }
    String coreYaml = _sampleTestYaml;
    if (corePath != null && corePath.isNotEmpty) {
      final file = File(corePath);
      if (await file.exists()) {
        final content = await file.readAsString();
        if (content.trim().isNotEmpty) {
          coreYaml = content;
        }
      }
    }
    try {
      final output = await _evaluateScriptContent(
        scriptContent: scriptContent,
        coreYamlContent: coreYaml,
        profileName: profileName,
        label: 'Test',
      );
      if (output == null) {
        return ReturnResult(
          error: ReturnResultError(
            "Script returned null or an unsupported value (expected config object or YAML string).",
          ),
        );
      }
      return ReturnResult(data: output);
    } catch (e) {
      return ReturnResult(error: ReturnResultError(e.toString()));
    }
  }

  static Future<String?> _evaluateScriptContent({
    required String scriptContent,
    required String coreYamlContent,
    required String profileName,
    required String label,
  }) async {
    return _evaluateScriptChain(
      scripts: [(label: label, content: scriptContent)],
      coreYamlContent: coreYamlContent,
      profileName: profileName,
    );
  }

  /// Evaluates one or more JS scripts in a single shared [JavascriptRuntime],
  /// parsing YAML -> JSON once and serializing back to YAML once.
  /// Each script executes inside its own function scope so helper functions and
  /// `main(...)` declarations never collide across chained scripts.
  static Future<String?> _evaluateScriptChain({
    required List<({String label, String content})> scripts,
    required String coreYamlContent,
    required String profileName,
  }) async {
    if (scripts.isEmpty) {
      return null;
    }
    JavascriptRuntime? flutterJs;
    String currentLabel = scripts.first.label;
    try {
      final initialJson = await Isolate.run<String?>(() {
        final result = EmojiUtils.unemojify(coreYamlContent);
        final doc = loadYaml(result.item1);
        if (doc == null) {
          return null;
        }
        var encoded = json.encode(doc);
        if (result.item2) {
          encoded = EmojiUtils.emojify(encoded);
        }
        return encoded;
      });
      if (initialJson == null) {
        Log.w("evaluate $currentLabel loadYaml failed");
        return null;
      }

      flutterJs = getJavascriptRuntime();
      final initRes = flutterJs.evaluate('var __wmimo_cfg = $initialJson;');
      if (initRes.isError) {
        throw initRes.stringResult;
      }

      final profileNameArg = json.encode(profileName);
      JsEvalResult? lastRes;
      for (int i = 0; i < scripts.length; i++) {
        final script = scripts[i];
        currentLabel = script.label;
        final isLast = i == scripts.length - 1;
        final wrapped = isLast
            ? '''
(function(__cfg, __name) {
${script.content}
if (typeof main !== 'function') {
  throw new Error('main(config, profileName) is not defined');
}
return main(__cfg, __name);
})(__wmimo_cfg, $profileNameArg)
'''
            : '''
(function(__cfg, __name) {
${script.content}
if (typeof main !== 'function') {
  throw new Error('main(config, profileName) is not defined');
}
var __out = main(__cfg, __name);
if (__out === null || __out === undefined) {
  throw new Error('main(config, profileName) returned null/undefined');
}
__wmimo_cfg = __out;
return typeof __out === 'string' ? __out : '';
})(__wmimo_cfg, $profileNameArg)
''';
        final res = await flutterJs.evaluateAsync(wrapped);
        if (res.isError) {
          throw res.stringResult;
        }
        if (!isLast && res.rawResult is String) {
          final str = res.rawResult as String;
          if (str.isNotEmpty) {
            Log.w(
              "evaluate [$currentLabel] returned raw YAML string; skipping remaining ${scripts.length - i - 1} script(s)",
            );
            return str;
          }
        }
        lastRes = res;
      }

      if (lastRes == null || lastRes.rawResult == null) {
        Log.w("evaluate $currentLabel rawResult is null");
        return null;
      }

      if (lastRes.rawResult is String) {
        return lastRes.rawResult;
      } else if (lastRes.rawResult is Map) {
        final rawMap = lastRes.rawResult as Map;
        return await Isolate.run(() => _serializeYamlDocument(rawMap));
      } else if (lastRes.rawResult is ffi.Pointer) {
        final data = flutterJs.convertValue<Map<String, dynamic>>(lastRes);
        if (data == null) {
          Log.w("evaluate $currentLabel convertValue returned null");
          return null;
        }
        return await Isolate.run(() => _serializeYamlDocument(data));
      } else {
        Log.w(
          "evaluate $currentLabel rawResult type unsupport: ${lastRes.rawResult.runtimeType}",
        );
        return null;
      }
    } catch (e) {
      throw 'evaluate [$currentLabel] exception: ${e.toString()}';
    } finally {
      try {
        flutterJs?.dispose();
      } catch (_) {}
    }
  }

  /// Evaluates enabled global JS scripts (in list order) and the optional
  /// profile-selected JS patch [id], chaining outputs sequentially.
  static Future<String> getProfilePatchScriptPath(
    String corePath,
    String id, {
    String profileName = '',
    bool includeGlobalScripts = true,
    bool fallbackToCurrent = true,
  }) async {
    final chain = <ProfilePatchSetting>[];
    final seen = <String>{};

    if (includeGlobalScripts) {
      for (final globalId in getEnabledGlobalScriptIds()) {
        final idx = _config.profiles.indexWhere((p) => p.id == globalId);
        if (idx >= 0 && seen.add(globalId)) {
          chain.add(_config.profiles[idx]);
        }
      }
    }

    String targetId = id;
    if (targetId.isEmpty && fallbackToCurrent) {
      targetId = _config._currentId;
    }
    if (targetId.isNotEmpty &&
        targetId != kProfilePatchBuildinOverwrite &&
        targetId != kProfilePatchBuildinNoOverwrite) {
      final index = _config.profiles.indexWhere((value) => value.id == targetId);
      if (index >= 0 &&
          _config.profiles[index].type == ProfilePatchFileType.js &&
          seen.add(targetId)) {
        chain.add(_config.profiles[index]);
      }
    }

    if (chain.isEmpty) {
      return corePath;
    }

    final fileCore = File(corePath);
    if (!await fileCore.exists()) {
      return corePath;
    }
    String currentYaml = await fileCore.readAsString();
    if (currentYaml.isEmpty) {
      Log.w("evaluate chain filecontent($corePath) is empty");
      return corePath;
    }

    final patchDir = await PathUtils.profilePatchsDir();
    final scripts = <({String label, String content})>[];
    for (final patch in chain) {
      final fileScriptPath = path.join(patchDir, patch.id);
      final fileScript = File(fileScriptPath);
      if (!await fileScript.exists()) {
        Log.w("evaluate ${patch.remark} filecontent($fileScriptPath) not exists");
        continue;
      }
      final fileScriptContent = await fileScript.readAsString();
      if (fileScriptContent.trim().isEmpty) {
        Log.w("evaluate ${patch.remark} filecontent($fileScriptPath) is empty");
        continue;
      }
      scripts.add((label: patch.remark, content: fileScriptContent));
    }

    if (scripts.isEmpty) {
      return corePath;
    }

    final resultYaml = await _evaluateScriptChain(
      scripts: scripts,
      coreYamlContent: currentYaml,
      profileName: profileName,
    );
    if (resultYaml == null || resultYaml.isEmpty) {
      return corePath;
    }

    String newCorePath = await PathUtils.serviceCorePatchPath();
    final tmpPath = "$newCorePath.tmp";
    await File(tmpPath).writeAsString(resultYaml, flush: true);
    try {
      await File(tmpPath).rename(newCorePath);
    } catch (_) {
      await File(newCorePath).writeAsString(resultYaml, flush: true);
      await FileUtils.deletePath(tmpPath);
    }
    return newCorePath;
  }

  static void reorder(int oldIndex, int newIndex) {
    if (_config.profiles.isEmpty ||
        oldIndex < 0 ||
        oldIndex >= _config.profiles.length ||
        newIndex < 0) {
      return;
    }
    final targetIndex = newIndex >= _config.profiles.length
        ? _config.profiles.length - 1
        : newIndex;
    if (oldIndex == targetIndex) {
      return;
    }
    var item = _config.profiles.removeAt(oldIndex);
    _config.profiles.insert(targetIndex, item);
  }

  static void reset() {
    _config._currentId = "";
  }
}

final RegExp _safeYamlKeyRe = RegExp(r'^[A-Za-z0-9_.-]+$');
final RegExp _safeYamlScalarRe = RegExp(r'^[A-Za-z_][A-Za-z0-9._/,+-]*$');
const Set<String> _yamlReservedScalars = {
  'true',
  'false',
  'null',
  'yes',
  'no',
  'on',
  'off',
};

String _quoteYamlString(String value) {
  final escaped = value
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\r', '\\r')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
  return '"$escaped"';
}

String _formatYamlKey(Object? key) {
  final s = key?.toString() ?? '';
  return _safeYamlKeyRe.hasMatch(s) && !_yamlReservedScalars.contains(s.toLowerCase())
      ? s
      : _quoteYamlString(s);
}

String _formatYamlValue(Object? value) {
  if (value == null) return 'null';
  if (value is bool || value is num) return value.toString();
  final s = value.toString();
  if (_safeYamlScalarRe.hasMatch(s) &&
      !_yamlReservedScalars.contains(s.toLowerCase())) {
    return s;
  }
  return _quoteYamlString(s);
}

void _writeYamlMap(StringBuffer buf, Map map, int indent) {
  final pad = '  ' * indent;
  map.forEach((k, v) {
    final keyStr = _formatYamlKey(k);
    if (v is Map) {
      if (v.isEmpty) {
        buf.writeln('$pad$keyStr: {}');
      } else {
        buf.writeln('$pad$keyStr:');
        _writeYamlMap(buf, v, indent + 1);
      }
    } else if (v is List) {
      if (v.isEmpty) {
        buf.writeln('$pad$keyStr: []');
      } else {
        buf.writeln('$pad$keyStr:');
        _writeYamlList(buf, v, indent + 1);
      }
    } else {
      buf.writeln('$pad$keyStr: ${_formatYamlValue(v)}');
    }
  });
}

void _writeYamlList(StringBuffer buf, List list, int indent) {
  final pad = '  ' * indent;
  for (final item in list) {
    if (item is Map) {
      if (item.isEmpty) {
        buf.writeln('$pad- {}');
        continue;
      }
      bool first = true;
      item.forEach((k, v) {
        final keyStr = _formatYamlKey(k);
        if (first) {
          first = false;
          if (v is Map && v.isNotEmpty) {
            buf.writeln('$pad- $keyStr:');
            _writeYamlMap(buf, v, indent + 2);
          } else if (v is List && v.isNotEmpty) {
            buf.writeln('$pad- $keyStr:');
            _writeYamlList(buf, v, indent + 2);
          } else if (v is Map) {
            buf.writeln('$pad- $keyStr: {}');
          } else if (v is List) {
            buf.writeln('$pad- $keyStr: []');
          } else {
            buf.writeln('$pad- $keyStr: ${_formatYamlValue(v)}');
          }
        } else {
          if (v is Map && v.isNotEmpty) {
            buf.writeln('$pad  $keyStr:');
            _writeYamlMap(buf, v, indent + 2);
          } else if (v is List && v.isNotEmpty) {
            buf.writeln('$pad  $keyStr:');
            _writeYamlList(buf, v, indent + 2);
          } else if (v is Map) {
            buf.writeln('$pad  $keyStr: {}');
          } else if (v is List) {
            buf.writeln('$pad  $keyStr: []');
          } else {
            buf.writeln('$pad  $keyStr: ${_formatYamlValue(v)}');
          }
        }
      });
    } else if (item is List) {
      if (item.isEmpty) {
        buf.writeln('$pad- []');
      } else {
        buf.writeln('$pad-');
        _writeYamlList(buf, item, indent + 1);
      }
    } else {
      buf.writeln('$pad- ${_formatYamlValue(item)}');
    }
  }
}

/// Serializes a JS-override result map to strict, Mihomo-compatible YAML
/// (safely quoting special map keys like `geosite:cn`, `*.example.com`, IPv6,
/// and strings containing `: ` or newlines).
String _serializeYamlDocument(Map map) {
  if (map.isEmpty) {
    return '{}\n';
  }
  final buf = StringBuffer();
  _writeYamlMap(buf, map, 0);
  return buf.toString();
}
