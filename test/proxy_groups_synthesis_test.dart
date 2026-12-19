import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/utils/proxy_node_loader.dart';
import 'package:yaml/yaml.dart';

void main() {
  const proxies = '''
proxies:
  - name: HK-1
    type: ss
    server: example.com
    port: 443
    cipher: aes-128-gcm
    password: pass
''';

  Future<String> synthesize(String profile) async {
    final dir = await Directory.systemTemp.createTemp('wmimo_groups_');
    addTearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });
    final file = File(path.join(dir.path, 'p.yaml'));
    await file.writeAsString(profile);
    await ProxyNodeLoader.ensureProfileHasProxyGroups(file.path);
    return file.readAsString();
  }

  for (final empty in ['proxy-groups: []', 'proxy-groups:', 'proxy-groups: null', "'proxy-groups': ~  # none"]) {
    test('replaces an empty `$empty` instead of adding a second key', () async {
      final out = await synthesize('$proxies$empty\nrules:\n  - MATCH,DIRECT\n');
      expect(RegExp(r'''^["']?proxy-groups["']?\s*:''', multiLine: true)
              .allMatches(out)
              .length,
          1,
          reason: out);
      final doc = loadYaml(out) as YamlMap;
      expect((doc['proxy-groups'] as YamlList).isNotEmpty, isTrue);
      expect(doc['rules'], ['MATCH,DIRECT']);
    });
  }

  test('a profile without the key still gets groups', () async {
    final out = await synthesize('${proxies}rules:\n  - MATCH,DIRECT\n');
    final doc = loadYaml(out) as YamlMap;
    expect((doc['proxy-groups'] as YamlList).isNotEmpty, isTrue);
  });

  test('existing groups are left alone', () async {
    const text = '''${proxies}proxy-groups:
  - name: G
    type: select
    proxies:
      - HK-1
''';
    expect(await synthesize(text), text);
  });
}
