import 'dart:convert';
import 'package:yaml_writer/yaml_writer.dart';

class SubscriptionConverter {
  /// Safely decode Base64 string with automatic padding and URL-safe handling
  static String? safeBase64Decode(String input) {
    var sanitized = input.trim().replaceAll('\r', '').replaceAll('\n', '').replaceAll(' ', '');
    if (sanitized.isEmpty) return null;
    
    // Replace URL-safe characters
    sanitized = sanitized.replaceAll('-', '+').replaceAll('_', '/');
    
    // Add missing padding
    final remainder = sanitized.length % 4;
    if (remainder > 0) {
      sanitized += '=' * (4 - remainder);
    }

    try {
      final bytes = base64.decode(sanitized);
      return utf8.decode(bytes, allowMalformed: true);
    } catch (_) {
      try {
        final bytes = base64Decode(sanitized);
        return latin1.decode(bytes);
      } catch (_) {
        return null;
      }
    }
  }

  static String _safeDecodeComponent(String input) {
    if (input.isEmpty) return input;
    try {
      return Uri.decodeComponent(input);
    } catch (_) {
      return input;
    }
  }

  /// Check if the content is a standard Clash YAML containing 'proxies' or 'proxy-providers'
  static bool isClashYaml(String content) {
    final trimmed = content.trimLeft();
    if (trimmed.isEmpty) {
      return false;
    }
    final prefix = (trimmed.length > 16 ? trimmed.substring(0, 16) : trimmed)
        .toLowerCase();
    if (prefix.startsWith('<!doctype') || prefix.startsWith('<html')) {
      return false;
    }

    final rootKeyRegex = RegExp(
      r'''^(["']?)(proxies|proxy-providers)\1\s*:(.*)$''',
      multiLine: true,
    );
    for (final match in rootKeyRegex.allMatches(content)) {
      final key = match.group(2);
      var inline = (match.group(3) ?? '').trim();
      if (inline.startsWith('#')) {
        inline = '';
      } else {
        inline = inline.replaceFirst(RegExp(r'\s+#.*$'), '').trim();
      }
      if (inline.isNotEmpty) {
        final lowerInline = inline.toLowerCase();
        if (lowerInline != '[]' &&
            lowerInline != '{}' &&
            lowerInline != 'null' &&
            lowerInline != '~') {
          return true;
        }
        continue;
      }

      int pos = match.end;
      while (pos < content.length) {
        final nl = content.indexOf('\n', pos);
        final lineEnd = nl == -1 ? content.length : nl;
        final rawLine = content.substring(pos, lineEnd);
        pos = nl == -1 ? content.length : nl + 1;

        final lineTrimmed = rawLine.trim();
        if (lineTrimmed.isEmpty || lineTrimmed.startsWith('#')) {
          continue;
        }
        if (key == 'proxies') {
          if (!lineTrimmed.startsWith('---') &&
              RegExp(r'^\s*-(?:\s+\S|\s*$)').hasMatch(rawLine)) {
            return true;
          }
        } else if (key == 'proxy-providers') {
          if (RegExp(r'^\s+[^#\s][^:]*:').hasMatch(rawLine)) {
            return true;
          }
        }
        break;
      }
    }

    if (trimmed.startsWith('{') &&
        (trimmed.contains('"proxies"') || trimmed.contains('"proxy-providers"'))) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map) {
          if (decoded['proxies'] is List &&
              (decoded['proxies'] as List).isNotEmpty) {
            return true;
          }
          if (decoded['proxy-providers'] is Map &&
              (decoded['proxy-providers'] as Map).isNotEmpty) {
            return true;
          }
        }
      } catch (_) {}
    }

    return false;
  }

  /// Parse a single node URI into a Clash proxy Map
  static Map<String, dynamic>? parseNodeUri(String rawLine) {
    var line = rawLine.trim();
    if (line.isEmpty || line.startsWith('#')) return null;

    try {
      if (line.startsWith('vmess://')) {
        return _parseVmess(line);
      } else if (line.startsWith('vless://')) {
        return _parseVless(line);
      } else if (line.startsWith('ss://')) {
        return _parseShadowsocks(line);
      } else if (line.startsWith('trojan://')) {
        return _parseTrojan(line);
      } else if (line.startsWith('hysteria2://') || line.startsWith('hy2://')) {
        return _parseHysteria2(line);
      } else if (line.startsWith('hysteria://')) {
        return _parseHysteria(line);
      } else if (line.startsWith('tuic://')) {
        return _parseTuic(line);
      } else if (line.startsWith('snell://')) {
        return _parseSnell(line);
      }
    } catch (_) {}

    return null;
  }

  /// Parse all node URIs from raw text or decoded Base64 lines
  static List<Map<String, dynamic>> parseAllNodes(String text) {
    final List<Map<String, dynamic>> proxies = [];
    final lines = text.split('\n');

    for (var line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      final node = parseNodeUri(trimmed);
      if (node != null && node['name'] != null && node['server'] != null) {
        // Ensure unique proxy names
        var name = node['name'].toString();
        int count = 1;
        while (proxies.any((p) => p['name'] == name)) {
          name = "${node['name']} ($count)";
          count++;
        }
        node['name'] = name;
        proxies.add(node);
      }
    }

    return proxies;
  }

  /// Convert any subscription format (Base64, raw URIs, or Clash YAML) into a valid Clash YAML
  static String convertToClashYaml(String rawContent) {
    var content = rawContent.trim();
    if (content.isEmpty) return content;

    // 1. If it is already valid Clash YAML with proxies, return as is
    if (isClashYaml(content)) {
      return content;
    }

    // 2. Try parsing directly as multi-line node URIs
    var nodes = parseAllNodes(content);

    // 3. If direct parsing found no nodes, attempt Base64 decode
    if (nodes.isEmpty) {
      final decoded = safeBase64Decode(content);
      if (decoded != null && decoded.isNotEmpty) {
        if (isClashYaml(decoded)) {
          return decoded;
        }
        nodes = parseAllNodes(decoded);
      }
    }

    // If still no nodes parsed, return original content
    if (nodes.isEmpty) {
      return content;
    }

    // 4. Synthesize complete Clash YAML structure with regional groups
    final allProxyNames = nodes.map((e) => e['name'].toString()).toList();
    final List<Map<String, dynamic>> proxyGroups = [];

    // Region classification
    final hkNodes = _filterNodes(allProxyNames, ["香港", "HK", "HONG KONG", "HKG"]);
    final jpNodes = _filterNodes(allProxyNames, ["日本", "JP", "JAPAN", "东京", "大阪", "NRT", "HND", "KIX"]);
    final sgNodes = _filterNodes(allProxyNames, ["新加坡", "SG", "SINGAPORE", "狮城", "SIN"]);
    final twNodes = _filterNodes(allProxyNames, ["台湾", "TW", "TAIWAN", "台北", "TPE"]);
    final usNodes = _filterNodes(allProxyNames, ["美国", "US", "USA", "UNITED STATES", "SJC", "LAX", "JFK"]);
    final krNodes = _filterNodes(allProxyNames, ["韩国", "KR", "KOREA", "首尔", "ICN"]);

    _addRegionGroup(proxyGroups, "🇭🇰 香港节点", hkNodes);
    _addRegionGroup(proxyGroups, "🇯🇵 日本节点", jpNodes);
    _addRegionGroup(proxyGroups, "🇸🇬 新加坡节点", sgNodes);
    _addRegionGroup(proxyGroups, "🇹🇼 台湾节点", twNodes);
    _addRegionGroup(proxyGroups, "🇺🇸 美国节点", usNodes);
    _addRegionGroup(proxyGroups, "🇰🇷 韩国节点", krNodes);

    final autoGroup = <String, dynamic>{
      'name': '自动选择',
      'type': 'url-test',
      'url': 'http://www.gstatic.com/generate_204',
      'interval': 300,
      'tolerance': 50,
      'proxies': List.from(allProxyNames),
    };

    final loadBalanceGroup = <String, dynamic>{
      'name': '负载均衡',
      'type': 'load-balance',
      'strategy': 'round-robin',
      'url': 'http://www.gstatic.com/generate_204',
      'interval': 300,
      'proxies': List.from(allProxyNames),
    };

    final fallbackGroup = <String, dynamic>{
      'name': '故障转移',
      'type': 'fallback',
      'url': 'http://www.gstatic.com/generate_204',
      'interval': 300,
      'proxies': List.from(allProxyNames),
    };

    final selectorProxies = <String>['自动选择', '负载均衡', '故障转移'];
    for (var rg in proxyGroups) {
      selectorProxies.add(rg['name'].toString());
    }
    selectorProxies.addAll(allProxyNames);
    selectorProxies.add('DIRECT');

    final selectGroup = <String, dynamic>{
      'name': '节点选择',
      'type': 'select',
      'proxies': selectorProxies,
    };

    final globalProxies = <String>[
      '节点选择',
      '自动选择',
      '负载均衡',
      '故障转移',
      ...allProxyNames,
      'DIRECT',
    ];
    final globalGroup = <String, dynamic>{
      'name': 'GLOBAL',
      'type': 'select',
      'proxies': globalProxies,
    };

    final fullGroups = [
      selectGroup,
      autoGroup,
      loadBalanceGroup,
      fallbackGroup,
      ...proxyGroups,
      globalGroup,
    ];

    final yamlMap = {
      'port': 7890,
      'socks-port': 7891,
      'allow-lan': true,
      'mode': 'rule',
      'log-level': 'info',
      'external-controller': '127.0.0.1:9090',
      'proxies': nodes,
      'proxy-groups': fullGroups,
      'rules': [
        'GEOIP,LAN,DIRECT,no-resolve',
        'GEOIP,CN,DIRECT',
        'MATCH,节点选择',
      ],
    };

    final yamlWriter = YamlWriter();
    return yamlWriter.write(yamlMap);
  }

  // --- Specific Node Parsers ---

  static Map<String, dynamic>? _parseVmess(String uriStr) {
    final rawBase64 = uriStr.substring('vmess://'.length).trim();
    final jsonStr = safeBase64Decode(rawBase64);
    if (jsonStr == null || jsonStr.isEmpty) return null;

    final json = jsonDecode(jsonStr);
    if (json is! Map) return null;

    final add = json['add']?.toString() ?? "";
    final portVal = json['port'];
    final port = portVal is int ? portVal : (int.tryParse(portVal?.toString() ?? "") ?? 443);
    final id = json['id']?.toString() ?? "";
    final aidVal = json['aid'];
    final aid = aidVal is int ? aidVal : (int.tryParse(aidVal?.toString() ?? "") ?? 0);
    final net = json['net']?.toString() ?? "tcp";
    final type = json['type']?.toString() ?? "none";
    final host = json['host']?.toString() ?? "";
    final path = json['path']?.toString() ?? "";
    final tls = json['tls']?.toString() ?? "";
    final sni = json['sni']?.toString() ?? (host.isNotEmpty ? host : add);
    final ps = json['ps']?.toString() ?? "";
    final scy = json['scy']?.toString() ?? "auto";

    if (add.isEmpty || id.isEmpty) return null;

    final map = <String, dynamic>{
      'name': ps.isNotEmpty ? ps : 'VMess-$add:$port',
      'type': 'vmess',
      'server': add,
      'port': port,
      'uuid': id,
      'alterId': aid,
      'cipher': scy.isNotEmpty ? scy : 'auto',
      'udp': true,
      'tls': tls == 'tls',
      'skip-cert-verify': false,
    };

    if (tls == 'tls' && sni.isNotEmpty) {
      map['servername'] = sni;
    }

    if (net == 'ws' || net == 'httpupgrade') {
      map['network'] = 'ws';
      map['ws-opts'] = {
        'path': path.isNotEmpty ? path : '/',
        if (host.isNotEmpty) 'headers': {'Host': host},
        if (net == 'httpupgrade') 'v2ray-http-upgrade': true,
        if (net == 'httpupgrade') 'v2ray-http-upgrade-fast-open': false,
      };
    } else if (net == 'grpc') {
      map['network'] = 'grpc';
      map['grpc-opts'] = {
        'grpc-service-name': path,
      };
    } else if (net == 'h2') {
      map['network'] = 'h2';
      map['h2-opts'] = {
        'path': path.isNotEmpty ? path : '/',
        if (host.isNotEmpty) 'host': [host],
      };
    } else if ((net == 'tcp' || net == 'http') && type == 'http') {
      // v2rayN encodes HTTP header obfuscation as net=tcp + type=http.
      map['network'] = 'http';
      map['http-opts'] = {
        if (path.isNotEmpty) 'path': [path],
        if (host.isNotEmpty) 'headers': {'Host': [host]},
      };
    }

    return map;
  }

  static Map<String, dynamic>? _parseVless(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    final uuid = _safeDecodeComponent(uri.userInfo);
    final server = uri.host;
    final port = uri.port > 0 ? uri.port : 443;
    final name = uri.hasFragment
        ? _safeDecodeComponent(uri.fragment)
        : 'VLESS-$server:$port';
    final params = uri.queryParameters;

    if (uuid.isEmpty || server.isEmpty) return null;

    final type = params['type'] ?? 'tcp';
    final security = params['security'] ?? '';
    final isTls = security == 'tls' || security == 'reality';
    final sni = params['sni'] ?? (params['peer'] ?? server);
    final flow = params['flow'] ?? '';
    final path = params['path'] ?? '/';
    final host = params['host'] ?? '';
    final fp = params['fp'] ?? '';
    final pbk = params['pbk'] ?? '';
    final sid = params['sid'] ?? '';
    final alpnRaw = params['alpn'] ?? '';
    final insecure =
        params['allowInsecure'] == '1' ||
        params['allowInsecure'] == 'true' ||
        params['insecure'] == '1' ||
        params['insecure'] == 'true';

    final map = <String, dynamic>{
      'name': name,
      'type': 'vless',
      'server': server,
      'port': port,
      'uuid': uuid,
      'udp': true,
      'tls': isTls,
      'skip-cert-verify': insecure,
    };

    if (flow.isNotEmpty) map['flow'] = flow;
    if (isTls && sni.isNotEmpty) map['servername'] = sni;
    if (fp.isNotEmpty) map['client-fingerprint'] = fp;
    if (isTls && alpnRaw.isNotEmpty) {
      final alpnList = alpnRaw
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      if (alpnList.isNotEmpty) {
        map['alpn'] = alpnList;
      }
    }

    if (security == 'reality') {
      map['reality-opts'] = {
        'public-key': pbk,
        if (sid.isNotEmpty) 'short-id': sid,
      };
    }

    if (type == 'ws' || type == 'httpupgrade') {
      map['network'] = 'ws';
      map['ws-opts'] = {
        'path': path,
        if (host.isNotEmpty) 'headers': {'Host': host},
        if (type == 'httpupgrade') 'v2ray-http-upgrade': true,
        if (type == 'httpupgrade') 'v2ray-http-upgrade-fast-open': false,
      };
    } else if (type == 'grpc') {
      map['network'] = 'grpc';
      map['grpc-opts'] = {
        'grpc-service-name': params['serviceName'] ?? path,
      };
    } else if (type == 'h2' || type == 'http') {
      map['network'] = 'h2';
      map['h2-opts'] = {
        'path': path,
        if (host.isNotEmpty) 'host': [host],
      };
    }

    return map;
  }

  static Map<String, dynamic>? _parseShadowsocks(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    String name = uri.hasFragment ? _safeDecodeComponent(uri.fragment) : '';
    String cipher = "";
    String password = "";
    String server = uri.host;
    int port = uri.port;

    // SIP002: ss://BASE64(cipher:password)@server:port?plugin=...#name
    if (uri.userInfo.isNotEmpty && server.isNotEmpty && port > 0) {
      final rawUserInfo = _safeDecodeComponent(uri.userInfo);
      final decodedUserInfo = safeBase64Decode(rawUserInfo);
      final credential =
          (decodedUserInfo != null && decodedUserInfo.contains(':'))
          ? decodedUserInfo
          : rawUserInfo;
      if (credential.contains(':')) {
        final sep = credential.indexOf(':');
        cipher = credential.substring(0, sep);
        password = credential.substring(sep + 1);
      }
    } else {
      // Legacy: ss://BASE64(cipher:password@server:port)#name
      final withoutScheme = uriStr.substring('ss://'.length);
      final hashIndex = withoutScheme.indexOf('#');
      final base64Part = hashIndex >= 0
          ? withoutScheme.substring(0, hashIndex)
          : withoutScheme;
      if (hashIndex >= 0 && name.isEmpty) {
        name = _safeDecodeComponent(withoutScheme.substring(hashIndex + 1));
      }

      final decoded = safeBase64Decode(base64Part);
      if (decoded != null && decoded.contains('@')) {
        final atIdx = decoded.lastIndexOf('@');
        final authStr = decoded.substring(0, atIdx);
        final hostPortStr = decoded.substring(atIdx + 1);

        final authSep = authStr.indexOf(':');
        if (authSep > 0) {
          cipher = authStr.substring(0, authSep);
          password = authStr.substring(authSep + 1);
        }

        if (hostPortStr.startsWith('[')) {
          final closeBracket = hostPortStr.indexOf(']');
          if (closeBracket > 1) {
            server = hostPortStr.substring(1, closeBracket);
            final rest = hostPortStr.substring(closeBracket + 1);
            if (rest.startsWith(':')) {
              port = int.tryParse(rest.substring(1)) ?? 8388;
            } else {
              port = 8388;
            }
          }
        } else {
          final colonIdx = hostPortStr.lastIndexOf(':');
          if (colonIdx > 0) {
            server = hostPortStr.substring(0, colonIdx);
            port = int.tryParse(hostPortStr.substring(colonIdx + 1)) ?? 8388;
          } else {
            server = hostPortStr;
            port = 8388;
          }
        }
      }
    }

    if (server.isEmpty || port <= 0 || cipher.isEmpty || password.isEmpty) {
      return null;
    }

    final map = <String, dynamic>{
      'name': name.isNotEmpty ? name : 'SS-$server:$port',
      'type': 'ss',
      'server': server,
      'port': port,
      'cipher': cipher,
      'password': password,
      'udp': true,
    };

    final pluginParam = uri.queryParameters['plugin'];
    if (pluginParam != null && pluginParam.trim().isNotEmpty) {
      final pluginParts = pluginParam.split(';');
      final rawPlugin = pluginParts.first.trim();
      if (rawPlugin.isNotEmpty) {
        final pluginName =
            rawPlugin == 'obfs-local' || rawPlugin == 'simple-obfs'
            ? 'obfs'
            : rawPlugin;
        map['plugin'] = pluginName;
        final opts = <String, dynamic>{};
        for (int i = 1; i < pluginParts.length; i++) {
          final kv = pluginParts[i].trim();
          if (kv.isEmpty) continue;
          final eq = kv.indexOf('=');
          if (eq > 0) {
            var k = kv.substring(0, eq).trim();
            final v = kv.substring(eq + 1).trim();
            if (pluginName == 'obfs') {
              if (k == 'obfs') k = 'mode';
              if (k == 'obfs-host') k = 'host';
            }
            opts[k] = v;
          } else {
            opts[kv] = true;
          }
        }
        if (opts.isNotEmpty) {
          map['plugin-opts'] = opts;
        }
      }
    }

    return map;
  }

  static Map<String, dynamic>? _parseTrojan(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    final password = _safeDecodeComponent(uri.userInfo);
    final server = uri.host;
    final port = uri.port > 0 ? uri.port : 443;
    final name = uri.hasFragment
        ? _safeDecodeComponent(uri.fragment)
        : 'Trojan-$server:$port';
    final params = uri.queryParameters;

    if (password.isEmpty || server.isEmpty) return null;

    final sni = params['sni'] ?? (params['peer'] ?? server);
    final type = params['type'] ?? 'tcp';
    final path = params['path'] ?? '/';
    final host = params['host'] ?? '';
    final allowInsecure = params['allowInsecure'] == '1' || params['insecure'] == '1';

    final map = <String, dynamic>{
      'name': name,
      'type': 'trojan',
      'server': server,
      'port': port,
      'password': password,
      'udp': true,
      'tls': true,
      'skip-cert-verify': allowInsecure,
      if (sni.isNotEmpty) 'sni': sni,
    };

    if (type == 'ws' || type == 'httpupgrade') {
      map['network'] = 'ws';
      map['ws-opts'] = {
        'path': path,
        if (host.isNotEmpty) 'headers': {'Host': host},
        if (type == 'httpupgrade') 'v2ray-http-upgrade': true,
        if (type == 'httpupgrade') 'v2ray-http-upgrade-fast-open': false,
      };
    } else if (type == 'grpc') {
      map['network'] = 'grpc';
      map['grpc-opts'] = {
        'grpc-service-name': params['serviceName'] ?? path,
      };
    } else if (type == 'h2' || type == 'http') {
      map['network'] = 'h2';
      map['h2-opts'] = {
        'path': path,
        if (host.isNotEmpty) 'host': [host],
      };
    }

    return map;
  }

  static Map<String, dynamic>? _parseHysteria2(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    final auth = _safeDecodeComponent(uri.userInfo);
    final server = uri.host;
    final port = uri.port > 0 ? uri.port : 443;
    final name = uri.hasFragment
        ? _safeDecodeComponent(uri.fragment)
        : 'Hysteria2-$server:$port';
    final params = uri.queryParameters;

    if (server.isEmpty) return null;

    final sni = params['sni'] ?? server;
    final insecure = params['insecure'] == '1' || params['allowInsecure'] == '1';
    final obfs = params['obfs'] ?? '';
    final obfsPassword = params['obfs-password'] ?? '';

    return <String, dynamic>{
      'name': name,
      'type': 'hysteria2',
      'server': server,
      'port': port,
      if (auth.isNotEmpty) 'password': auth,
      if (sni.isNotEmpty) 'sni': sni,
      if (obfs.isNotEmpty) 'obfs': obfs,
      if (obfsPassword.isNotEmpty) 'obfs-password': obfsPassword,
      'skip-cert-verify': insecure,
    };
  }

  static Map<String, dynamic>? _parseSnell(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    final psk = uri.userInfo;
    final server = uri.host;
    final port = uri.port > 0 ? uri.port : 443;
    final name = uri.hasFragment ? Uri.decodeComponent(uri.fragment) : 'Snell-$server:$port';
    final params = uri.queryParameters;

    if (psk.isEmpty || server.isEmpty) return null;

    final version = int.tryParse(params['version'] ?? '') ?? 4;
    final obfs = params['obfs'] ?? '';
    final obfsHost = params['obfs-host'] ?? params['host'] ?? '';

    return <String, dynamic>{
      'name': name,
      'type': 'snell',
      'server': server,
      'port': port,
      'psk': psk,
      'version': version,
      'udp': true,
      if (obfs.isNotEmpty)
        'obfs-opts': {
          'mode': obfs,
          if (obfsHost.isNotEmpty) 'host': obfsHost,
        },
    };
  }

  static Map<String, dynamic>? _parseHysteria(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    final server = uri.host;
    final port = uri.port > 0 ? uri.port : 443;
    final name = uri.hasFragment
        ? _safeDecodeComponent(uri.fragment)
        : 'Hysteria-$server:$port';
    final params = uri.queryParameters;

    if (server.isEmpty) return null;

    final auth = params['auth'] ?? _safeDecodeComponent(uri.userInfo);
    final peer = params['peer'] ?? server;

    return <String, dynamic>{
      'name': name,
      'type': 'hysteria',
      'server': server,
      'port': port,
      if (auth.isNotEmpty) 'auth-str': auth,
      if (peer.isNotEmpty) 'sni': peer,
      'skip-cert-verify': params['insecure'] == '1',
    };
  }

  static Map<String, dynamic>? _parseTuic(String uriStr) {
    final uri = Uri.tryParse(uriStr);
    if (uri == null) return null;

    final userInfo = _safeDecodeComponent(uri.userInfo);
    final server = uri.host;
    final port = uri.port > 0 ? uri.port : 8443;
    final name = uri.hasFragment
        ? _safeDecodeComponent(uri.fragment)
        : 'TUIC-$server:$port';
    final params = uri.queryParameters;

    if (userInfo.isEmpty || server.isEmpty) return null;

    String uuid = userInfo;
    String password = "";
    if (userInfo.contains(':')) {
      final parts = userInfo.split(':');
      uuid = parts[0];
      password = parts.sublist(1).join(':');
    }

    final sni = params['sni'] ?? server;
    final alpnRaw = params['alpn'] ?? '';
    final alpnList = alpnRaw
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return <String, dynamic>{
      'name': name,
      'type': 'tuic',
      'server': server,
      'port': port,
      'uuid': uuid,
      if (password.isNotEmpty) 'password': password,
      if (sni.isNotEmpty) 'sni': sni,
      if (alpnList.isNotEmpty) 'alpn': alpnList,
      'skip-cert-verify': params['allow_insecure'] == '1' || params['insecure'] == '1',
    };
  }

  static List<String> _filterNodes(List<String> allNodes, List<String> keywords) {
    return allNodes.where((n) {
      final u = n.toUpperCase();
      for (var kw in keywords) {
        if (n.contains(kw) || u.contains(kw.toUpperCase())) {
          return true;
        }
      }
      return false;
    }).toList();
  }

  static void _addRegionGroup(List<Map<String, dynamic>> groups, String name, List<String> nodes) {
    if (nodes.isNotEmpty) {
      groups.add({
        'name': name,
        'type': 'url-test',
        'url': 'http://www.gstatic.com/generate_204',
        'interval': 300,
        'tolerance': 50,
        'proxies': nodes,
      });
    }
  }
}
