import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:libclash_vpn_service/vpn_service.dart';
import 'package:path/path.dart' as path;
import 'package:yaml/yaml.dart';

/// Builds the runtime config the core would receive for [profile].
Future<String> resolveRuntimeConfig(
  String profile, {
  bool tunMode = false,
  String? patchYaml,
}) async {
  final dir = await Directory.systemTemp.createTemp('wmimo_runtime_cfg_');
  addTearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });
  final profileFile = File(path.join(dir.path, 'profile.yaml'));
  await profileFile.writeAsString(profile);
  final cfg = VpnServiceConfig()
    ..base_dir = dir.path
    ..work_dir = dir.path
    ..core_path = profileFile.path
    ..control_port = 19090
    ..mixed_port = 17890
    ..secret = 'test-secret'
    ..mode = 'rule'
    ..tun_mode = tunMode;
  if (patchYaml != null) {
    final patch = File(path.join(dir.path, 'patch.yaml'));
    await patch.writeAsString(patchYaml);
    cfg.core_path_patch = patch.path;
  }
  FlutterVpnService.prepareConfig(
    config: cfg,
    configFilePath: profileFile.path,
  );
  return File(await FlutterVpnService.resolveConfigFile()).readAsString();
}

void main() {
  group('tun section', () {
    const profileWithTun = '''
tun:
  enable: true
  auto-route: true
  stack: system
proxies:
  - name: A
    type: ss
    server: example.com
    port: 443
    cipher: aes-128-gcm
    password: pass
''';

    test('is switched off when TUN mode is off, even if the profile enables it',
        () async {
      final out = await resolveRuntimeConfig(profileWithTun, tunMode: false);
      expect(out, isNot(contains('auto-route')));
      expect(out, isNot(contains('stack: system')));
      expect(RegExp(r'^tun:\n  enable: false', multiLine: true).hasMatch(out),
          isTrue,
          reason: out);
    });

    test('is still enabled when TUN mode is on', () async {
      final out = await resolveRuntimeConfig(profileWithTun, tunMode: true);
      expect(RegExp(r'^tun:', multiLine: true).allMatches(out).length, 1);
      expect(out, contains('enable: true'));
    });
  });

  group('profiles with top-level lists written at column 0', () {
    const profile = '''
proxies:
- name: A
  type: ss
  server: example.com
  port: 443
  cipher: aes-128-gcm
  password: pass
proxy-groups:
- name: G
  type: select
  proxies:
  - A
rules:
- MATCH,G
''';

    test('overwriting rules replaces them without leaking into proxy-groups',
        () async {
      final out = await resolveRuntimeConfig(
        profile,
        patchYaml: '''
overwrite-rules: true
rules:
  - DOMAIN,a.com,DIRECT
  - MATCH,G
''',
      );
      final doc = loadYaml(out) as YamlMap;
      expect(doc['rules'], ['DOMAIN,a.com,DIRECT', 'MATCH,G']);
      final groups = doc['proxy-groups'] as YamlList;
      expect(groups.length, 1);
      expect(groups.single, isA<YamlMap>());
    });

    test('prepending patch rules keeps the document valid', () async {
      final out = await resolveRuntimeConfig(
        profile,
        patchYaml: '''
rules:
  - DOMAIN,a.com,DIRECT
''',
      );
      final doc = loadYaml(out) as YamlMap;
      expect(doc['rules'], ['DOMAIN,a.com,DIRECT', 'MATCH,G']);
    });

    test('overwriting proxy-groups does not leak the old groups into proxies',
        () async {
      final out = await resolveRuntimeConfig(
        profile,
        patchYaml: '''
proxy-groups:
  - name: H
    type: select
    proxies:
      - A
''',
      );
      final doc = loadYaml(out) as YamlMap;
      expect((doc['proxies'] as YamlList).length, 1);
      final names = (doc['proxy-groups'] as YamlList).map((g) => g['name']);
      expect(names, contains('H'));
      expect(names, isNot(contains('G')));
    });
  });
}
