import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/modules/auto_update_manager.dart';
import 'package:wmimo/app/utils/auto_update_utils.dart';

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

  group('pickGithubRelease', () {
    Map<String, dynamic> release(String tag, {bool pre = false, bool draft = false}) =>
        {'tag_name': tag, 'prerelease': pre, 'draft': draft};

    test('beta channel takes a stable release that is newer than the beta', () {
      final picked = AutoupdateUtils.pickGithubRelease([
        release('v1.4.12'),
        release('v1.4.12-beta.2', pre: true),
        release('v1.4.11'),
      ], preferPrerelease: true);
      expect(picked?['tag_name'], 'v1.4.12');
    });

    test('beta channel takes the newest prerelease when it is ahead', () {
      final picked = AutoupdateUtils.pickGithubRelease([
        release('v1.5.0-beta.1', pre: true),
        release('v1.4.12'),
      ], preferPrerelease: true);
      expect(picked?['tag_name'], 'v1.5.0-beta.1');
    });

    test('stable channel ignores prereleases and drafts', () {
      final picked = AutoupdateUtils.pickGithubRelease([
        release('v1.5.0-beta.1', pre: true),
        release('v9.9.9', draft: true),
        release('v1.4.12'),
      ]);
      expect(picked?['tag_name'], 'v1.4.12');
    });

    test('returns null when there is nothing to offer', () {
      expect(AutoupdateUtils.pickGithubRelease([]), isNull);
      expect(
        AutoupdateUtils.pickGithubRelease([release('v1.0.0', draft: true)]),
        isNull,
      );
    });
  });
}
