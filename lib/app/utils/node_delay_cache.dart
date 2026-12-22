import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:wmimo/app/utils/path_utils.dart';

class _CachedDelayEntry {
  final int delay;
  final int timestampMs;

  const _CachedDelayEntry(this.delay, this.timestampMs);

  Map<String, dynamic> toJson() => {'d': delay, 't': timestampMs};

  static _CachedDelayEntry? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    final d = raw['d'];
    final t = raw['t'];
    if (d is! int || t is! int) return null;
    return _CachedDelayEntry(d, t);
  }
}

/// Caches per-profile node latency test results in memory and persists them
/// lazily to disk so switching between subscriptions (or restarting the core)
/// restores latency badges, latency sorting, and timeout filtering immediately.
class NodeDelayCache {
  static const Duration defaultTtl = Duration(minutes: 30);
  static const int _maxProfiles = 20;
  static const String _fileName = 'node_delay_cache.json';

  static final Map<String, Map<String, _CachedDelayEntry>> _store = {};
  static bool _loaded = false;
  static Future<void>? _loadFuture;
  static Timer? _saveDebounce;

  static Future<void> ensureLoaded() {
    if (_loaded) return Future.value();
    return _loadFuture ??= _loadFromDisk();
  }

  static Future<void> _loadFromDisk() async {
    try {
      final dir = await PathUtils.cacheDir();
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
        final nowMs = DateTime.now().millisecondsSinceEpoch;
        final cutoffMs = nowMs - defaultTtl.inMilliseconds;
        for (final entry in decoded.entries) {
          final profileId = entry.key.toString();
          if (profileId.isEmpty || entry.value is! Map) continue;
          final nodeMap = <String, _CachedDelayEntry>{};
          for (final nEntry in (entry.value as Map).entries) {
            final parsed = _CachedDelayEntry.fromJson(nEntry.value);
            if (parsed != null && parsed.timestampMs >= cutoffMs) {
              nodeMap[nEntry.key.toString()] = parsed;
            }
          }
          if (nodeMap.isNotEmpty) {
            final existing = _store[profileId];
            if (existing == null) {
              _store[profileId] = nodeMap;
            } else {
              // Keep newer in-memory entries if already populated before load completed
              for (final e in nodeMap.entries) {
                existing.putIfAbsent(e.key, () => e.value);
              }
            }
          }
        }
      }
    } catch (_) {
      // Ignore cache read/parse errors; cache is purely best-effort
    } finally {
      _loaded = true;
    }
  }

  static void put(
    String profileId,
    String nodeName,
    int delay, {
    DateTime? now,
    bool persist = true,
  }) {
    if (profileId.isEmpty || nodeName.isEmpty || delay == 0) return;
    final ts = (now ?? DateTime.now()).millisecondsSinceEpoch;
    final map = _store.putIfAbsent(profileId, () => {});
    map[nodeName] = _CachedDelayEntry(delay, ts);
    _trimProfilesIfNeeded();
    if (persist) {
      _scheduleSave();
    }
  }

  static void putAll(
    String profileId,
    Map<String, int> delays, {
    DateTime? now,
    bool persist = true,
  }) {
    if (profileId.isEmpty || delays.isEmpty) return;
    final ts = (now ?? DateTime.now()).millisecondsSinceEpoch;
    final map = _store.putIfAbsent(profileId, () => {});
    bool changed = false;
    for (final entry in delays.entries) {
      if (entry.key.isEmpty || entry.value == 0) continue;
      map[entry.key] = _CachedDelayEntry(entry.value, ts);
      changed = true;
    }
    if (changed) {
      _trimProfilesIfNeeded();
      if (persist) {
        _scheduleSave();
      }
    }
  }

  static Map<String, int> getForProfile(
    String profileId, {
    Duration ttl = defaultTtl,
    DateTime? now,
  }) {
    if (profileId.isEmpty) return const {};
    final map = _store[profileId];
    if (map == null || map.isEmpty) return const {};
    final cutoffMs = (now ?? DateTime.now()).millisecondsSinceEpoch - ttl.inMilliseconds;
    final result = <String, int>{};
    final expiredKeys = <String>[];
    for (final entry in map.entries) {
      if (entry.value.timestampMs >= cutoffMs) {
        result[entry.key] = entry.value.delay;
      } else {
        expiredKeys.add(entry.key);
      }
    }
    for (final k in expiredKeys) {
      map.remove(k);
    }
    if (map.isEmpty) {
      _store.remove(profileId);
    }
    return result;
  }

  static void clearProfile(String profileId, {bool persist = true}) {
    if (profileId.isEmpty) return;
    if (_store.remove(profileId) != null && persist) {
      _scheduleSave();
    }
  }

  static void clearAllForTest() {
    _saveDebounce?.cancel();
    _saveDebounce = null;
    _store.clear();
    _loaded = true;
    _loadFuture = null;
  }

  static void _trimProfilesIfNeeded() {
    if (_store.length <= _maxProfiles) return;
    final ranked = _store.entries.map((e) {
      int latest = 0;
      for (final v in e.value.values) {
        if (v.timestampMs > latest) latest = v.timestampMs;
      }
      return MapEntry(e.key, latest);
    }).toList()
      ..sort((a, b) => a.value.compareTo(b.value));

    final toRemove = _store.length - _maxProfiles;
    for (int i = 0; i < toRemove && i < ranked.length; i++) {
      _store.remove(ranked[i].key);
    }
  }

  static void _scheduleSave() {
    _saveDebounce?.cancel();
    _saveDebounce = Timer(const Duration(seconds: 1), () {
      unawaited(_flushToDisk());
    });
  }

  static Future<void> _flushToDisk() async {
    try {
      final dir = await PathUtils.cacheDir();
      final file = File(p.join(dir, _fileName));
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final cutoffMs = nowMs - defaultTtl.inMilliseconds;
      final payload = <String, Map<String, dynamic>>{};
      for (final entry in _store.entries) {
        final validNodes = <String, dynamic>{};
        for (final nEntry in entry.value.entries) {
          if (nEntry.value.timestampMs >= cutoffMs) {
            validNodes[nEntry.key] = nEntry.value.toJson();
          }
        }
        if (validNodes.isNotEmpty) {
          payload[entry.key] = validNodes;
        }
      }
      await file.writeAsString(jsonEncode(payload));
    } catch (_) {
      // Best-effort persistence only
    }
  }
}
