import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/modules/auto_update_manager.dart';

void main() {
  group('fileMatchesSha256', () {
    late Directory dir;
    late File pkg;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('wmimo_update_sha_');
      pkg = File(path.join(dir.path, '1.0.0.deb'));
      await pkg.writeAsString('synthetic installer');
    });

    tearDown(() async {
      if (await dir.exists()) await dir.delete(recursive: true);
    });

    test('accepts the matching digest in any case', () async {
      final digest = sha256.convert(await pkg.readAsBytes()).toString();
      expect(await AutoUpdateManager.fileMatchesSha256(pkg.path, digest), isTrue);
      expect(
        await AutoUpdateManager.fileMatchesSha256(
          pkg.path,
          ' ${digest.toUpperCase()}\n',
        ),
        isTrue,
      );
    });

    test('never verifies without a published checksum', () async {
      expect(await AutoUpdateManager.fileMatchesSha256(pkg.path, ''), isFalse);
      expect(await AutoUpdateManager.fileMatchesSha256(pkg.path, '  '), isFalse);
    });

    test('rejects a different digest and a missing file', () async {
      expect(
        await AutoUpdateManager.fileMatchesSha256(pkg.path, 'ab' * 32),
        isFalse,
      );
      expect(
        await AutoUpdateManager.fileMatchesSha256(
          path.join(dir.path, 'missing'),
          'ab' * 32,
        ),
        isFalse,
      );
    });
  });

  group('isWithinCheckInterval', () {
    final now = DateTime.utc(2027, 3, 1, 12);
    const interval = Duration(hours: 3);

    test('skips a recent check and runs an old one', () {
      expect(
        AutoUpdateManager.isWithinCheckInterval(
          now.subtract(const Duration(hours: 1)),
          now,
          interval,
        ),
        isTrue,
      );
      expect(
        AutoUpdateManager.isWithinCheckInterval(
          now.subtract(const Duration(hours: 4)),
          now,
          interval,
        ),
        isFalse,
      );
    });

    test('treats a timestamp in the future as expired', () {
      expect(
        AutoUpdateManager.isWithinCheckInterval(
          now.add(const Duration(hours: 16)),
          now,
          interval,
        ),
        isFalse,
      );
      expect(
        AutoUpdateManager.isWithinCheckInterval(
          now.add(const Duration(days: 900)),
          now,
          interval,
        ),
        isFalse,
      );
    });
  });

  group('isStaleInstallerName', () {
    test('matches finished and interrupted installers', () {
      expect(AutoUpdateManager.isStaleInstallerName('1.4.11.exe', '.exe'), isTrue);
      expect(
        AutoUpdateManager.isStaleInstallerName('1.4.11.exe.tmp', '.exe'),
        isTrue,
      );
      expect(
        AutoUpdateManager.isStaleInstallerName('Wmimo-2.0.0.AppImage.tmp', '.appimage'),
        isTrue,
      );
    });

    test('leaves unrelated files alone', () {
      expect(AutoUpdateManager.isStaleInstallerName('notes.txt', '.exe'), isFalse);
      expect(AutoUpdateManager.isStaleInstallerName('other.exe', '.exe'), isFalse);
      expect(AutoUpdateManager.isStaleInstallerName('1.4.11.zip.tmp', '.exe'), isFalse);
    });
  });
}
