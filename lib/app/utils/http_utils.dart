// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:wmimo/app/runtime/return_result.dart';
//import 'package:http/http.dart' as http;
import 'package:wmimo/app/utils/app_utils.dart';
import 'package:wmimo/app/utils/hwid_utils.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:punycode_converter/punycode_converter.dart';
import 'package:tuple/tuple.dart';

typedef DecodeCallback = String Function(String);
typedef HttpDownloadProgressCallback =
    void Function(int receivedBytes, int totalBytes);

class HttpCancelToken {
  bool _isCancelled = false;
  final List<void Function()> _listeners = [];

  bool get isCancelled => _isCancelled;

  void cancel() {
    if (_isCancelled) {
      return;
    }
    _isCancelled = true;
    final callbacks = List<void Function()>.from(_listeners);
    _listeners.clear();
    for (final cb in callbacks) {
      try {
        cb();
      } catch (_) {}
    }
  }

  void addListener(void Function() listener) {
    if (_isCancelled) {
      try {
        listener();
      } catch (_) {}
      return;
    }
    _listeners.add(listener);
  }

  void removeListener(void Function() listener) {
    _listeners.remove(listener);
  }
}

class _HttpDownloadCancelledException implements Exception {
  const _HttpDownloadCancelledException();
}

abstract final class HttpUtils {
  static const String kStatusError = "http statusCode:";
  static bool isStatusError(ReturnResultError error) {
    return error.message.contains(kStatusError);
  }

  static Future<String> getUserAgent() async {
    String version = AppUtils.getBuildinVersion();
    final coreVersion = AppUtils.getCoreVersion();
    return "Wmimo/$version platform/${Platform.operatingSystem} ClashMeta/$coreVersion; mihomo/$coreVersion";
  }

  static Future<ReturnResult<Tuple2<int, HttpHeaders>>> httpHeadRequest(
    Uri uri,
    int? proxyPort,
    String? userAgent,
    bool xhwid,
    Duration? timeout,
  ) async {
    timeout ??= const Duration(seconds: 20);
    var client = HttpClient();
    client.userAgent = userAgent == null || userAgent.isEmpty
        ? await getUserAgent()
        : userAgent;
    client.connectionTimeout = timeout;
    if ((proxyPort != null) && (proxyPort != 0)) {
      setProxy(client, proxyPort);
    }
    try {
      uri = uri.punyEncoded;
    } catch (err) {}
    try {
      HttpClientRequest request = await client.headUrl(uri).timeout(timeout);
      request.headers.set(HttpHeaders.acceptHeader, "*/*");
      if (xhwid) {
        final hwidHeaders = await HwidUtils.getHwidHeaders();
        hwidHeaders.forEach((key, value) => request.headers.set(key, value));
      }
      HttpClientResponse? response = await Future.any([
        waitResponseDone(request, null),
        waitResponseTimeout(request, timeout),
      ]);

      if (response == null) {
        return ReturnResult(
          error: ReturnResultError(
            "http response timeout after ${timeout.inSeconds} seconds",
          ),
        );
      }

      return ReturnResult(data: Tuple2(response.statusCode, response.headers));
    } catch (err) {
      Log.i('http HeadRequest ${uri.toString()} exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<List<ReturnResult<HttpHeaders>>> httpDownloadList(
    List<Tuple2<Uri, String>> uris,
    int? proxyPort,
    String? userAgent,
    bool xhwid,
    Duration? timeout,
  ) async {
    if (uris.isEmpty) {
      return [ReturnResult(error: ReturnResultError("uris is empty"))];
    }
    if (uris.length == 1) {
      return [
        await httpDownload(
          uris[0].item1,
          uris[0].item2,
          proxyPort,
          userAgent,
          xhwid,
          timeout,
        ),
      ];
    }
    return Future.wait(
      uris.map(
        (item) => httpDownload(
          item.item1,
          item.item2,
          proxyPort,
          userAgent,
          xhwid,
          timeout,
        ),
      ),
    );
  }

  static Future<ReturnResult<HttpHeaders>> httpDownload(
    Uri uri,
    String path,
    int? proxyPort,
    String? userAgent,
    bool xhwid,
    Duration? timeout, {
    Duration? idleTimeout,
    HttpDownloadProgressCallback? onProgress,
    HttpCancelToken? cancelToken,
  }) async {
    if (cancelToken?.isCancelled == true) {
      return ReturnResult(error: ReturnResultError("download cancelled"));
    }
    final connectTimeout = timeout ?? const Duration(seconds: 30);
    final chunkIdleTimeout =
        idleTimeout ?? timeout ?? const Duration(seconds: 30);
    final client = HttpClient()..connectionTimeout = connectTimeout;
    IOSink? sink;
    void onCancel() {
      try {
        client.close(force: true);
      } catch (_) {}
    }

    cancelToken?.addListener(onCancel);
    try {
      client.userAgent = userAgent == null || userAgent.isEmpty
          ? await getUserAgent()
          : userAgent;
      if ((proxyPort != null) && (proxyPort != 0)) {
        setProxy(client, proxyPort);
      }
      try {
        uri = uri.punyEncoded;
      } catch (err) {}
      if (cancelToken?.isCancelled == true) {
        throw const _HttpDownloadCancelledException();
      }
      HttpClientRequest request = await client
          .getUrl(uri)
          .timeout(connectTimeout);
      request.headers.set(HttpHeaders.acceptHeader, "*/*");
      if (xhwid) {
        final hwidHeaders = await HwidUtils.getHwidHeaders();
        hwidHeaders.forEach((key, value) => request.headers.set(key, value));
      }
      final response = await request.close().timeout(connectTimeout);
      if (cancelToken?.isCancelled == true) {
        throw const _HttpDownloadCancelledException();
      }
      if (response.statusCode != 200) {
        try {
          await response.drain<void>().timeout(const Duration(seconds: 2));
        } catch (_) {}
        return ReturnResult(
          error: ReturnResultError("$kStatusError ${response.statusCode}"),
        );
      }
      if (path.isNotEmpty) {
        final totalBytes = response.contentLength;
        int receivedBytes = 0;
        var lastNotify = DateTime.fromMillisecondsSinceEpoch(0);
        onProgress?.call(0, totalBytes);

        sink = File(path).openWrite();
        await for (final chunk in response.timeout(chunkIdleTimeout)) {
          if (cancelToken?.isCancelled == true) {
            throw const _HttpDownloadCancelledException();
          }
          sink.add(chunk);
          receivedBytes += chunk.length;
          if (onProgress != null) {
            final now = DateTime.now();
            if (now.difference(lastNotify).inMilliseconds >= 100) {
              lastNotify = now;
              onProgress(receivedBytes, totalBytes);
            }
          }
        }
        await sink.flush();
        await sink.close();
        sink = null;
        onProgress?.call(receivedBytes, totalBytes);
      }
      return ReturnResult(data: response.headers);
    } on _HttpDownloadCancelledException {
      return ReturnResult(error: ReturnResultError("download cancelled"));
    } on TimeoutException {
      if (cancelToken?.isCancelled == true) {
        return ReturnResult(error: ReturnResultError("download cancelled"));
      }
      return ReturnResult(
        error: ReturnResultError(
          "http response timeout after ${chunkIdleTimeout.inSeconds} seconds",
        ),
      );
    } catch (err) {
      if (cancelToken?.isCancelled == true) {
        return ReturnResult(error: ReturnResultError("download cancelled"));
      }
      Log.i('http Download ${uri.toString()} exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      cancelToken?.removeListener(onCancel);
      client.close(force: true);
      try {
        await sink?.close().timeout(const Duration(seconds: 2));
      } catch (_) {}
    }
  }

  static Future<ReturnResultError?> httpUpload(
    Uri uri,
    String path,
    int? proxyPort,
    String? userAgent,
  ) async {
    try {
      uri = uri.punyEncoded;
    } catch (err) {}
    var client = HttpClient();
    client.userAgent = userAgent == null || userAgent.isEmpty
        ? await getUserAgent()
        : userAgent;
    if ((proxyPort != null) && (proxyPort != 0)) {
      setProxy(client, proxyPort);
    }

    try {
      var request = http.MultipartRequest("POST", uri);
      request.files.add(await http.MultipartFile.fromPath('files', path));

      IOClient ioclient = IOClient(client);
      var response = await ioclient.send(request);

      if (response.statusCode != 200) {
        return ReturnResultError("$kStatusError ${response.statusCode}");
      }
    } catch (err) {
      Log.i('http Upload ${uri.toString()} exception: ${err.toString()}');
      return ReturnResultError("http exception: ${err.toString()}");
    } finally {
      client.close(force: true);
    }
    return null;
  }

  static Future<ReturnResult<Tuple2<int, String>>> httpGetRequest(
    String url,
    int? proxyPort,
    Map<String, String>? headers,
    Duration? timeout,
    String? userAgent,
    List<Cookie>? cookies, {
    bool? noResponseBody,
    bool checkStatuscode = true,
  }) async {
    timeout ??= const Duration(seconds: 30);
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      client.userAgent = userAgent == null || userAgent.isEmpty
          ? await getUserAgent()
          : userAgent;
      if ((proxyPort != null) && (proxyPort != 0)) {
        setProxy(client, proxyPort);
      }
      var uri = Uri.parse(url);
      try {
        uri = uri.punyEncoded;
      } catch (err) {}
      HttpClientRequest request = await client.getUrl(uri).timeout(timeout);
      request.headers.set(HttpHeaders.acceptHeader, "*/*");
      if (headers != null) {
        headers.forEach((key, value) {
          request.headers.set(key, value);
        });
      }
      if (cookies != null && cookies.isNotEmpty) {
        request.cookies.addAll(cookies);
      }
      HttpClientResponse? response = await Future.any([
        waitResponseDone(request, null),
        waitResponseTimeout(request, timeout),
      ]);

      if (response == null) {
        return ReturnResult(
          error: ReturnResultError(
            "http response timeout after ${timeout.inSeconds} seconds",
          ),
        );
      }
      if (checkStatuscode == true) {
        if (response.statusCode != 200) {
          return ReturnResult(
            error: ReturnResultError("$kStatusError ${response.statusCode}"),
          );
        }
      }
      if (noResponseBody == true) {
        return ReturnResult(data: Tuple2(response.statusCode, ""));
      }
      var stringData = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return ReturnResult(data: Tuple2(response.statusCode, stringData));
    } catch (err) {
      Log.i('http GetRequest $url exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<ReturnResult<Tuple2<int, String>>> httpPostRequest(
    String url,
    int? proxyPort,
    Map<String, String>? headers,
    String body,
    Duration? timeout,
    String? userAgent,
    List<Cookie>? cookies,
    List<Cookie>? responseCookies, {
    bool checkStatuscode = true,
  }) async {
    timeout ??= const Duration(seconds: 30);
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      client.userAgent = userAgent == null || userAgent.isEmpty
          ? await getUserAgent()
          : userAgent;
      if ((proxyPort != null) && (proxyPort != 0)) {
        setProxy(client, proxyPort);
      }
      var uri = Uri.parse(url);
      try {
        uri = uri.punyEncoded;
      } catch (err) {}
      HttpClientRequest request = await client.postUrl(uri).timeout(timeout);
      request.headers.set(HttpHeaders.acceptHeader, "*/*");
      if (headers != null) {
        headers.forEach((key, value) {
          request.headers.set(key, value);
        });
      }
      if (cookies != null) {
        request.cookies.addAll(cookies);
      }

      if (body.isNotEmpty) {
        var bytes = request.encoding.encode(body);
        request.headers.set(
          HttpHeaders.contentLengthHeader,
          bytes.length.toString(),
        );

        request.add(bytes);
      }
      HttpClientResponse? response = await Future.any([
        waitResponseDone(request, null),
        waitResponseTimeout(request, timeout),
      ]);

      if (response == null) {
        return ReturnResult(
          error: ReturnResultError(
            "http response timeout after ${timeout.inSeconds} seconds",
          ),
        );
      }
      if (checkStatuscode == true) {
        if (response.statusCode != 200) {
          String stringData = "";
          try {
            stringData = await response
                .transform(utf8.decoder)
                .join()
                .timeout(timeout);
          } catch (err) {}
          return ReturnResult(
            error: ReturnResultError("$kStatusError ${response.statusCode}"),
            data: stringData.isNotEmpty
                ? Tuple2(response.statusCode, stringData)
                : null,
          );
        }
      }
      var stringData = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      if (responseCookies != null) {
        for (var cookie in response.cookies) {
          responseCookies.add(Cookie(cookie.name, cookie.value));
        }
      }

      return ReturnResult(data: Tuple2(response.statusCode, stringData));
    } catch (err) {
      Log.i('http PostRequest $url exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<ReturnResult<String>> httpPutRequest(
    String url,
    int? proxyPort,
    Map<String, String>? headers,
    String body,
    Duration? timeout,
    String? userAgent,
    List<Cookie>? cookies,
    List<Cookie>? responseCookies,
  ) async {
    timeout ??= const Duration(seconds: 20);
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      client.userAgent = userAgent == null || userAgent.isEmpty
          ? await getUserAgent()
          : userAgent;
      if ((proxyPort != null) && (proxyPort != 0)) {
        setProxy(client, proxyPort);
      }
      var uri = Uri.parse(url);
      try {
        uri = uri.punyEncoded;
      } catch (err) {}
      HttpClientRequest request = await client.putUrl(uri).timeout(timeout);
      request.headers.set(HttpHeaders.acceptHeader, "*/*");
      if (headers != null) {
        headers.forEach((key, value) {
          request.headers.set(key, value);
        });
      }
      if (cookies != null) {
        request.cookies.addAll(cookies);
      }

      if (body.isNotEmpty) {
        var bytes = request.encoding.encode(body);
        request.headers.set(
          HttpHeaders.contentLengthHeader,
          bytes.length.toString(),
        );

        request.add(bytes);
      }
      HttpClientResponse? response = await Future.any([
        waitResponseDone(request, null),
        waitResponseTimeout(request, timeout),
      ]);

      if (response == null) {
        return ReturnResult(
          error: ReturnResultError(
            "http response timeout after ${timeout.inSeconds} seconds",
          ),
        );
      }
      if (response.statusCode != 200 && response.statusCode != 204) {
        return ReturnResult(
          error: ReturnResultError("$kStatusError ${response.statusCode}"),
        );
      }
      var stringData = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      if (responseCookies != null) {
        for (var cookie in response.cookies) {
          responseCookies.add(Cookie(cookie.name, cookie.value));
        }
      }

      return ReturnResult(data: stringData);
    } catch (err) {
      Log.i('http PutRequest $url exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<ReturnResult<String>> httpPatchRequest(
    String url,
    int? proxyPort,
    Map<String, String>? headers,
    String body,
    Duration? timeout,
    String? userAgent,
    List<Cookie>? cookies,
  ) async {
    timeout ??= const Duration(seconds: 20);
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      client.userAgent = userAgent == null || userAgent.isEmpty
          ? await getUserAgent()
          : userAgent;
      if ((proxyPort != null) && (proxyPort != 0)) {
        setProxy(client, proxyPort);
      }
      var uri = Uri.parse(url);
      try {
        uri = uri.punyEncoded;
      } catch (err) {}
      HttpClientRequest request = await client.patchUrl(uri).timeout(timeout);
      if (headers != null) {
        headers.forEach((key, value) {
          request.headers.set(key, value);
        });
      } else {
        request.headers.set(
          HttpHeaders.contentTypeHeader,
          "application/json; charset=UTF-8",
        );
        request.headers.set(HttpHeaders.acceptHeader, "*/*");
      }
      if (cookies != null) {
        request.cookies.addAll(cookies);
      }

      if (body.isNotEmpty) {
        var bytes = request.encoding.encode(body);
        request.headers.set(
          HttpHeaders.contentLengthHeader,
          bytes.length.toString(),
        );

        request.add(bytes);
      }
      HttpClientResponse? response = await Future.any([
        waitResponseDone(request, null),
        waitResponseTimeout(request, timeout),
      ]);

      if (response == null) {
        return ReturnResult(
          error: ReturnResultError(
            "http response timeout after ${timeout.inSeconds} seconds",
          ),
        );
      }
      if (response.statusCode != 200 && response.statusCode != 204) {
        return ReturnResult(
          error: ReturnResultError("$kStatusError ${response.statusCode}"),
        );
      }
      var stringData = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return ReturnResult(data: stringData);
    } catch (err) {
      Log.i('http PatchRequest $url exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<ReturnResult<String>> httpDeleteRequest(
    String url,
    int? proxyPort,
    Map<String, String>? headers,
    String body,
    Duration? timeout,
    String? userAgent,
    List<Cookie>? cookies,
  ) async {
    timeout ??= const Duration(seconds: 20);
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      client.userAgent = userAgent == null || userAgent.isEmpty
          ? await getUserAgent()
          : userAgent;
      if ((proxyPort != null) && (proxyPort != 0)) {
        setProxy(client, proxyPort);
      }
      var uri = Uri.parse(url);
      try {
        uri = uri.punyEncoded;
      } catch (err) {}
      HttpClientRequest request = await client.deleteUrl(uri).timeout(timeout);
      if (headers != null) {
        headers.forEach((key, value) {
          request.headers.set(key, value);
        });
      } else {
        request.headers.set(
          HttpHeaders.contentTypeHeader,
          "application/json; charset=UTF-8",
        );
        request.headers.set(HttpHeaders.acceptHeader, "*/*");
      }
      if (cookies != null) {
        request.cookies.addAll(cookies);
      }
      if (body.isNotEmpty) {
        var bytes = request.encoding.encode(body);
        request.headers.set(
          HttpHeaders.contentLengthHeader,
          bytes.length.toString(),
        );

        request.add(bytes);
      }
      HttpClientResponse? response = await Future.any([
        waitResponseDone(request, null),
        waitResponseTimeout(request, timeout),
      ]);

      if (response == null) {
        return ReturnResult(
          error: ReturnResultError(
            "http response timeout after ${timeout.inSeconds} seconds",
          ),
        );
      }
      if (response.statusCode != 200 && response.statusCode != 204) {
        return ReturnResult(
          error: ReturnResultError("$kStatusError ${response.statusCode}"),
        );
      }
      var stringData = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return ReturnResult(data: stringData);
    } catch (err) {
      Log.i('http DeletetRequest $url exception: ${err.toString()}');
      return ReturnResult(
        error: ReturnResultError("http exception: ${err.toString()}"),
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<ReturnResult<String>> httpGetTitle(
    String url,
    String? userAgent,
  ) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      return ReturnResult(data: "");
    }
    Uri site = Uri(
      scheme: uri.scheme,
      userInfo: uri.userInfo,
      host: uri.host,
      port: uri.port,
    );
    final result = await HttpUtils.httpGetRequest(
      site.toString(),
      null,
      null,
      const Duration(seconds: 5),
      userAgent,
      null,
    );

    if (result.error != null) {
      return ReturnResult(error: result.error);
    }
    String body = result.data!.item2;
    int start = body.indexOf("<title>");
    int end = body.indexOf("</title>");
    String siteName = "";
    if (start != -1 && end != -1 && start + "<title>".length <= end) {
      siteName = body.substring(start + "<title>".length, end).trim();
    }
    return ReturnResult(data: siteName);
  }

  static Future<HttpClientRequest?> waitRequestDone(
    Future<HttpClientRequest?> Function() fun,
  ) async {
    return await fun();
  }

  static Future<HttpClientRequest?> waitRequestTimeout(
    Duration duration,
  ) async {
    await Future.delayed(duration);
    return null;
  }

  static Future<HttpClientResponse?> waitResponseDone(
    HttpClientRequest request,
    String? path,
  ) async {
    HttpClientResponse response = await request.close();
    if (response.statusCode == 200) {
      if (path != null && path.isNotEmpty) {
        await response.pipe(File(path).openWrite());
      }
    }
    return response;
  }

  static Future<HttpClientResponse?> waitResponseTimeout(
    HttpClientRequest request,
    Duration duration,
  ) async {
    await Future.delayed(duration);
    //request.abort();
    return null;
  }

  static void setProxy(HttpClient client, int proxyPort) {
    client.findProxy = (Uri uri) => "PROXY 127.0.0.1:$proxyPort";
  }
}
