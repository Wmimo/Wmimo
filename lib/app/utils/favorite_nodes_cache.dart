import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:wmimo/app/utils/path_utils.dart';

/// Persists pinned/favorite proxy node names per profile so users can keep
/// frequently used nodes at the top of each proxy group across restarts.
class FavoriteNodesCache {
  static const int _maxProfiles = 30;
  static const String _fileName = 'favorite_nodes.json';

  static final Map<String, Set<String>> _store = {};
  static bool _loaded = false;
  static Future<void>? _loadFuture;
  static Timer? _saveDebounce;

  static Future<void> ensureLoaded() {
    if (_loaded) return Future.value();
    return _loadFuture ??= _loadFromDisk();
  }

  static Future<void> _loadFromDisk() async {
    try {
      final dir = await PathUtils.profileDir();
      final file = File(p.join(dir, _fileName));
      if (!await file.exists()) {
        _loaded = true;
        return;
      }
      final rawText = await file.readAsString();
      if (rawText.trim().isEmpty) {
        _loaded = true;
        return;
      }
      final decoded = jsonDecode(rawText);
      if (decoded is Map) {
        for (final entry in decoded.entries) {
          final profileId = entry.key.toString();
          if (profileId.isEmpty || entry.value is! List) continue;
          final set = <String>{};
          for (final item in entry.value as List) {
            final name = item?.toString() ?? '';
            if (name.isNotEmpty) {
              set.add(name);
            }
          }
          if (set.isNotEmpty) {
            final existing = _store[profileId];
            if (existing == null) {
              _store[profileId] = set;
            } else {
              existing.addAll(set);
            }
          }
        }
      }
    } catch (_) {
      // Best-effort persistence.
    } finally {
      _loaded = true;
    }
  }

  static bool isFavorite(String profileId, String nodeName) {
    if (profileId.isEmpty || nodeName.isEmpty) return false;
    return _store[profileId]?.contains(nodeName) ?? false;
  }

  static Set<String> getForProfile(String profileId) {
    if (profileId.isEmpty) return const {};
    final set = _store[profileId];
    if (set == null || set.isEmpty) return const {};
    return Set<String>.unmodifiable(set);
  }

  /// Toggles favorite status for `(profileId, nodeName)` and returns the new state.
  static bool toggle(String profileId, String nodeName, {bool persist = true}) {
    if (profileId.isEmpty || nodeName.isEmpty) return false;
    final set = _store.remove(profileId) ?? <String>{};
    final nowFavorite = !set.remove(nodeName);
    if (nowFavorite) {
      set.add(nodeName);
    }
    if (set.isNotEmpty) {
      _store[profileId] = set;
    }
    _trimProfilesIfNeeded();
    if (persist) {
      _scheduleSave();
    }
    return nowFavorite;
  }

  static void _trimProfilesIfNeeded() {
    while (_store.length > _maxProfiles) {
      _store.remove(_store.keys.first);
    }
  }

  static void _scheduleSave() {
    _saveDebounce?.cancel();
    _saveDebounce = Timer(const Duration(milliseconds: 250), () {
      unawaited(flush());
    });
  }

  static Future<void> flush() async {
    _saveDebounce?.cancel();
    _saveDebounce = null;
    try {
      final dir = await PathUtils.profileDir();
      final target = File(p.join(dir, _fileName));
      final tmp = File('${target.path}.tmp');
      final serializable = _store.map(
        (key, value) => MapEntry(key, value.toList()),
      );
      await tmp.writeAsString(jsonEncode(serializable), flush: true);
      if (await target.exists()) {
        await target.delete();
      }
      await tmp.rename(target.path);
    } catch (_) {
      // Best-effort persistence.
    }
  }
}
