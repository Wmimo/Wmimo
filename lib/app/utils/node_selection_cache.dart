import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:wmimo/app/clash/clash_config.dart';
import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/app/utils/path_utils.dart';

/// Persists the user's selected proxy node for each `(profileId, groupName)`.
///
/// Relying solely on Mihomo's `cache.db` fails when `store-selected` is not
/// persisted, when the core process is terminated abruptly, or when a user
/// selects a node while disconnected. This store acts as a lightweight
/// app-level source of truth for restoring selections on connect and display.
class NodeSelectionCache {
  static const int _maxProfiles = 30;
  static const String _fileName = 'node_selection_cache.json';

  static final Map<String, Map<String, String>> _store = {};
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
          if (profileId.isEmpty || entry.value is! Map) continue;
          final groupMap = <String, String>{};
          for (final gEntry in (entry.value as Map).entries) {
            final groupName = gEntry.key.toString();
            final nodeName = gEntry.value?.toString() ?? '';
            if (groupName.isNotEmpty && nodeName.isNotEmpty) {
              groupMap[groupName] = nodeName;
            }
          }
          if (groupMap.isNotEmpty) {
            final existing = _store[profileId];
            if (existing == null) {
              _store[profileId] = groupMap;
            } else {
              // Keep newer in-memory selections if written before load finished.
              for (final e in groupMap.entries) {
                existing.putIfAbsent(e.key, () => e.value);
              }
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

  static void put(
    String profileId,
    String groupName,
    String nodeName, {
    bool persist = true,
  }) {
    if (profileId.isEmpty || groupName.isEmpty || nodeName.isEmpty) return;
    final map = _store.remove(profileId) ?? <String, String>{};
    if (map[groupName] == nodeName) {
      _store[profileId] = map;
      return;
    }
    map[groupName] = nodeName;
    _store[profileId] = map;
    _trimProfilesIfNeeded();
    if (persist) {
      _scheduleSave();
    }
  }

  static Map<String, String> getForProfile(String profileId) {
    if (profileId.isEmpty) return const {};
    final map = _store[profileId];
    if (map == null || map.isEmpty) return const {};
    return Map<String, String>.unmodifiable(map);
  }

  static String? get(String profileId, String groupName) {
    if (profileId.isEmpty || groupName.isEmpty) return null;
    return _store[profileId]?[groupName];
  }

  /// Applies saved manual selections to the running core if they differ from
  /// the core's current selection and the target node still exists in the group.
  static Future<String?> restoreSelectionsForProfile(String profileId) async {
    if (profileId.isEmpty) return null;
    await ensureLoaded();
    final saved = getForProfile(profileId);
    if (saved.isEmpty) return null;

    final proxiesResult = await ClashHttpApi.getProxies();
    if (proxiesResult.error != null ||
        proxiesResult.data == null ||
        proxiesResult.data!.isEmpty) {
      return null;
    }

    final byName = <String, ClashProxiesNode>{
      for (final node in proxiesResult.data!) node.name: node,
    };

    String? primaryUpdatedNode;
    final groups = proxiesResult.data!
        .where((n) => ClashProtocolType.isGroupType(n.type))
        .toList();
    final primaryGroup = ClashHttpApi.findPrimaryRuleGroup(groups);

    for (final entry in saved.entries) {
      final group = byName[entry.key];
      if (group == null) continue;
      final lowerType =
          group.type.toLowerCase().replaceAll('-', '').replaceAll('_', '');
      if (lowerType != 'selector' && lowerType != 'select') continue;
      if (!group.all.contains(entry.value)) continue;
      if (group.now == entry.value) continue;

      final err = await ClashHttpApi.setProxiesNode(group.name, entry.value)
          .catchError((_) => null);
      if (err == null) {
        group.now = entry.value;
        if (primaryGroup != null && group.name == primaryGroup.name) {
          primaryUpdatedNode = entry.value;
        }
      }
    }

    return primaryUpdatedNode;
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
      await tmp.writeAsString(jsonEncode(_store), flush: true);
      if (await target.exists()) {
        await target.delete();
      }
      await tmp.rename(target.path);
    } catch (_) {
      // Best-effort persistence.
    }
  }
}
