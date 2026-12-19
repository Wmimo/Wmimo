import 'package:flutter_test/flutter_test.dart';
import 'package:libclash_vpn_service/vpn_service.dart';

void main() {
  group('proxyUrlMatches', () {
    test('accepts the address Wmimo writes', () {
      expect(
        FlutterVpnService.proxyUrlMatches('http://127.0.0.1:7890', null, 7890),
        isTrue,
      );
      expect(
        FlutterVpnService.proxyUrlMatches(
          'http://127.0.0.1:7890\n',
          '127.0.0.1',
          7890,
        ),
        isTrue,
      );
      expect(
        FlutterVpnService.proxyUrlMatches("'http://127.0.0.1:7890'", null, 7890),
        isTrue,
      );
      expect(
        FlutterVpnService.proxyUrlMatches('127.0.0.1 7890', null, 7890),
        isTrue,
      );
    });

    test('rejects a proxy on another port', () {
      expect(
        FlutterVpnService.proxyUrlMatches('http://proxy.corp:8080', null, 7890),
        isFalse,
      );
      expect(
        FlutterVpnService.proxyUrlMatches('http://127.0.0.1:17890', null, 7890),
        isFalse,
      );
      expect(
        FlutterVpnService.proxyUrlMatches('http://127.0.0.1:78901', null, 7890),
        isFalse,
      );
      expect(FlutterVpnService.proxyUrlMatches('', null, 7890), isFalse);
    });

    test('rejects a different host when one is required', () {
      expect(
        FlutterVpnService.proxyUrlMatches(
          'http://10.0.0.5:7890',
          '127.0.0.1',
          7890,
        ),
        isFalse,
      );
    });
  });
}
