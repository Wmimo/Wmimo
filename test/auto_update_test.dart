import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/auto_update_manager.dart';
import 'package:wmimo/app/utils/crypto_utils.dart';
import 'package:wmimo/app/utils/http_utils.dart';
import 'package:wmimo/app/utils/version_compare_utils.dart';

class _RealHttpOverrides extends HttpOverrides {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('VersionCompareUtils Tests', () {
    test('Identifies identical semantic versions', () {
      expect(VersionCompareUtils.compareVersion('1.1.6', '1.1.6'), 0);
      expect(VersionCompareUtils.compareVersion('v1.1.6', '1.1.6'), 0);
      expect(VersionCompareUtils.compareVersion('1.1.6', 'V1.1.6'), 0);
    });

    test('Compares major/minor/patch versions correctly', () {
      expect(VersionCompareUtils.compareVersion('1.1.5', '1.1.6'), -1);
      expect(VersionCompareUtils.compareVersion('1.1.6', '1.1.5'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.0', '1.1.9'), 1);
      expect(VersionCompareUtils.compareVersion('2.0.0', '1.9.9'), 1);
      expect(VersionCompareUtils.compareVersion('1.1.6.1', '1.1.6'), 1);
    });

    test('Compares build numbers correctly when base versions are identical', () {
      // Hotfix build number bumps (Flutter/Android versionCode)
      expect(VersionCompareUtils.compareVersion('1.1.6+1429', '1.1.6+1430'), -1);
      expect(VersionCompareUtils.compareVersion('1.1.6+1430', '1.1.6+1429'), 1);
      expect(VersionCompareUtils.compareVersion('1.1.6+1429', '1.1.6+1429'), 0);
      expect(VersionCompareUtils.compareVersion('1.1.6', '1.1.6+1429'), -1);
      expect(VersionCompareUtils.compareVersion('1.1.6+1429', '1.1.6'), 1);

      // 4-part dot notation build numbers (e.g. 1.1.13.1436 vs 1.1.13.1437 vs 1.1.14.1501 vs 1.2.0.1501)
      expect(VersionCompareUtils.compareVersion('1.1.13.1436', '1.1.13.1437'), -1);
      expect(VersionCompareUtils.compareVersion('1.1.13.1437', '1.1.13.1436'), 1);
      expect(VersionCompareUtils.compareVersion('v1.1.13.1436', 'v1.1.13.1437'), -1);
      expect(VersionCompareUtils.compareVersion('1.1.13.1437', '1.1.13.1437'), 0);
      expect(VersionCompareUtils.compareVersion('1.1.13', '1.1.13.1437'), -1);
      expect(VersionCompareUtils.compareVersion('1.1.13.1437', '1.1.14.1501'), -1);
      expect(VersionCompareUtils.compareVersion('v1.1.14.1501', '1.1.13.1437'), 1);
      expect(VersionCompareUtils.compareVersion('1.1.14.1501', '1.1.14.1501'), 0);
      expect(VersionCompareUtils.compareVersion('1.1.14.1501', '1.2.0.1501'), -1);
      expect(VersionCompareUtils.compareVersion('1.2.0.1501', '1.2.0.1502'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.0.1502', '1.2.0.1501'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.0.1502', '1.2.1.1503'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.1.1503', '1.2.0.1502'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.1.1503', '1.2.1.1503'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.1.1503', '1.2.2.1504'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.2.1504', '1.2.1.1503'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.2.1504', '1.2.2.1504'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.2.1504', '1.2.3.1505'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.3.1505', '1.2.2.1504'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.3.1505', '1.2.3.1505'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.3.1505', '1.2.4.1506'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.4.1506', '1.2.3.1505'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.4.1506', '1.2.4.1506'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.4.1506', '1.2.5.1507'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.5.1507', '1.2.4.1506'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.5.1507', '1.2.5.1507'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.5.1507', '1.2.6.1508'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.6.1508', '1.2.5.1507'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.6.1508', '1.2.6.1508'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.6.1508', '1.2.7.1509'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.7.1509', '1.2.6.1508'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.7.1509', '1.2.7.1509'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.7.1509', '1.2.8.1510'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.8.1510', '1.2.7.1509'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.8.1510', '1.2.8.1510'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.8.1510', '1.2.9.1511'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.9.1511', '1.2.8.1510'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.9.1511', '1.2.9.1511'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.9.1511', '1.2.10.1512'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.10.1512', '1.2.9.1511'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.10.1512', '1.2.10.1512'), 0);
      expect(VersionCompareUtils.compareVersion('1.2.10.1512', '1.2.11.1513'), -1);
      expect(VersionCompareUtils.compareVersion('v1.2.11.1513', '1.2.10.1512'), 1);
      expect(VersionCompareUtils.compareVersion('1.2.11.1513', '1.2.11.1513'), 0);
    });

    test('Semantic version changes take precedence over build numbers', () {
      expect(VersionCompareUtils.compareVersion('1.1.7+1', '1.1.6+9999'), 1);
      expect(VersionCompareUtils.compareVersion('1.1.6+9999', '1.1.7+1'), -1);
    });
  });

  group('AutoUpdateCheckVersion Extension Tests', () {
    test('Returns correct extension for current OS', () {
      final config = AutoUpdateCheckVersion();
      final ext = config.getExtension();
      if (Platform.isWindows) {
        expect(ext, '.exe');
      } else if (Platform.isAndroid) {
        expect(ext, '.apk');
      } else if (Platform.isMacOS) {
        expect(ext, '.dmg');
      } else if (Platform.isLinux) {
        expect(['.pkg.tar.zst', '.deb', '.rpm', '.AppImage'], contains(ext));
      }
    });

    test('Parses extension from url correctly', () {
      final config = AutoUpdateCheckVersion();
      config.url = 'https://github.com/Wmimo/Wmimo/releases/download/v1.3.7.1523/Wmimo-Linux-x64-v1.3.7.1523.pkg.tar.zst';
      expect(config.getExtension(), '.pkg.tar.zst');

      config.url = 'https://github.com/Wmimo/Wmimo/releases/download/v1.3.7.1523/Wmimo-Linux-x64-v1.3.7.1523.deb';
      expect(config.getExtension(), '.deb');

      config.url = 'https://github.com/Wmimo/Wmimo/releases/download/v1.3.7.1523/Wmimo-Linux-x64-v1.3.7.1523.rpm';
      expect(config.getExtension(), '.rpm');

      config.url = 'https://github.com/Wmimo/Wmimo/releases/download/v1.3.7.1523/Wmimo-Linux-x64-v1.3.7.1523.AppImage';
      expect(config.getExtension(), '.AppImage');
    });
  });

  group('Desktop Architecture ABI Detection Tests', () {
    test('Populates ABIs correctly on desktop platforms', () async {
      await VPNService.initABI();
      final abis = VPNService.getABIs();
      expect(abis.isNotEmpty, isTrue);
      if (Platform.isWindows) {
        expect(abis.contains('x64') || abis.contains('arm64'), isTrue);
      }
    });
  });

  group('CryptoUtils Isolate SHA-256 Tests', () {
    test('Computes accurate SHA-256 on background isolate and handles missing file', () async {
      final tempDir = await Directory.systemTemp.createTemp('wmimo_sha256_test_');
      try {
        final missingHash = await CryptoUtils.getFileSha256('${tempDir.path}/missing.bin');
        expect(missingHash, isNull);

        final payload = List<int>.generate(256 * 1024, (i) => i % 251);
        final file = File('${tempDir.path}/sample.bin');
        await file.writeAsBytes(payload);

        final expected = sha256.convert(payload).toString();
        final actual = await CryptoUtils.getFileSha256(file.path);
        expect(actual, expected);
      } finally {
        await tempDir.delete(recursive: true);
      }
    });
  });

  group('HttpUtils Streaming Download Tests', () {
    test('Streams file with progress updates', () async {
      await HttpOverrides.runWithHttpOverrides(() async {
        final tempDir = await Directory.systemTemp.createTemp('wmimo_dl_ok_');
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        try {
          final payload = List<int>.generate(128 * 1024, (i) => i % 256);
          server.listen((request) async {
            request.response.statusCode = HttpStatus.ok;
            request.response.contentLength = payload.length;
            request.response.add(payload.sublist(0, 64 * 1024));
            await request.response.flush();
            await Future<void>.delayed(const Duration(milliseconds: 20));
            request.response.add(payload.sublist(64 * 1024));
            await request.response.close();
          });

          final targetPath = '${tempDir.path}/downloaded.bin';
          final progressEvents = <int>[];
          int observedTotal = -1;
          final res = await HttpUtils.httpDownload(
            Uri.parse('http://127.0.0.1:${server.port}/pkg.bin'),
            targetPath,
            null,
            'WmimoTest/1.0',
            false,
            const Duration(seconds: 5),
            onProgress: (received, total) {
              progressEvents.add(received);
              observedTotal = total;
            },
          );

          expect(res.error, isNull);
          expect(observedTotal, payload.length);
          expect(progressEvents.last, payload.length);
          expect(await File(targetPath).readAsBytes(), payload);
        } finally {
          await server.close(force: true);
          await tempDir.delete(recursive: true);
        }
      }, _RealHttpOverrides());
    });

    test('Cancels active download immediately via HttpCancelToken', () async {
      await HttpOverrides.runWithHttpOverrides(() async {
        final tempDir = await Directory.systemTemp.createTemp('wmimo_dl_cancel_');
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        final firstChunkSent = Completer<void>();
        try {
          server.listen((request) async {
            request.response.statusCode = HttpStatus.ok;
            request.response.contentLength = 10 * 1024 * 1024;
            request.response.add(List<int>.filled(16 * 1024, 42));
            await request.response.flush();
            if (!firstChunkSent.isCompleted) {
              firstChunkSent.complete();
            }
            // Keep stream open until client cancels
            await Future<void>.delayed(const Duration(seconds: 10));
            try {
              await request.response.close();
            } catch (_) {}
          });

          final cancelToken = HttpCancelToken();
          final targetPath = '${tempDir.path}/cancelled.bin';
          final downloadFuture = HttpUtils.httpDownload(
            Uri.parse('http://127.0.0.1:${server.port}/slow.bin'),
            targetPath,
            null,
            'WmimoTest/1.0',
            false,
            const Duration(seconds: 10),
            cancelToken: cancelToken,
          );

          await firstChunkSent.future;
          await Future<void>.delayed(const Duration(milliseconds: 20));
          cancelToken.cancel();

          final res = await downloadFuture.timeout(const Duration(seconds: 3));
          expect(res.error, isNotNull);
          expect(res.error!.message, contains('cancelled'));
        } finally {
          await server.close(force: true);
          await tempDir.delete(recursive: true);
        }
      }, _RealHttpOverrides());
    });

    test('Triggers idle timeout cleanly when stream stalls mid-transfer', () async {
      await HttpOverrides.runWithHttpOverrides(() async {
        final tempDir = await Directory.systemTemp.createTemp('wmimo_dl_timeout_');
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        try {
          server.listen((request) async {
            request.response.statusCode = HttpStatus.ok;
            request.response.contentLength = 1024 * 1024;
            request.response.add(List<int>.filled(4096, 7));
            await request.response.flush();
            await Future<void>.delayed(const Duration(seconds: 5));
            try {
              await request.response.close();
            } catch (_) {}
          });

          final targetPath = '${tempDir.path}/stalled.bin';
          final res = await HttpUtils.httpDownload(
            Uri.parse('http://127.0.0.1:${server.port}/stall.bin'),
            targetPath,
            null,
            'WmimoTest/1.0',
            false,
            const Duration(seconds: 5),
            idleTimeout: const Duration(milliseconds: 300),
          ).timeout(const Duration(seconds: 3));

          expect(res.error, isNotNull);
          expect(res.error!.message, contains('timeout'));
        } finally {
          await server.close(force: true);
          await tempDir.delete(recursive: true);
        }
      }, _RealHttpOverrides());
    });
  });

  group('AutoUpdateDownloadProgress Tests', () {
    test('Computes clamped fraction safely', () {
      const unknown = AutoUpdateDownloadProgress(
        stage: AutoUpdateDownloadStage.downloading,
        receivedBytes: 1024,
        totalBytes: -1,
      );
      expect(unknown.fraction, isNull);

      const half = AutoUpdateDownloadProgress(
        stage: AutoUpdateDownloadStage.downloading,
        receivedBytes: 50,
        totalBytes: 100,
      );
      expect(half.fraction, 0.5);

      const overflow = AutoUpdateDownloadProgress(
        stage: AutoUpdateDownloadStage.downloading,
        receivedBytes: 150,
        totalBytes: 100,
      );
      expect(overflow.fraction, 1.0);
    });
  });
}
