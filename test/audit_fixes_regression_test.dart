import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:board_service/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:libclash_vpn_service/vpn_service.dart';
import 'package:path/path.dart' as path;
import 'package:webdav_client_plus/webdav_client_plus.dart';
import 'package:wmimo/app/clash/clash_config.dart';
import 'package:wmimo/app/modules/clash_setting_manager.dart';
import 'package:wmimo/app/modules/core_watchdog.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';
import 'package:wmimo/app/utils/app_lifecycle_state_notify.dart';
import 'package:wmimo/app/utils/backup_and_sync_utils.dart';
import 'package:wmimo/app/utils/version_compare_utils.dart';
import 'package:wmimo/screens/net_check_screen.dart';

void main() {
  group('Audit fixes regression suite', () {
    test('Crypto V2 roundtrip uses unique random IVs, rejects tampered ciphertext, and keeps legacy fallback', () {
      const secret = 'wmimo_audit_secret_!@#';
      final enc1 = Crypto.encrypt('audit_key', secret);
      final enc2 = Crypto.encrypt('audit_key', secret);

      expect(enc1, startsWith('WMIMO_ENC_V2:'));
      expect(enc2, startsWith('WMIMO_ENC_V2:'));
      expect(enc1, isNot(equals(enc2)));
      expect(Crypto.decrypt('audit_key', enc1), equals(secret));
      expect(Crypto.decrypt('audit_key', enc2), equals(secret));

      final lastChar = enc1[enc1.length - 1];
      final tampered =
          '${enc1.substring(0, enc1.length - 1)}${lastChar == 'A' ? 'B' : 'A'}';
      expect(Crypto.decrypt('audit_key', tampered), isEmpty);
      expect(Crypto.decrypt('audit_key', 'legacy_plain_val'), equals('legacy_plain_val'));
    });

    test('WebdavClient performs ping, mkdir, writeFile, readFile, readDir, and remove against HTTP server', () async {
      final methodsSeen = <String>[];
      final storage = <String, List<int>>{};
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() async => await server.close(force: true));

      server.listen((HttpRequest req) async {
        methodsSeen.add('${req.method} ${req.uri.path}');
        final p = req.uri.path;
        if (req.method == 'OPTIONS') {
          req.response.statusCode = HttpStatus.ok;
          req.response.headers.set('DAV', '1, 2');
        } else if (req.method == 'MKCOL') {
          req.response.statusCode = HttpStatus.created;
        } else if (req.method == 'PUT') {
          final bodyBytes = await req.fold<List<int>>(<int>[], (acc, chunk) {
            acc.addAll(chunk);
            return acc;
          });
          storage[p] = bodyBytes;
          req.response.statusCode = HttpStatus.created;
        } else if (req.method == 'GET') {
          final bytes = storage[p];
          if (bytes == null) {
            req.response.statusCode = HttpStatus.notFound;
          } else {
            req.response.statusCode = HttpStatus.ok;
            req.response.add(bytes);
          }
        } else if (req.method == 'PROPFIND') {
          req.response.statusCode = 207;
          req.response.headers.contentType = ContentType('application', 'xml', charset: 'utf-8');
          req.response.write('''<?xml version="1.0" encoding="utf-8"?>
<D:multistatus xmlns:D="DAV:">
  <D:response>
    <D:href>/dav/wmimo/</D:href>
    <D:propstat>
      <D:prop><D:resourcetype><D:collection/></D:resourcetype></D:prop>
      <D:status>HTTP/1.1 200 OK</D:status>
    </D:propstat>
  </D:response>
  <D:response>
    <D:href>/dav/wmimo/backup.zip</D:href>
    <D:propstat>
      <D:prop>
        <D:displayname>backup.zip</D:displayname>
        <D:getcontentlength>11</D:getcontentlength>
        <D:resourcetype/>
      </D:prop>
      <D:status>HTTP/1.1 200 OK</D:status>
    </D:propstat>
  </D:response>
</D:multistatus>''');
        } else if (req.method == 'DELETE') {
          storage.remove(p);
          req.response.statusCode = HttpStatus.noContent;
        } else {
          req.response.statusCode = HttpStatus.methodNotAllowed;
        }
        await req.response.close();
      });

      final tempDir = await Directory.systemTemp.createTemp('wmimo_webdav_test_');
      addTearDown(() async {
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      });

      final client = WebdavClient(
        url: 'http://127.0.0.1:${server.port}/dav',
        auth: BasicAuth(user: 'alice', pwd: 'secret'),
      );

      await client.ping();
      await client.mkdir('/wmimo/sub');

      final localIn = File(path.join(tempDir.path, 'in.txt'));
      await localIn.writeAsString('hello-dav!');
      await client.writeFile(localIn.path, '/wmimo/backup.zip');

      final localOutPath = path.join(tempDir.path, 'out.txt');
      final readBytes = await client.readFile('/wmimo/backup.zip', localOutPath);
      expect(utf8.decode(readBytes), equals('hello-dav!'));
      expect(await File(localOutPath).readAsString(), equals('hello-dav!'));

      final entries = await client.readDir('/wmimo');
      expect(entries.length, equals(1));
      expect(entries.first.name, equals('backup.zip'));
      expect(entries.first.isDir, isFalse);
      expect(entries.first.size, equals(11));

      await client.remove('/wmimo/backup.zip');
      expect(storage.containsKey('/dav/wmimo/backup.zip'), isFalse);
      expect(methodsSeen, contains('OPTIONS /dav/'));
      expect(methodsSeen, contains('MKCOL /dav/wmimo/'));
      expect(methodsSeen, contains('MKCOL /dav/wmimo/sub/'));
    });

    test('FlutterVpnService.resolveConfigFile merges YAML patch, enforces security keys, fixes :53 and geosite, writes atomically', () async {
      final tempDir = await Directory.systemTemp.createTemp('wmimo_resolve_cfg_');
      addTearDown(() async {
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      });

      final profileFile = File(path.join(tempDir.path, 'profile.yaml'));
      await profileFile.writeAsString('''
mixed-port: 9999
external-ui: /tmp/evil-ui
external-controller-cors:
  allow-origins:
    - "*"
bind-address: 0.0.0.0
dns:
  enable: true
  nameserver:
    - 127.0.0.1:53
    - 127.0.0.1:5353
proxies:
  - name: HK-Node
    type: ss
    server: example.com
    port: 443
    cipher: aes-128-gcm
    password: pass
''');

      final patchYaml = File(path.join(tempDir.path, 'patch.yaml'));
      await patchYaml.writeAsString('''
wmimo-no-overwrite: false
dns:
  overwrite: true
  enable: true
  listen: 0.0.0.0:53
  nameserver:
    - 223.5.5.5:53
    - 127.0.0.1:5353
  fallback-filter:
    geoip: true
    domageositein:
      - geolocation-!cn
''');

      final cfg = VpnServiceConfig()
        ..base_dir = tempDir.path
        ..work_dir = tempDir.path
        ..core_path = profileFile.path
        ..core_path_patch = patchYaml.path
        ..control_port = 19090
        ..mixed_port = 17890
        ..secret = 'test-secret'
        ..mode = 'rule';

      FlutterVpnService.prepareConfig(
        config: cfg,
        configFilePath: profileFile.path,
      );

      final resolvedPath = await FlutterVpnService.resolveConfigFile();
      expect(resolvedPath, isNotEmpty);
      final resolvedFile = File(resolvedPath);
      expect(resolvedFile.existsSync(), isTrue);
      expect(File('$resolvedPath.tmp').existsSync(), isFalse);

      final content = resolvedFile.readAsStringSync();
      expect(content, isNot(contains('external-ui:')));
      expect(content, isNot(contains('external-controller-cors:')));
      expect(content, isNot(contains('bind-address: 0.0.0.0')));
      expect(content, contains('127.0.0.1:5353'));
      expect(content, isNot(contains('listen: 0.0.0.0:53\n')));
      expect(content, isNot(contains('listen: "0.0.0.0:53"')));
      expect(content, contains('0.0.0.0:1053'));
      expect(content, contains('geosite:'));
      expect(content, isNot(contains('domageositein')));

      // Verify listen port :5353 is NOT rewritten to :1053
      await patchYaml.writeAsString('''
wmimo-no-overwrite: false
dns:
  overwrite: true
  enable: true
  listen: 0.0.0.0:5353
  nameserver:
    - 223.5.5.5
''');
      final resolved5353 = File(await FlutterVpnService.resolveConfigFile()).readAsStringSync();
      expect(resolved5353, contains('0.0.0.0:5353'));
      expect(resolved5353, isNot(contains('0.0.0.0:1053')));
    });

    test('VersionCompareUtils compares numeric segments and BackupAndSyncUtils rejects Zip Slip', () async {
      expect(VersionCompareUtils.compareVersion('1.10.0', '1.9.0'), greaterThan(0));
      expect(VersionCompareUtils.compareVersion('1.9.0', '1.10.0'), lessThan(0));
      expect(VersionCompareUtils.compareVersion('1.4.7', '1.4.7'), equals(0));

      final tempDir = await Directory.systemTemp.createTemp('wmimo_zipslip_test_');
      addTearDown(() async {
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      });
      final archive = Archive()..addFile(ArchiveFile.string('../evil.json', '{}'));
      final zipBytes = ZipEncoder().encodeBytes(archive);
      final slipZipPath = path.join(tempDir.path, 'slip.zip');
      await File(slipZipPath).writeAsBytes(zipBytes, flush: true);

      final err = await BackupAndSyncUtils.validZip(slipZipPath);
      expect(err, isNotNull);
      expect(err!.message, contains('Insecure file path'));
    });

    test('NetCheckScreen.normalizeDomainInput preserves IPv6 literals and strips domain/IPv4 ports', () {
      expect(
        NetCheckScreen.normalizeDomainInput('2001:4860:4860::8888'),
        equals('2001:4860:4860::8888'),
      );
      expect(
        NetCheckScreen.normalizeDomainInput('[2001:db8::1]:443/path'),
        equals('2001:db8::1'),
      );
      expect(
        NetCheckScreen.normalizeDomainInput('https://[2001:db8::1]:8443/test'),
        equals('2001:db8::1'),
      );
      expect(
        NetCheckScreen.normalizeDomainInput('example.com:8443/foo'),
        equals('example.com'),
      );
      expect(
        NetCheckScreen.normalizeDomainInput('127.0.0.1:7890'),
        equals('127.0.0.1'),
      );
    });

    test('ClashSettingManager.defaultDNS and RawFallbackFilter serialize geosite instead of domageositein', () {
      final dns = ClashSettingManager.defaultDNS();
      expect(dns.NameServerPolicy, isNotNull);
      final dnsJson = dns.toJson();
      expect(dnsJson.containsKey('nameserver-policy'), isTrue);

      final filter = RawFallbackFilter.by(
        GeoIP: true,
        GeoIPCode: 'CN',
        GeoSite: const ['geolocation-!cn'],
      );
      final filterJson = filter.toJson();
      expect(filterJson.containsKey('geosite'), isTrue);
      expect(filterJson.containsKey('domageositein'), isFalse);
      expect(filterJson['geosite'], equals(['geolocation-!cn']));

      final legacy = RawFallbackFilter.fromJson({
        'geoip': true,
        'domageositein': ['cn'],
      });
      expect(legacy.GeoSite, equals(['cn']));
    });

    test('Bundled ASN.mmdb.gz decompresses cleanly via ClashSettingManager.extractGzipBytesToFile', () async {
      final gzFile = File('assets/datas/ASN.mmdb.gz');
      expect(gzFile.existsSync(), isTrue);
      expect(File('assets/datas/ASN.mmdb').existsSync(), isFalse);

      final tempDir = await Directory.systemTemp.createTemp('wmimo_asn_gz_test_');
      addTearDown(() async {
        if (await tempDir.exists()) await tempDir.delete(recursive: true);
      });

      final targetFile = File(path.join(tempDir.path, 'ASN.mmdb'));
      // Seed an empty placeholder to also verify overwrite recovery
      await targetFile.writeAsBytes(const <int>[]);

      final compressed = await gzFile.readAsBytes();
      await ClashSettingManager.extractGzipBytesToFile(compressed, targetFile);

      expect(await targetFile.exists(), isTrue);
      expect(await File('${targetFile.path}.init.tmp').exists(), isFalse);

      final decoded = await targetFile.readAsBytes();
      expect(decoded.length, greaterThan(compressed.length));

      final tailStart = decoded.length > 512 ? decoded.length - 512 : 0;
      final tailAscii = utf8.decode(decoded.sublist(tailStart), allowMalformed: true);
      expect(tailAscii, contains('MaxMind.com'));
    });

    test('CoreWatchdog runs timer on-demand and adapts interval to foreground/background lifecycle', () async {
      addTearDown(() async {
        CoreWatchdog.setUserConnected(false);
        CoreWatchdog.setWatchdogEnabled(true);
        CoreWatchdog.destroy();
        AppLifecycleStateNofity.stateResumed('test_teardown');
        await Future<void>.delayed(const Duration(milliseconds: 25));
      });

      AppLifecycleStateNofity.stateResumed('test_setup');
      await Future<void>.delayed(const Duration(milliseconds: 25));

      CoreWatchdog.destroy();
      CoreWatchdog.setUserConnected(false);
      CoreWatchdog.setWatchdogEnabled(true);
      CoreWatchdog.init();

      // Disconnected: zero idle timer wakeups
      expect(CoreWatchdog.isTimerActive, isFalse);
      expect(CoreWatchdog.activeInterval, isNull);

      // Connected in foreground: 4s interval
      CoreWatchdog.setUserConnected(true);
      expect(CoreWatchdog.isTimerActive, isTrue);
      expect(CoreWatchdog.activeInterval, equals(CoreWatchdog.foregroundInterval));

      // App paused/background: throttles to 20s interval
      AppLifecycleStateNofity.statePaused('test_pause');
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(CoreWatchdog.isTimerActive, isTrue);
      expect(CoreWatchdog.activeInterval, equals(CoreWatchdog.backgroundInterval));

      // Disabled: stops timer immediately
      CoreWatchdog.setWatchdogEnabled(false);
      expect(CoreWatchdog.isTimerActive, isFalse);
      expect(CoreWatchdog.activeInterval, isNull);

      // Re-enabled while still paused -> background interval
      CoreWatchdog.setWatchdogEnabled(true);
      expect(CoreWatchdog.isTimerActive, isTrue);
      expect(CoreWatchdog.activeInterval, equals(CoreWatchdog.backgroundInterval));

      // App resumed -> switches back to foreground interval
      AppLifecycleStateNofity.stateResumed('test_resume');
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(CoreWatchdog.isTimerActive, isTrue);
      expect(CoreWatchdog.activeInterval, equals(CoreWatchdog.foregroundInterval));

      // Disconnected -> stops timer immediately
      CoreWatchdog.setUserConnected(false);
      expect(CoreWatchdog.isTimerActive, isFalse);
      expect(CoreWatchdog.activeInterval, isNull);
    });

    test('ProfilePatchManager.validatePatchContent validates YAML mappings and JS main()', () {
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.yaml,
          'dns:\n  enable: true\n',
        ),
        isNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.yaml,
          '   \n',
        ),
        isNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.yaml,
          '- item1\n- item2\n',
        ),
        isNotNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.yaml,
          'dns: [unterminated',
        ),
        isNotNull,
      );

      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.js,
          'function main(config, profileName) { return config; }',
        ),
        isNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.js,
          'const main = (config) => config;',
        ),
        isNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.js,
          'console.log("no main");',
        ),
        isNotNull,
      );
      expect(
        ProfilePatchManager.validatePatchContent(
          ProfilePatchFileType.js,
          '   ',
        ),
        isNotNull,
      );
    });
  });
}
