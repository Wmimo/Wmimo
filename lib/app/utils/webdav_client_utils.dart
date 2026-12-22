import 'dart:io';

import 'package:dio/io.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:webdav_client_plus/webdav_client_plus.dart';
import 'package:punycode_converter/punycode_converter.dart' as punycode;

class WebdavClientUtils {
  static const String _prefix = "/wmimo/";

  static Future<ReturnResult<WebdavClient>> connect(
    int? proxyPort,
    String url,
    String user,
    String password,
  ) async {
    Uri? uri = Uri.tryParse(url.trim());
    try {
      uri = uri?.punyEncoded;
    } catch (err) {}
    if (uri == null) {
      return ReturnResult(
        error: ReturnResultError("Invalid URL:${url.trim()}"),
      );
    }
    var client = WebdavClient(
      url: uri.toString(),
      auth: BasicAuth(user: user.trim(), pwd: password.trim()),
    );
    final adapter = IOHttpClientAdapter(
      createHttpClient: () {
        final httpClient = HttpClient()
          ..connectionTimeout = const Duration(seconds: 15)
          ..idleTimeout = const Duration(seconds: 30);
        if (proxyPort != null && proxyPort != 0) {
          httpClient.findProxy = (Uri uri) => "PROXY 127.0.0.1:$proxyPort";
        } else {
          httpClient.findProxy = (Uri uri) => "DIRECT";
        }
        return httpClient;
      },
    );
    client.setHttpClientAdapter(adapter);

    client.setHeaders({'accept-charset': 'utf-8'});
    client.setConnectTimeout(15000);
    client.setSendTimeout(90000);
    client.setReceiveTimeout(90000);

    // Test whether the service can connect
    try {
      await client.ping();
    } catch (err) {
      return ReturnResult(error: ReturnResultError(err.toString()));
    }
    try {
      await client.mkdir(_prefix);
    } catch (err) {
      return ReturnResult(error: ReturnResultError(err.toString()));
    }
    return ReturnResult(data: client);
  }

  static Future<ReturnResult<List<String>>> list(WebdavClient client) async {
    try {
      final list = await client.readDir(_prefix);
      final names = <String>[];
      for (final item in list) {
        if (item.isDir) continue;
        if (!item.name.toLowerCase().endsWith('.zip')) continue;
        names.add(item.name);
      }
      return ReturnResult(data: names);
    } catch (err) {
      return ReturnResult(error: ReturnResultError(err.toString()));
    }
  }

  static Future<ReturnResultError?> upload(
    WebdavClient client, {
    required String relativePath,
    required String localPath,
  }) async {
    Object? lastErr;
    for (int attempt = 0; attempt < 2; attempt++) {
      try {
        await client.writeFile(localPath, _prefix + relativePath);
        return null;
      } catch (err) {
        lastErr = err;
        if (attempt == 0) {
          await Future.delayed(const Duration(milliseconds: 500));
        }
      }
    }
    return ReturnResultError(lastErr.toString());
  }

  static Future<ReturnResultError?> delete(
    WebdavClient client,
    String relativePath,
  ) async {
    try {
      await client.remove(_prefix + relativePath);
    } catch (err) {
      return ReturnResultError(err.toString());
    }
    return null;
  }

  static Future<ReturnResultError?> download(
    WebdavClient client, {
    required String relativePath,
    required String localPath,
  }) async {
    Object? lastErr;
    for (int attempt = 0; attempt < 2; attempt++) {
      try {
        await client.readFile(_prefix + relativePath, localPath);
        return null;
      } catch (err) {
        lastErr = err;
        if (attempt == 0) {
          await Future.delayed(const Duration(milliseconds: 500));
        }
      }
    }
    return ReturnResultError(lastErr.toString());
  }
}
