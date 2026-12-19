import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/utils/subscription_converter.dart';

String _link(Map<String, dynamic> json) =>
    'vmess://${base64.encode(utf8.encode(jsonEncode(json)))}';

Map<String, dynamic> _base(Map<String, dynamic> extra) => {
      'v': '2',
      'ps': 'node',
      'add': 'example.com',
      'port': '443',
      'id': '11111111-1111-1111-1111-111111111111',
      'aid': '0',
      ...extra,
    };

void main() {
  test('tcp with HTTP header obfuscation keeps its http-opts', () {
    final node = SubscriptionConverter.parseNodeUri(
      _link(_base({'net': 'tcp', 'type': 'http', 'host': 'x.com', 'path': '/a'})),
    )!;
    expect(node['network'], 'http');
    final opts = node['http-opts'] as Map;
    expect(opts['path'], ['/a']);
    expect((opts['headers'] as Map)['Host'], ['x.com']);
  });

  test('plain tcp stays plain tcp', () {
    final node = SubscriptionConverter.parseNodeUri(
      _link(_base({'net': 'tcp', 'type': 'none'})),
    )!;
    expect(node.containsKey('network'), isFalse);
    expect(node.containsKey('http-opts'), isFalse);
  });

  test('net http with type http is still accepted', () {
    final node = SubscriptionConverter.parseNodeUri(
      _link(_base({'net': 'http', 'type': 'http', 'host': 'y.com'})),
    )!;
    expect(node['network'], 'http');
  });
}
