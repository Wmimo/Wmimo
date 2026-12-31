// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:wmimo/app/clash/clash_config.dart';
import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/diversion_template_manager.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:board_service/crypto.dart';
import 'package:wmimo/app/utils/app_utils.dart';
import 'package:wmimo/app/utils/geo_asset_manager.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/stored_secret.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';

import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:path/path.dart' as path;

class ClashSettingManager {
  static final List<void Function()> onEventModeChanged = [];
  static const iNet4Address = "172.19.0.1/30";
  static const iNet6Address = "fdfe:dcbe:9876::1/126";
  static const fakeIpRange = "198.18.0.1/16";
  static const dnsHijack = "0.0.0.0:53";
  static RawConfig _setting = defaultConfig();
  static bool _saving = false;
  static bool _hasPendingSave = false;
  static bool _secretNeedsRewrite = false;

  static Future<void> init() async {
    ClashHttpApi.getControlPort = () {
      return getControlPort();
    };
    ClashHttpApi.getSecret = () {
      return _setting.Secret ?? "";
    };
    await load();
    await initGeo();
  }

  static Future<void> extractGzipBytesToFile(
    Uint8List compressedBytes,
    File targetFile,
  ) async {
    final decoded = await Isolate.run(() => gzip.decode(compressedBytes));
    await targetFile.parent.create(recursive: true);
    final tempFile = File('${targetFile.path}.init.tmp');
    try {
      await tempFile.writeAsBytes(decoded, flush: true);
      try {
        await tempFile.rename(targetFile.path);
      } catch (_) {
        if (await targetFile.exists()) {
          await targetFile.delete();
        }
        await tempFile.rename(targetFile.path);
      }
    } finally {
      if (await tempFile.exists()) {
        try {
          await tempFile.delete();
        } catch (_) {}
      }
    }
  }

  static Future<void> initGeo() async {
    final homePath = await PathUtils.profileDir();
    final fileNameList = ["geosite.zip", "geoip.zip"];

    try {
      for (final fileName in fileNameList) {
        try {
          final filePath = File(path.join(homePath, fileName));
          final isExists = await filePath.exists();
          if (isExists) {
            final stat = await filePath.stat();
            final dur = DateTime.now().difference(stat.modified);
            if (dur.inDays < 7) {
              continue;
            }
          }

          final data = await rootBundle.load('assets/datas/$fileName');
          final bytes = data.buffer.asUint8List(
            data.offsetInBytes,
            data.lengthInBytes,
          );
          await filePath.writeAsBytes(bytes, flush: true);
        } catch (err) {
          Log.w("ClashSettingManager.initGeo($fileName) skipped: ${err.toString()} ");
        }
      }

      if (!Platform.isIOS) {
        try {
          final asnFile = File(path.join(homePath, "ASN.mmdb"));
          final hasAsn = await asnFile.exists() && (await asnFile.length()) > 0;
          if (!hasAsn) {
            final data = await rootBundle.load('assets/datas/ASN.mmdb.gz');
            final compressedBytes = Uint8List.fromList(
              data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
            );
            await extractGzipBytesToFile(compressedBytes, asnFile);
          }
        } catch (err) {
          Log.w("ClashSettingManager.initGeo(ASN.mmdb) skipped: ${err.toString()} ");
        }
      }

      unawaited(GeoAssetManager.ensureCoreGeoFiles());
    } catch (err) {
      Log.w("ClashSettingManager.initGeo exception ${err.toString()} ");
    }
  }

  static final Random _secureRandom = Random.secure();

  static String generateRandomSecret([int length = 32]) {
    const hexChars = '0123456789abcdef';
    return List<String>.generate(
      length,
      (_) => hexChars[_secureRandom.nextInt(hexChars.length)],
    ).join();
  }

  static Future<String> getSecretFromDid() async {
    return generateRandomSecret();
  }

  static Future<void> reload() async {
    await load();
  }

  static RawTun defaultTun() {
    return RawTun.by(
      OverWrite: true,
      Enable: !Platform.isWindows,
      Stack: ClashTunStack.gvisor.name,
      MTU: 1280,
      Inet4Address: [iNet4Address],
      Inet6Address: [iNet6Address],
      DNSHijack: [dnsHijack],
      DisableICMPForwarding: true,
    );
  }

  static RawDNS defaultDNS() {
    final List<String> nameServer = [
      "223.5.5.5",
      "119.29.29.29",
      "8.8.8.8",
      "8.8.4.4",
      "1.0.0.1",
      "1.1.1.1",
      "tls://223.5.5.5:853",
      "tls://8.8.8.8",
      "tls://8.8.4.4",
      "tls://1.0.0.1",
      "tls://1.1.1.1",
      "https://dns.alidns.com/dns-query#h3=true",
      "https://mozilla.cloudflare-dns.com/dns-query#DNS&h3=true",
      "quic://dns.adguard.com:784",
      "system",
    ];
    final List<String> defaultNameserver = [
      "223.5.5.5",
      "119.29.29.29",
      "8.8.8.8",
      "8.8.4.4",
      "1.0.0.1",
      "1.1.1.1",
      "system",
    ];
    final List<String> proxyServerNameserver = [
      "223.5.5.5",
      "119.29.29.29",
      "8.8.8.8",
      "8.8.4.4",
      "1.0.0.1",
      "1.1.1.1",
      "tls://8.8.4.4",
      "tls://1.1.1.1",
      "tls://223.5.5.5:853",
      "https://dns.alidns.com/dns-query#h3=true",
    ];
    final List<String> directNameServer = [
      "223.5.5.5",
      "119.29.29.29",
      "8.8.8.8",
      "8.8.4.4",
      "1.0.0.1",
      "1.1.1.1",
      "system",
    ];
    final List<String> fallback = [];
    final List<String> fakeIPFilter = [
      "*.lan",
      "*.local",
      "time.*.com",
      "time.*.gov",
      "time.*.edu.cn",
      "time.*.apple.com",
      "time-ios.apple.com",
      "time1.*.com",
      "time2.*.com",
      "time3.*.com",
      "time4.*.com",
      "time5.*.com",
      "time6.*.com",
      "time7.*.com",
      "ntp.*.com",
      "ntp1.*.com",
      "ntp2.*.com",
      "ntp3.*.com",
      "ntp4.*.com",
      "ntp5.*.com",
      "ntp6.*.com",
      "ntp7.*.com",
      "*.time.edu.cn",
      "*.ntp.org.cn",
      "*.pool.ntp.org",
      "+.services.googleapis.cn",
      "+.push.apple.com",
      "time1.cloud.tencent.com",
      "localhost.ptlogin2.qq.com",
      "+.stun.*.*",
      "+.stun.*.*.*",
      "+.stun.*.*.*.*",
      "+.stun.*.*.*.*.*",
      "lens.l.google.com",
      "*.n.n.srv.nintendo.net",
      "+.stun.playstation.net",
      "xbox.*.*.microsoft.com",
      "*.*.xboxlive.com",
      "*.msftncsi.com",
      "*.msftconnecttest.com",
      "*.mcdn.bilivideo.cn",
      "+.bilibili.com",
      "+.bilicdn.com",
      "+.bilivideo.com",
      "+.market.xiaomi.com",
      "WORKGROUP",
    ];

    return RawDNS.by(
      OverWrite: true,
      Enable: true,
      PreferH3: true,
      IPv6: false,
      IPv6Timeout: 300,
      UseHosts: true,
      UseSystemHosts: true,
      RespectRules: false,
      NameServer: nameServer,
      Fallback: fallback,
      FallbackFilter: RawFallbackFilter.by(GeoIP: null),
      Listen: null,
      EnhancedMode: ClashDnsEnhancedMode.fakeIp.name,
      FakeIPRange: fakeIpRange,
      FakeIPFilter: fakeIPFilter,
      FakeIPFilterMode: ClashFakeIPFilterMode.blacklist.name,
      CacheAlgorithm: ClashDnsCacheAlgorithm.arc.name,
      DefaultNameserver: defaultNameserver,
      NameServerPolicy: {},
      ProxyServerNameserver: proxyServerNameserver,
      DirectNameServer: directNameServer,
      DirectNameServerFollowPolicy: false,
    );
  }

  static RawNTP defaultNTP() {
    return RawNTP.by(OverWrite: false, Enable: false);
  }

  static RawSniffer defaultSniffer() {
    return RawSniffer.by(OverWrite: false, Enable: false);
  }

  static RawTLS defaultTLS() {
    return RawTLS.by(
      OverWrite: false,
      Certificate: null,
      PrivateKey: null,
      CustomTrustCert: null,
    );
  }

  static const String kDefaultGeoSiteUrl =
      "https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/geosite.dat";
  static const String kDefaultGeoIpUrl =
      "https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/geoip.dat";
  static const String kDefaultMmdbUrl =
      "https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/country.mmdb";
  static const String kDefaultAsnUrl =
      "https://testingcf.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/GeoLite2-ASN.mmdb";

  static String _normalizeGeoFileUrl(String? url, String fallbackUrl) {
    final trimmed = url?.trim() ?? "";
    if (trimmed.isEmpty) return fallbackUrl;
    if (trimmed.endsWith("/geo/geoip") ||
        trimmed.endsWith("/geo/geosite") ||
        trimmed.endsWith("/geo/asn") ||
        trimmed.endsWith("/meta/asn")) {
      return fallbackUrl;
    }
    return trimmed;
  }

  static RawExtensionGeoRuleset defaultRawExtensionRuleset() {
    return RawExtensionGeoRuleset.by(
      GeoSiteUrl: kDefaultGeoSiteUrl,
      GeoIpUrl: kDefaultGeoIpUrl,
      AsnUrl: kDefaultAsnUrl,
      UpdateInterval: 2 * 24 * 3600,
      EnableProxy: true,
    );
  }

  static RawExtension defaultExtension() {
    const bypassDomainLocal = ProxyBypassDoaminsDefault;
    List<String> bypassDomainCN = Platform.isAndroid
        ? [
            "*zhihu.com",
            "*zhimg.com",
            "*jd.com",
            "100ime-iat-api.xfyun.cn",
            "*360buyimg.com",
          ]
        : [];

    return RawExtension.by(
      Ruleset: defaultRawExtensionRuleset(),
      Tun: RawExtensionTun.by(
        httpProxy: RawExtensionTunHttpProxy.by(
          Enable: false,
          BypassDomain: bypassDomainLocal + bypassDomainCN,
        ),
        perApp: RawExtensionTunPerApp.by(Enable: false),
      ),
      PprofAddr: null,
    );
  }

  static RawConfig defaultConfig() {
    return RawConfig.by(
      Mode: ClashConfigsMode.rule.name,
      MixedPort: 7890,
      LogLevel: ClashLogLevel.info.name,
      ExternalController: "127.0.0.1:9090",
      IPv6: false,
      DNS: defaultDNS(),
      NTP: defaultNTP(),
      Sniffer: defaultSniffer(),
      TLS: defaultTLS(),
      Tun: defaultTun(),
      Extension: defaultExtension(),
      GlobalClientFingerprint: ClashGlobalClientFingerprint.chrome.name,
      DisableKeepAlive: false,
      KeepAliveIdle: 30,
      KeepAliveInterval: 30,
      FindProcessMode: Platform.isIOS
          ? ClashFindProcessMode.off.name
          : ClashFindProcessMode.always.name,
    );
  }

  static RawConfig defaultConfigNoOverwrite() {
    return RawConfig.by(
      Mode: _setting.Mode,
      Port: _setting.Port,
      SocksPort: _setting.SocksPort,
      MixedPort: _setting.MixedPort,
      BindAddress: _setting.BindAddress,
      LogLevel: _setting.LogLevel,
      ExternalController: _setting.ExternalController,
      Secret: _setting.Secret,
      IPv6: _setting.IPv6,
      DNS: null,
      NTP: null,
      Sniffer: null,
      TLS: null,
      Tun: _setting.Tun,
      Extension: _setting.Extension,
      UnifiedDelay: _setting.UnifiedDelay,
      FindProcessMode: _setting.FindProcessMode,
      Profile: _setting.Profile,
      OverWriteRules: _setting.OverWriteRules,
      OverWriteRuleProviders: _setting.OverWriteRuleProviders,
      OverWriteProxyGroups: _setting.OverWriteProxyGroups,
      OverWriteSubRules: _setting.OverWriteSubRules,
      Rules: _setting.Rules,
      RuleProviders: _setting.RuleProviders,
      ProxyGroups: _setting.ProxyGroups,
    );
  }

  static Future<void> uninit() async {}

  static Future<void> save() async {
    if (_saving) {
      _hasPendingSave = true;
      return;
    }
    _saving = true;
    try {
      do {
        _hasPendingSave = false;
        String filePath = await PathUtils.serviceCoreSettingFilePath();
        const JsonEncoder encoder = JsonEncoder.withIndent('  ');
        final map = _setting.toJson();
        MapHelper.removeNullOrEmpty(map, false, false);
        _ensureExtensionStructure(map);
        final secret = map['secret']?.toString() ?? '';
        if (secret.isNotEmpty) {
          map['secret'] = StoredSecret.encrypt(secret);
        }
        String content = encoder.convert(map);
        try {
          // Write-then-rename keeps the old file intact if the app is killed
          // halfway; a plain overwrite would leave an empty file that the next
          // start treats as "no settings" and replaces with defaults.
          await SettingManager.writeConfigFileAtomic(filePath, content);
        } catch (err) {
          Log.w("ClashSettingManager.save exception  $filePath ${err.toString()}");
        }
      } while (_hasPendingSave);
    } finally {
      _saving = false;
    }
  }

  /// Ensures required nested maps inside `extension` exist so
  /// `RawConfig.fromJson` never throws on null/stripped empty maps.
  static void _ensureExtensionStructure(Map<String, dynamic> map) {
    final ext = map['extension'];
    if (ext is! Map<String, dynamic>) {
      return;
    }
    if (ext['geo-rule-set'] is! Map<String, dynamic>) {
      ext['geo-rule-set'] = <String, dynamic>{};
    }
    final tun = ext['tun'];
    if (tun is! Map<String, dynamic>) {
      ext['tun'] = <String, dynamic>{
        'http_proxy': <String, dynamic>{},
        'per_app': <String, dynamic>{},
      };
    } else {
      if (tun['http_proxy'] is! Map<String, dynamic>) {
        tun['http_proxy'] = <String, dynamic>{};
      }
      if (tun['per_app'] is! Map<String, dynamic>) {
        tun['per_app'] = <String, dynamic>{};
      }
    }
  }

  /// Reads the saved core settings from [filePath], recovering from the
  /// `.bak`/`.tmp` copies that [save] leaves when the main file was cut off.
  /// Returns null when nothing readable exists.
  @visibleForTesting
  static Future<RawConfig?> readSettingFile(String filePath) async {
    final map = await SettingManager.readConfigMapWithFallback(filePath);
    if (map == null) {
      return null;
    }
    try {
      _ensureExtensionStructure(map);
      final setting = RawConfig.fromJson(map);
      final rawSecret = setting.Secret ?? '';
      if (rawSecret.isNotEmpty) {
        final plain = StoredSecret.decrypt(rawSecret);
        setting.Secret = plain;
        if (plain.isNotEmpty &&
            (!StoredSecret.isEncrypted(rawSecret) ||
                Crypto.takeLegacyDecryptUsed())) {
          _secretNeedsRewrite = true;
        }
      }
      return setting;
    } catch (err) {
      Log.w("ClashSettingManager.load exception ${err.toString()} ");
      return null;
    }
  }

  static Future<ReturnResult<String>> getPatchContent(
    String profileId,
    bool overwrite,
    Map<String, String>? overwriteRule,
    Map<String, ProfileSettingProxyGroup>? overwriteProxyGroups,
    List<String>? appendRules,
  ) async {
    if (Platform.isIOS || Platform.isMacOS) {
      _setting.Tun?.Stack = ClashTunStack.gvisor.name;
    }
    _setting.DNS?.IPv6 ??= _setting.IPv6;
    if (_setting.IPv6 == true) {
      _setting.Tun?.Inet6Address = [iNet6Address];
    } else {
      _setting.Tun?.Inet6Address = null;
    }
    if (_setting.Tun?.Inet4Address == null ||
        _setting.Tun!.Inet4Address!.isEmpty ||
        !_setting.Tun!.Inet4Address!.first.contains("/")) {
      _setting.Tun?.Inet4Address = [iNet4Address];
    }
    if (_setting.DNS?.FakeIPRange == null ||
        _setting.DNS!.FakeIPRange!.isEmpty ||
        _setting.DNS!.FakeIPRange == "172.19.0.1/16") {
      _setting.DNS?.FakeIPRange = fakeIpRange;
    }

    _setting.OverWriteRuleProviders = false;
    _setting.OverWriteRules = false;
    _setting.OverWriteSubRules = false;
    _setting.OverWriteProxyGroups = false;
    _setting.Rules = null;
    _setting.RuleProviders = null;
    _setting.ProxyGroups = null;
    _setting.Extension?.ProfileStoreSelectedPrefix = profileId;
    final perApp = _setting.Extension?.Tun.perApp;
    if (perApp != null && perApp.Enable == true && perApp.PackageIds != null && perApp.PackageIds!.isNotEmpty) {
      if (perApp.WhiteList == true) {
        _setting.Tun?.IncludePackage = List<String>.from(perApp.PackageIds!);
        _setting.Tun?.ExcludePackage = null;
      } else {
        _setting.Tun?.IncludePackage = null;
        _setting.Tun?.ExcludePackage = List<String>.from(perApp.PackageIds!);
      }
    } else {
      _setting.Tun?.IncludePackage = null;
      _setting.Tun?.ExcludePackage = null;
    }
    if (Platform.isIOS) {
      _setting.FindProcessMode = ClashFindProcessMode.off.name;
    }

    if (overwriteRule != null && overwriteRule.isNotEmpty) {
      _setting.OverWriteRuleProviders = true;
      _setting.OverWriteRules = true;
      _setting.OverWriteSubRules = true;

      List<RuleProvider> newAllProviders = [];
      final allProviders = DiversionTemplateManager.getRuleProviders();
      final templates = DiversionTemplateManager.getRuleTemplates();
      Set<String> targets = {};
      for (var template in templates) {
        final target = overwriteRule[template.name];
        if (target != null && target.isNotEmpty) {
          targets.add(target);
          _setting.Rules ??= [];
          final providers = allProviders.where((ele) {
            return template.getProviders().contains(ele.name);
          });
          newAllProviders.addAll(providers);
          for (var rule in template.rules) {
            String ruleWithTarget = "";
            if (rule.endsWith(",NO-RESOLVE")) {
              ruleWithTarget =
                  "${rule.substring(0, rule.length - ",NO-RESOLVE".length)},$target,NO-RESOLVE";
            } else {
              ruleWithTarget = "$rule,$target";
            }

            if (!_setting.Rules!.contains(ruleWithTarget)) {
              _setting.Rules!.add(ruleWithTarget);
            }
          }
        }
      }
      if (newAllProviders.isNotEmpty) {
        _setting.RuleProviders ??= {};
        for (var provider in newAllProviders) {
          _setting.RuleProviders![provider.name] = provider.toJsonNoName();
        }
      }
    }
    if (overwriteProxyGroups != null && overwriteProxyGroups.isNotEmpty) {
      _setting.OverWriteProxyGroups = true;
      final pgTemplates = DiversionTemplateManager.getProxyGroupTemplates();
      _setting.ProxyGroups ??= [];
      for (var template in pgTemplates) {
        final pg = overwriteProxyGroups[template.name];
        if (pg == null || pg.proxies.isEmpty) {
          Log.w(
            "Skipping proxy group template [${template.name}]: not bound or empty node list",
          );
          continue;
        }
        var newTemplate = template.clone();
        newTemplate.proxies = pg.proxies;
        _setting.ProxyGroups!.add(newTemplate.toJson());
      }
      if (_setting.ProxyGroups!.isEmpty) {
        _setting.OverWriteProxyGroups = false;
      }
    }
    _setting.Extension?.AppendRules = appendRules;
    if (overwrite) {
      final map = _setting.toJson();
      MapHelper.removeNullOrEmpty(map, true, true);

      const JsonEncoder encoder = JsonEncoder.withIndent('  ');
      String content = encoder.convert(map);
      return ReturnResult(data: content);
    }
    return ReturnResult(data: getPatchFinalContent());
  }

  static String getPatchFinalContent() {
    final setting = defaultConfigNoOverwrite();
    final map = setting.toJson();
    MapHelper.removeNullOrEmpty(map, true, true);
    map['wmimo-no-overwrite'] = true;
    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    String content = encoder.convert(map);
    return content;
  }

  static Future<ReturnResultError?> saveCorePatchFinal(
    String profileId,
    bool overwrite,
    Map<String, String>? overwriteRule,
    Map<String, ProfileSettingProxyGroup>? overwriteProxyGroups,
    List<String>? appendRules,
  ) async {
    final ruleset = _setting.Extension?.Ruleset;
    if (ruleset != null) {
      _setting.GeoXUrl = RawGeoXUrl(
        true,
        _normalizeGeoFileUrl(ruleset.GeoIpUrl, kDefaultGeoIpUrl),
        kDefaultMmdbUrl,
        _normalizeGeoFileUrl(ruleset.AsnUrl, kDefaultAsnUrl),
        _normalizeGeoFileUrl(ruleset.GeoSiteUrl, kDefaultGeoSiteUrl),
      );
    }
    final result = await getPatchContent(
      profileId,
      overwrite,
      overwriteRule,
      overwriteProxyGroups,
      appendRules,
    );
    if (result.error != null) {
      return result.error;
    }
    String filePath = await PathUtils.serviceCorePatchFinalPath();
    try {
      await File(filePath).writeAsString(result.data!, flush: true);
    } catch (err) {
      return ReturnResultError(err.toString());
    }
    return null;
  }

  static Future<void> load() async {
    String filePath = await PathUtils.serviceCoreSettingFilePath();
    var file = File(filePath);
    try {
      final setting = await readSettingFile(filePath);
      if (setting != null) {
        await _applyLoaded(setting);
      } else {
        if (await file.exists() && await file.length() > 0) {
          // Unreadable but not empty: keep a copy before defaults replace it.
          try {
            await file.copy('$filePath.corrupt');
          } catch (_) {}
        }
        _setting = defaultConfig();
        await save();
      }
    } catch (err) {
      Log.w("ClashSettingManager.load exception ${err.toString()} ");
    }
    await _initFixed();
    if (_secretNeedsRewrite) {
      _secretNeedsRewrite = false;
      await save();
    }
    for (var callback in onEventModeChanged) {
      try {
        callback();
      } catch (e) {
        Log.w("onEventModeChanged callback error: $e");
      }
    }
  }

  static Future<void> _applyLoaded(RawConfig setting) async {
    _setting = setting;
    _setting.MixedPort ??= 7890;
    _setting.DNS ??= defaultDNS();
    _setting.NTP ??= defaultNTP();
    _setting.Tun ??= defaultTun();

    _setting.Sniffer ??= defaultSniffer();
    _setting.TLS ??= defaultTLS();
    _setting.Extension ??= defaultExtension();
    if (_setting.Extension?.Tun.perApp.PackageIds != null) {
      _setting.Extension?.Tun.perApp.PackageIds!.removeWhere(
        (element) => element == AppUtils.getId(),
      );
    }

    final ruleset = _setting.Extension?.Ruleset;
    if (ruleset != null) {
      final fixedGeoIp = _normalizeGeoFileUrl(ruleset.GeoIpUrl, kDefaultGeoIpUrl);
      final fixedGeoSite = _normalizeGeoFileUrl(ruleset.GeoSiteUrl, kDefaultGeoSiteUrl);
      final fixedAsn = _normalizeGeoFileUrl(ruleset.AsnUrl, kDefaultAsnUrl);
      if (ruleset.GeoIpUrl != fixedGeoIp ||
          ruleset.GeoSiteUrl != fixedGeoSite ||
          ruleset.AsnUrl != fixedAsn) {
        ruleset.GeoIpUrl = fixedGeoIp;
        ruleset.GeoSiteUrl = fixedGeoSite;
        ruleset.AsnUrl = fixedAsn;
        await save();
      }
    }
  }

  static Future<void> _initFixed() async {
    if (_setting.LogLevel == null || _setting.LogLevel!.isEmpty) {
      _setting.LogLevel = ClashLogLevel.info.name;
    }
    if (_setting.Secret == null || _setting.Secret!.isEmpty) {
      _setting.Secret = await getSecretFromDid();
    }
    _setting.UnifiedDelay = true;
    _setting.ExternalUI = "";
    _setting.ExternalUIName = "";
    _setting.ExternalUIURL = "";
    _setting.ExternalControllerCors = null;
    _setting.Tun?.Device = AppUtils.getName();
    _setting.Tun?.AutoRedirect = Platform.isLinux;
    _setting.Tun?.AutoRoute = !Platform.isAndroid;
    _setting.Tun?.AutoDetectInterface = Platform.isWindows || Platform.isLinux;
    _setting.Profile = RawProfile.by(StoreSelected: true, StoreFakeIP: true);
    final ruleset = _setting.Extension?.Ruleset;
    if (ruleset != null) {
      _setting.GeoXUrl = RawGeoXUrl(
        true,
        _normalizeGeoFileUrl(ruleset.GeoIpUrl, kDefaultGeoIpUrl),
        kDefaultMmdbUrl,
        _normalizeGeoFileUrl(ruleset.AsnUrl, kDefaultAsnUrl),
        _normalizeGeoFileUrl(ruleset.GeoSiteUrl, kDefaultGeoSiteUrl),
      );
    }
    _setting.Extension?.RuntimeProfileSavePath =
        await PathUtils.serviceCoreRuntimeProfileFilePath();
  }

  static Future<ReturnResultError?> setConfigsMode(
    ClashConfigsMode mode,
  ) async {
    _setting.Mode = mode.name.toLowerCase();
    await save();
    for (var callback in onEventModeChanged) {
      try {
        callback();
      } catch (e) {
        Log.w("onEventModeChanged callback error: $e");
      }
    }

    bool run = await VPNService.getStarted();
    if (!run) {
      return null;
    }
    return await ClashHttpApi.setConfigsMode(mode.name);
  }

  static ClashConfigsMode getConfigsMode() {
    final lowerMode = _setting.Mode?.toLowerCase();
    for (var i = 0; i <= ClashConfigsMode.direct.index; ++i) {
      ClashConfigsMode type = ClashConfigsMode.values[i];
      if (type.name.toLowerCase() == lowerMode) {
        return type;
      }
    }

    return ClashConfigsMode.rule;
  }

  static RawConfig getConfig() {
    return _setting;
  }

  static Future<void> reset() async {
    _setting = defaultConfig();
    await _initFixed();
    for (var callback in onEventModeChanged) {
      try {
        callback();
      } catch (e) {
        Log.w("onEventModeChanged callback error: $e");
      }
    }
  }

  static int getControlPort() {
    final ec = _setting.ExternalController?.trim();
    if (ec == null || ec.isEmpty) return 0;
    final idx = ec.lastIndexOf(':');
    if (idx > 0 && idx < ec.length - 1) {
      return int.tryParse(ec.substring(idx + 1)) ?? 0;
    }
    return 0;
  }

  static int getMixedPort() {
    return _setting.MixedPort ?? 7890;
  }
}
