import 'dart:convert';
import 'dart:io';

import 'package:board_service/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/utils/backup_and_sync_utils.dart';

void main() {
  tearDown(() {
    Crypto.setDefaultKey(Crypto.legacyDefaultKey);
    Crypto.takeLegacyDecryptUsed();
  });

  group('Security hardening', () {
    test('AndroidManifest disables backup and restricts automation to signature', () {
      final manifest =
          File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
      expect(manifest, contains('android:allowBackup="false"'));
      expect(manifest, contains('android:dataExtractionRules="@xml/data_extraction_rules"'));
      expect(
        manifest,
        contains(
          'android:name="com.wmimo.app.permission.AUTOMATION" android:protectionLevel="signature"',
        ),
      );
      expect(
        File('android/app/src/main/res/xml/data_extraction_rules.xml').existsSync(),
        isTrue,
      );
    });

    test('scheme handler always confirms connect/disconnect/reconnect', () {
      final source = File('lib/screens/scheme_handler.dart').readAsStringSync();
      expect(source, contains('_confirmExternalVpnAction'));
      expect(source, isNot(contains('if (!background)')));
    });

    test('device-bound Crypto decrypts legacy ciphertext and portable backup stays restorable', () async {
      const secret = 'webdav-secret-value';
      Crypto.setDefaultKey(Crypto.legacyDefaultKey);
      final legacyCipher = Crypto.encrypt(secret);
      expect(legacyCipher, startsWith('WMIMO_ENC_V2:'));

      Crypto.setDefaultKey('device-install-id-aaa');
      expect(Crypto.decrypt(legacyCipher), equals(secret));
      expect(Crypto.takeLegacyDecryptUsed(), isTrue);

      final deviceCipher = Crypto.encrypt(secret);
      expect(Crypto.decrypt(deviceCipher), equals(secret));
      expect(Crypto.decryptWithKey(deviceCipher, Crypto.legacyDefaultKey), isEmpty);

      final tempDir = await Directory.systemTemp.createTemp('wmimo_portable_backup_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final settingFile = File(path.join(tempDir.path, 'setting.json'));
      await settingFile.writeAsString(jsonEncode({
        'webdav': {
          'url': 'https://dav.example.com',
          'user': 'alice',
          'password': deviceCipher,
        },
      }));

      final staged = await BackupAndSyncUtils.materializePortableBackupFile(
        settingFile.path,
        path.join(tempDir.path, 'stage'),
      );
      final stagedMap =
          jsonDecode(await File(staged).readAsString()) as Map<String, dynamic>;
      final portablePassword =
          (stagedMap['webdav'] as Map)['password'] as String;
      expect(
        Crypto.decryptWithKey(portablePassword, Crypto.legacyDefaultKey),
        equals(secret),
      );

      Crypto.setDefaultKey('another-device-id-bbb');
      expect(Crypto.decrypt(portablePassword), equals(secret));
      expect(Crypto.takeLegacyDecryptUsed(), isTrue);
    });

    test('portable backup fails closed when a secret cannot be decrypted', () async {
      Crypto.setDefaultKey('device-install-id-aaa');
      final deviceCipher = Crypto.encrypt('webdav-secret-value');
      Crypto.setDefaultKey('another-device-id-bbb');

      final tempDir = await Directory.systemTemp.createTemp('wmimo_portable_fail_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final settingFile = File(path.join(tempDir.path, 'setting.json'));
      await settingFile.writeAsString(jsonEncode({
        'webdav': {
          'url': 'https://dav.example.com',
          'user': 'alice',
          'password': deviceCipher,
        },
      }));

      expect(
        () => BackupAndSyncUtils.materializePortableBackupFile(
          settingFile.path,
          path.join(tempDir.path, 'stage'),
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('device key bind requires a persisted DID and watchdog reports disconnect', () {
      final cryptoKey = File('lib/app/utils/crypto_device_key.dart').readAsStringSync();
      expect(cryptoKey, contains('Did.isPersisted'));

      final did = File('lib/app/utils/did.dart').readAsStringSync();
      expect(did, contains('wmimo_device_id'));
      expect(did, contains('_persistDid'));

      final watchdog = File('lib/app/modules/core_watchdog.dart').readAsStringSync();
      expect(watchdog, contains('FlutterVpnServiceState.disconnected'));
      expect(
        watchdog,
        contains('VPNService.notifyStateChanged(FlutterVpnServiceState.disconnected)'),
      );
    });

    test('fallback and packaging versions match pubspec 1.5.3+1604', () {
      expect(
        File('lib/app/utils/app_utils.dart').readAsStringSync(),
        contains('kDefaultFallbackVersion = "1.5.3.1604"'),
      );
      expect(
        File('linux/packaging/arch/PKGBUILD').readAsStringSync(),
        contains('pkgver=1.5.3.1604'),
      );
      expect(
        File('packaging/windows/setup.iss').readAsStringSync(),
        contains('#define MyAppVersion "1.5.3.1604"'),
      );
      expect(
        File('windows/runner/Runner.rc').readAsStringSync(),
        contains('VERSION_AS_STRING "1.5.3.1604"'),
      );
    });
  });
}
