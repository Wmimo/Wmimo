import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/modules/clash_setting_manager.dart';
import 'package:wmimo/app/modules/setting_manager.dart';

void main() {
  late Directory dir;
  late String file;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('wmimo_clash_setting_');
    file = path.join(dir.path, 'service_core_setting.json');
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  String settingsJson(int port) {
    final map = ClashSettingManager.defaultConfig().toJson();
    map['mixed-port'] = port;
    return jsonEncode(map);
  }

  test('reads a healthy settings file', () async {
    await SettingManager.writeConfigFileAtomic(file, settingsJson(7001));
    final setting = await ClashSettingManager.readSettingFile(file);
    expect(setting?.MixedPort, 7001);
  });

  test('recovers the previous settings when the main file was cut off',
      () async {
    await SettingManager.writeConfigFileAtomic(file, settingsJson(7002));
    // A crash between truncating and rewriting leaves an empty main file.
    await File(file).writeAsString('');
    final setting = await ClashSettingManager.readSettingFile(file);
    expect(setting?.MixedPort, 7002);

    await File(file).writeAsString('{"mixed-port": 70');
    final again = await ClashSettingManager.readSettingFile(file);
    expect(again?.MixedPort, 7002);
  });

  test('returns null instead of defaults when nothing is readable', () async {
    await File(file).writeAsString('not json');
    expect(await ClashSettingManager.readSettingFile(file), isNull);
    expect(
      await ClashSettingManager.readSettingFile(path.join(dir.path, 'x.json')),
      isNull,
    );
  });

  test('preserves perApp even when optional extension sub-maps were stripped',
      () async {
    final map = ClashSettingManager.defaultConfig().toJson();
    final ext = map['extension'] as Map<String, dynamic>;
    ext.remove('geo-rule-set');
    final tun = ext['tun'] as Map<String, dynamic>;
    tun.remove('http_proxy');
    tun['per_app'] = {
      'enable': true,
      'white_list': true,
      'package_ids': ['com.example.app1', 'com.example.app2'],
    };
    await SettingManager.writeConfigFileAtomic(file, jsonEncode(map));
    final setting = await ClashSettingManager.readSettingFile(file);
    expect(setting, isNotNull);
    expect(setting!.Extension?.Tun.perApp.Enable, isTrue);
    expect(setting.Extension?.Tun.perApp.WhiteList, isTrue);
    expect(
      setting.Extension?.Tun.perApp.PackageIds,
      ['com.example.app1', 'com.example.app2'],
    );
  });
}
