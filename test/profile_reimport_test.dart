import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/modules/profile_manager.dart';

const _valid = '''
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

void main() {
  late Directory dir;
  late String savePath;
  late String stagedPath;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('wmimo_reimport_');
    savePath = path.join(dir.path, '123.yaml');
    stagedPath = '$savePath.new';
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  test('an invalid re-import leaves the existing profile untouched', () async {
    await File(savePath).writeAsString(_valid);
    await File(stagedPath).writeAsString('<!DOCTYPE html><html>challenge</html>');

    final err = await ProfileManager.stageDownloadedProfile(stagedPath, savePath);

    expect(err, isNotNull);
    expect(await File(savePath).readAsString(), _valid);
    expect(File(stagedPath).existsSync(), isFalse);
  });

  test('a valid re-import replaces the existing profile', () async {
    await File(savePath).writeAsString('proxies: []\n# old\n');
    await File(stagedPath).writeAsString(_valid);

    final err = await ProfileManager.stageDownloadedProfile(stagedPath, savePath);

    expect(err, isNull);
    expect(await File(savePath).readAsString(), contains('name: A'));
    expect(File(stagedPath).existsSync(), isFalse);
  });

  test('a first import creates the profile and keeps no staging leftovers',
      () async {
    await File(stagedPath).writeAsString(_valid);

    final err = await ProfileManager.stageDownloadedProfile(stagedPath, savePath);

    expect(err, isNull);
    expect(File(savePath).existsSync(), isTrue);
    expect(
      dir.listSync().map((e) => path.basename(e.path)).where((n) => n.contains('.new')),
      isEmpty,
    );
  });

  test('an invalid first import leaves nothing behind', () async {
    await File(stagedPath).writeAsString('<html>nope</html>');

    final err = await ProfileManager.stageDownloadedProfile(stagedPath, savePath);

    expect(err, isNotNull);
    expect(dir.listSync(), isEmpty);
  });
}
