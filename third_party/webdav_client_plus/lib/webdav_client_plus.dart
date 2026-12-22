import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:xml/xml.dart';

class BasicAuth {
  final String user;
  final String pwd;
  BasicAuth({required this.user, required this.pwd});
}

class WebdavFile {
  final String name;
  final String path;
  final bool isDir;
  final int? size;
  final DateTime? mTime;

  WebdavFile({
    required this.name,
    required this.path,
    required this.isDir,
    this.size,
    this.mTime,
  });
}

class WebdavClient {
  final String url;
  final BasicAuth auth;
  final Dio _dio = Dio();

  WebdavClient({required this.url, required this.auth}) {
    _dio.options.followRedirects = true;
    _dio.options.validateStatus = (status) => status != null && status < 500;
  }

  void setHttpClientAdapter(HttpClientAdapter adapter) {
    _dio.httpClientAdapter = adapter;
  }

  void setHeaders(Map<String, dynamic> headers) {
    _dio.options.headers.addAll(headers);
  }

  void setConnectTimeout(dynamic timeout) {
    if (timeout is int) {
      _dio.options.connectTimeout = Duration(milliseconds: timeout);
    } else if (timeout is Duration) {
      _dio.options.connectTimeout = timeout;
    }
  }

  void setSendTimeout(dynamic timeout) {
    if (timeout is int) {
      _dio.options.sendTimeout = Duration(milliseconds: timeout);
    } else if (timeout is Duration) {
      _dio.options.sendTimeout = timeout;
    }
  }

  void setReceiveTimeout(dynamic timeout) {
    if (timeout is int) {
      _dio.options.receiveTimeout = Duration(milliseconds: timeout);
    } else if (timeout is Duration) {
      _dio.options.receiveTimeout = timeout;
    }
  }

  String _authHeader() {
    if (auth.user.isEmpty && auth.pwd.isEmpty) {
      return '';
    }
    final token = base64Encode(utf8.encode('${auth.user}:${auth.pwd}'));
    return 'Basic $token';
  }

  Options _buildOptions({
    Map<String, dynamic>? headers,
    ResponseType responseType = ResponseType.plain,
  }) {
    final mergedHeaders = <String, dynamic>{};
    final authValue = _authHeader();
    if (authValue.isNotEmpty) {
      mergedHeaders['Authorization'] = authValue;
    }
    if (headers != null) {
      mergedHeaders.addAll(headers);
    }
    return Options(
      headers: mergedHeaders,
      responseType: responseType,
      validateStatus: (status) => true,
    );
  }

  Uri _resolvePath(String remotePath, {bool trailingSlash = false}) {
    final baseUri = Uri.parse(url.trim().endsWith('/') ? url.trim() : '${url.trim()}/');
    var rel = remotePath.trim();
    while (rel.startsWith('/')) {
      rel = rel.substring(1);
    }
    if (trailingSlash && rel.isNotEmpty && !rel.endsWith('/')) {
      rel = '$rel/';
    }
    if (rel.isEmpty) {
      return baseUri;
    }
    final segments = rel.split('/').where((s) => s.isNotEmpty).toList();
    final combinedSegments = [
      ...baseUri.pathSegments.where((s) => s.isNotEmpty),
      ...segments,
    ];
    var resolvedPath = '/${combinedSegments.map(Uri.encodeComponent).join('/')}';
    if (trailingSlash && !resolvedPath.endsWith('/')) {
      resolvedPath = '$resolvedPath/';
    }
    return baseUri.replace(path: resolvedPath);
  }

  void _ensureSuccess(Response<dynamic> resp, String op, {List<int> allowExtra = const []}) {
    final code = resp.statusCode ?? 0;
    if ((code >= 200 && code < 300) || allowExtra.contains(code)) {
      return;
    }
    throw DioException(
      requestOptions: resp.requestOptions,
      response: resp,
      type: DioExceptionType.badResponse,
      message: 'WebDAV $op failed with HTTP $code',
    );
  }

  Future<void> ping() async {
    final baseUri = _resolvePath('');
    final optResp = await _dio.requestUri<dynamic>(
      baseUri,
      options: _buildOptions().copyWith(method: 'OPTIONS'),
    );
    final code = optResp.statusCode ?? 0;
    if (code >= 200 && code < 400) {
      return;
    }
    // Some WebDAV servers disallow OPTIONS on root or require PROPFIND
    if (code == 405 || code == 501) {
      final propResp = await _dio.requestUri<dynamic>(
        baseUri,
        data:
            '<?xml version="1.0" encoding="utf-8"?><propfind xmlns="DAV:"><prop><resourcetype/></prop></propfind>',
        options: _buildOptions(
          headers: {
            'Depth': '0',
            'Content-Type': 'application/xml; charset=utf-8',
          },
        ).copyWith(method: 'PROPFIND'),
      );
      _ensureSuccess(propResp, 'PING', allowExtra: const [207]);
      return;
    }
    _ensureSuccess(optResp, 'PING');
  }

  Future<void> mkdir(String path) async {
    final segments = path.split('/').where((s) => s.trim().isNotEmpty).toList();
    String current = '';
    for (final seg in segments) {
      current = '$current/$seg';
      final uri = _resolvePath(current, trailingSlash: true);
      final resp = await _dio.requestUri<dynamic>(
        uri,
        options: _buildOptions().copyWith(method: 'MKCOL'),
      );
      final code = resp.statusCode ?? 0;
      if (code == 405 || code == 301 || code == 302) {
        // Already exists
        continue;
      }
      _ensureSuccess(resp, 'MKCOL($current)', allowExtra: const [405, 301, 302]);
    }
  }

  Future<void> write(String path, dynamic data) async {
    final List<int> bytes;
    if (data is List<int>) {
      bytes = data;
    } else if (data is String) {
      bytes = utf8.encode(data);
    } else {
      bytes = utf8.encode(data?.toString() ?? '');
    }
    final uri = _resolvePath(path);
    final resp = await _dio.requestUri<dynamic>(
      uri,
      data: bytes,
      options: _buildOptions(
        headers: {
          'Content-Type': 'application/octet-stream',
          'Content-Length': bytes.length,
        },
      ).copyWith(method: 'PUT'),
    );
    _ensureSuccess(resp, 'PUT($path)');
  }

  Future<void> writeFile(String localPath, String remotePath) async {
    final file = File(localPath);
    if (!await file.exists()) {
      throw FileSystemException('Local file does not exist', localPath);
    }
    final bytes = await file.readAsBytes();
    await write(remotePath, bytes);
  }

  Future<List<int>> read(String path) async {
    final uri = _resolvePath(path);
    final resp = await _dio.requestUri<List<int>>(
      uri,
      options: _buildOptions(responseType: ResponseType.bytes).copyWith(method: 'GET'),
    );
    _ensureSuccess(resp, 'GET($path)');
    return resp.data ?? <int>[];
  }

  Future<String> read2(String path) async {
    final bytes = await read(path);
    return utf8.decode(bytes);
  }

  Future<List<int>> readFile(String remotePath, [dynamic localPath]) async {
    final bytes = await read(remotePath);
    if (localPath is String && localPath.isNotEmpty) {
      final outFile = File(localPath);
      if (!await outFile.parent.exists()) {
        await outFile.parent.create(recursive: true);
      }
      final tmpFile = File('$localPath.tmp');
      await tmpFile.writeAsBytes(bytes, flush: true);
      try {
        await tmpFile.rename(localPath);
      } catch (_) {
        await outFile.writeAsBytes(bytes, flush: true);
        if (await tmpFile.exists()) {
          await tmpFile.delete();
        }
      }
    }
    return bytes;
  }

  Future<List<WebdavFile>> readDir(String path) async {
    final uri = _resolvePath(path, trailingSlash: true);
    const body =
        '<?xml version="1.0" encoding="utf-8"?>'
        '<D:propfind xmlns:D="DAV:">'
        '<D:prop><D:displayname/><D:getcontentlength/><D:getlastmodified/><D:resourcetype/></D:prop>'
        '</D:propfind>';
    final resp = await _dio.requestUri<String>(
      uri,
      data: body,
      options: _buildOptions(
        headers: {
          'Depth': '1',
          'Content-Type': 'application/xml; charset=utf-8',
        },
        responseType: ResponseType.plain,
      ).copyWith(method: 'PROPFIND'),
    );
    _ensureSuccess(resp, 'PROPFIND($path)', allowExtra: const [207]);
    final xmlText = resp.data ?? '';
    if (xmlText.trim().isEmpty) {
      return [];
    }
    return parsePropfindXml(xmlText, requestPath: uri.path);
  }

  Future<List<WebdavFile>> ls(String path) => readDir(path);

  static List<WebdavFile> parsePropfindXml(String xmlText, {String requestPath = ''}) {
    final doc = XmlDocument.parse(xmlText);
    final responses = doc.descendants.whereType<XmlElement>().where(
          (e) => e.name.local == 'response',
        );

    String normalizeDir(String p) {
      var decoded = p;
      try {
        decoded = Uri.decodeFull(p);
      } catch (_) {}
      while (decoded.endsWith('/') && decoded.length > 1) {
        decoded = decoded.substring(0, decoded.length - 1);
      }
      return decoded;
    }

    final reqNorm = normalizeDir(requestPath);
    final entries = <WebdavFile>[];

    for (final response in responses) {
      final hrefElem = response.childElements.cast<XmlElement?>().firstWhere(
            (e) => e?.name.local == 'href',
            orElse: () => null,
          );
      final rawHref = hrefElem?.innerText.trim() ?? '';
      if (rawHref.isEmpty) continue;

      final hrefUri = Uri.tryParse(rawHref);
      final hrefPath = hrefUri?.path ?? rawHref;
      final hrefNorm = normalizeDir(hrefPath);

      // Skip the queried directory itself
      if (hrefNorm == reqNorm) continue;

      final prop = response.descendants.whereType<XmlElement>().firstWhere(
            (e) => e.name.local == 'prop',
            orElse: () => XmlElement(XmlName('prop')),
          );

      final resType = prop.childElements.cast<XmlElement?>().firstWhere(
            (e) => e?.name.local == 'resourcetype',
            orElse: () => null,
          );
      final isDir = (resType != null &&
              resType.childElements.any((e) => e.name.local == 'collection')) ||
          rawHref.endsWith('/');

      final displayNameElem = prop.childElements.cast<XmlElement?>().firstWhere(
            (e) => e?.name.local == 'displayname',
            orElse: () => null,
          );
      final lengthElem = prop.childElements.cast<XmlElement?>().firstWhere(
            (e) => e?.name.local == 'getcontentlength',
            orElse: () => null,
          );

      var name = displayNameElem?.innerText.trim() ?? '';
      if (name.isEmpty) {
        final parts = hrefNorm.split('/').where((s) => s.isNotEmpty).toList();
        if (parts.isNotEmpty) {
          name = parts.last;
        }
      }
      if (name.isEmpty) continue;

      final size = int.tryParse(lengthElem?.innerText.trim() ?? '');
      entries.add(
        WebdavFile(
          name: name,
          path: hrefNorm,
          isDir: isDir,
          size: size,
        ),
      );
    }

    return entries;
  }

  Future<void> remove(String path) async {
    final uri = _resolvePath(path);
    final resp = await _dio.requestUri<dynamic>(
      uri,
      options: _buildOptions().copyWith(method: 'DELETE'),
    );
    _ensureSuccess(resp, 'DELETE($path)', allowExtra: const [204, 404]);
  }

  Future<void> delete(String path) => remove(path);
}
