import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:libclash_vpn_service/vpn_service.dart';

void main() {
  group('isCoreProcessName', () {
    test('accepts the core binary by name or by path', () {
      for (final name in [
        'wmimoService',
        'wmimoService.exe',
        '/usr/local/share/wmimo/wmimoService',
        r'C:\Program Files\Wmimo\data\flutter_assets\wmimoService.exe',
        'WMIMOSERVICE.EXE',
        'wmimoService\n',
      ]) {
        expect(FlutterVpnService.isCoreProcessName(name), isTrue, reason: name);
      }
    });

    test('rejects other programs and unknown processes', () {
      for (final name in [
        null,
        '',
        'firefox',
        'chrome.exe',
        'sleep',
        'wmimo',
        'wmimoService-helper',
        '/home/user/wmimoService/bin/other',
      ]) {
        expect(FlutterVpnService.isCoreProcessName(name), isFalse,
            reason: '$name');
      }
    });
  });

  group('cleanupOrphanedCore', () {
    // A stale PID file can name any process after a reboot. The cleanup must
    // leave a process that is not the core alone, and still remove the file.
    test('does not kill an unrelated process that reuses the PID', () async {
      final dir = await Directory.systemTemp.createTemp('wmimo-pid-test');
      final bystander = await Process.start('sleep', ['30']);
      addTearDown(() async {
        bystander.kill(ProcessSignal.sigkill);
        await dir.delete(recursive: true);
      });
      final pidFile = File('${dir.path}/wmimoService.pid');
      await pidFile.writeAsString('${bystander.pid}');

      await FlutterVpnService.cleanupOrphanedCore(dir.path);

      final exited = bystander.exitCode
          .then<bool>((_) => true)
          .timeout(const Duration(milliseconds: 700), onTimeout: () => false);
      expect(await exited, isFalse, reason: 'sleep must still be running');
      expect(await pidFile.exists(), isFalse);
    }, skip: Platform.isWindows || Platform.isAndroid || Platform.isIOS);
  });
}
