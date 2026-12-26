// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:after_layout/after_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:libclash_vpn_service/state.dart';
import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/utils/app_lifecycle_state_notify.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/wmimo_app_bar.dart';

class LogsScreen extends StatefulWidget {
  static RouteSettings routSettings() {
    return const RouteSettings(name: "LogsScreen");
  }

  static String normalizeLevel(String rawType) {
    final t = rawType.trim().toLowerCase();
    if (t == "error" || t == "fatal") return "ERROR";
    if (t == "warning" || t == "warn") return "WARN";
    if (t == "debug") return "DEBUG";
    return "INFO";
  }

  static bool matchesFilter(
    ClashLog log, {
    required String selectedLevel,
    required String searchKeyword,
  }) {
    final level = normalizeLevel(log.type);
    if (selectedLevel != "ALL" && level != selectedLevel) {
      return false;
    }
    if (searchKeyword.isEmpty) return true;
    final kw = searchKeyword.toLowerCase();
    return log.payload.toLowerCase().contains(kw) ||
        level.toLowerCase().contains(kw);
  }

  static ({
    String? tag,
    String? rawBracketTag,
    Color? color,
    String displayPayload,
  }) parseLogCategory(String payload) {
    String? categoryTag;
    String? rawBracketTag;
    Color? tagColor;
    List<String> prefixesToStrip = const [];
    final lower = payload.toLowerCase();
    if (lower.contains("[dns]")) {
      categoryTag = "DNS";
      rawBracketTag = "[DNS]";
      tagColor = ThemeDefine.kColorBlue;
      prefixesToStrip = const ["[dns]"];
    } else if (lower.contains("[tcp]")) {
      categoryTag = "TCP";
      rawBracketTag = "[TCP]";
      tagColor = const Color(0xFF3B82F6);
      prefixesToStrip = const ["[tcp]"];
    } else if (lower.contains("[udp]")) {
      categoryTag = "UDP";
      rawBracketTag = "[UDP]";
      tagColor = const Color(0xFF8B5CF6);
      prefixesToStrip = const ["[udp]"];
    } else if (lower.contains("[rule]") || lower.contains("match rule")) {
      categoryTag = "RULE";
      rawBracketTag = lower.contains("[rule]") ? "[Rule]" : "match rule";
      tagColor = const Color(0xFF10B981);
      prefixesToStrip = const ["[rule]"];
    } else if (lower.contains("[process]")) {
      categoryTag = "PROC";
      rawBracketTag = "[Process]";
      tagColor = const Color(0xFFF59E0B);
      prefixesToStrip = const ["[process]", "[proc]"];
    } else if (lower.contains("[sniffer]")) {
      categoryTag = "SNIFF";
      rawBracketTag = "[Sniffer]";
      tagColor = const Color(0xFFEC4899);
      prefixesToStrip = const ["[sniffer]", "[sniff]"];
    }

    var displayPayload = payload;
    if (prefixesToStrip.isNotEmpty) {
      final trimmed = displayPayload.trimLeft();
      final trimmedLower = trimmed.toLowerCase();
      for (final prefix in prefixesToStrip) {
        if (trimmedLower.startsWith(prefix)) {
          displayPayload = trimmed.substring(prefix.length).trimLeft();
          break;
        }
      }
    }
    return (
      tag: categoryTag,
      rawBracketTag: rawBracketTag,
      color: tagColor,
      displayPayload: displayPayload,
    );
  }

  const LogsScreen({super.key});

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogEntry {
  final ClashLog log;
  final String normalizedLevel;
  final String lowercaseLevel;
  final String lowercasePayload;
  final ({
    String? tag,
    String? rawBracketTag,
    Color? color,
    String displayPayload,
  }) category;

  _LogEntry(this.log)
      : normalizedLevel = LogsScreen.normalizeLevel(log.type),
        lowercaseLevel = LogsScreen.normalizeLevel(log.type).toLowerCase(),
        lowercasePayload = log.payload.toLowerCase(),
        category = LogsScreen.parseLogCategory(log.payload);

  bool matches({
    required String selectedLevel,
    required String searchKeyword,
  }) {
    if (selectedLevel != "ALL" && normalizedLevel != selectedLevel) {
      return false;
    }
    if (searchKeyword.isEmpty) return true;
    return lowercasePayload.contains(searchKeyword) ||
        lowercaseLevel.contains(searchKeyword);
  }
}

class _LogsScreenState extends State<LogsScreen> with AfterLayoutMixin {
  static const int _maxEntries = 2000;
  static const int _initialHistoryCount = 500;
  static const int _historyPageStep = 500;

  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<int> _logsVersion = ValueNotifier<int>(0);
  StreamSubscription<ClashLog>? _logSubscription;
  bool _isStreaming = true;
  bool _isTabActive = true;
  bool _autoScroll = true;
  bool _userScrolledUp = false;
  bool _isProgrammaticScroll = false;
  int _newLogsWhilePaused = 0;
  int _loadedHistoryLimit = _initialHistoryCount;
  bool _hasMoreHistory = false;
  bool _isLoadingMoreHistory = false;
  String _searchKeyword = "";
  String _selectedLevel = "ALL"; // ALL, INFO, WARN, ERROR, DEBUG
  final List<_LogEntry> _entries = [];
  Timer? _batchUpdateTimer;
  Timer? _reconnectTimer;
  final List<ClashLog> _pendingLogs = [];

  List<_LogEntry> _cachedFilteredEntries = [];
  final Map<String, int> _cachedLevelCounts = {
    "ALL": 0,
    "INFO": 0,
    "WARN": 0,
    "ERROR": 0,
    "DEBUG": 0,
  };

  void _notifyLogsChanged() {
    if (mounted) {
      _logsVersion.value++;
    }
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      final next = _searchController.text.trim().toLowerCase();
      if (next != _searchKeyword) {
        _searchKeyword = next;
        _recomputeLogCaches();
        _notifyLogsChanged();
      }
    });

    _scrollController.addListener(() {
      if (_isProgrammaticScroll || !_scrollController.hasClients) return;
      final max = _scrollController.position.maxScrollExtent;
      final current = _scrollController.position.pixels;
      if (max - current > 120) {
        if (!_userScrolledUp) {
          _userScrolledUp = true;
          _notifyLogsChanged();
        }
      } else {
        if (_userScrolledUp) {
          _userScrolledUp = false;
          _newLogsWhilePaused = 0;
          _notifyLogsChanged();
        }
      }
    });
    AppLifecycleStateNofity.onStateResumed(hashCode, _onStateResumed);
    AppLifecycleStateNofity.onStatePaused(hashCode, _onStatePaused);
    VPNService.onEventStateChanged.add(_onVpnStateChanged);
  }

  void _onVpnStateChanged(
    FlutterVpnServiceState state,
    Map<String, String> params,
  ) {
    if (!mounted) return;
    if (state == FlutterVpnServiceState.connected) {
      if (_isTabActive &&
          _isStreaming &&
          !AppLifecycleStateNofity.isPaused() &&
          _logSubscription == null) {
        _connectStream();
      }
    } else if (state == FlutterVpnServiceState.disconnected) {
      _stopLogStream();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // ignore: deprecated_member_use
    final active = TickerMode.of(context);
    if (_isTabActive != active) {
      _isTabActive = active;
      if (active) {
        if (_isStreaming && !AppLifecycleStateNofity.isPaused()) {
          if (_entries.isEmpty) {
            unawaited(_startLogStream());
          } else {
            VPNService.getStarted().then((started) {
              if (started && mounted && _isTabActive && _isStreaming) {
                _connectStream();
              }
            });
          }
        }
      } else {
        _batchUpdateTimer?.cancel();
        _pendingLogs.clear();
        _stopLogStream();
      }
    }
  }

  void _recomputeLogCaches() {
    int info = 0;
    int warn = 0;
    int error = 0;
    int debug = 0;
    final List<_LogEntry> filtered = [];
    final kw = _searchKeyword;

    for (final entry in _entries) {
      switch (entry.normalizedLevel) {
        case "ERROR":
          error++;
          break;
        case "WARN":
          warn++;
          break;
        case "DEBUG":
          debug++;
          break;
        case "INFO":
        default:
          info++;
          break;
      }

      if (entry.matches(selectedLevel: _selectedLevel, searchKeyword: kw)) {
        filtered.add(entry);
      }
    }

    _cachedFilteredEntries = filtered;
    _cachedLevelCounts["ALL"] = _entries.length;
    _cachedLevelCounts["INFO"] = info;
    _cachedLevelCounts["WARN"] = warn;
    _cachedLevelCounts["ERROR"] = error;
    _cachedLevelCounts["DEBUG"] = debug;
  }

  void _appendPendingLogs() {
    if (_pendingLogs.isEmpty) return;
    final incoming = List<ClashLog>.of(_pendingLogs);
    _pendingLogs.clear();

    final int maxKeep =
        _loadedHistoryLimit > _maxEntries ? _loadedHistoryLimit : _maxEntries;
    final bool willTrim = (_entries.length + incoming.length) > maxKeep;
    final kw = _searchKeyword;

    for (final log in incoming) {
      final entry = _LogEntry(log);
      _entries.add(entry);
      if (!willTrim) {
        _cachedLevelCounts["ALL"] = (_cachedLevelCounts["ALL"] ?? 0) + 1;
        _cachedLevelCounts[entry.normalizedLevel] =
            (_cachedLevelCounts[entry.normalizedLevel] ?? 0) + 1;
        if (entry.matches(selectedLevel: _selectedLevel, searchKeyword: kw)) {
          _cachedFilteredEntries.add(entry);
        }
      }
    }

    if (willTrim) {
      _entries.removeRange(0, _entries.length - maxKeep);
      _recomputeLogCaches();
    }
  }

  void _onStateResumed() {
    if (!mounted || !_isTabActive) return;
    if (_isStreaming && _logSubscription == null) {
      VPNService.getStarted().then((started) {
        if (started && mounted && _isTabActive && _isStreaming) {
          _connectStream();
        }
      });
    }
  }

  void _onStatePaused() {
    _batchUpdateTimer?.cancel();
    _pendingLogs.clear();
    _stopLogStream();
  }

  @override
  FutureOr<void> afterFirstLayout(BuildContext context) async {
    if (_isTabActive) {
      await _startLogStream();
    }
  }

  @override
  void dispose() {
    _batchUpdateTimer?.cancel();
    _reconnectTimer?.cancel();
    AppLifecycleStateNofity.onStateResumed(hashCode, null);
    AppLifecycleStateNofity.onStatePaused(hashCode, null);
    VPNService.onEventStateChanged.remove(_onVpnStateChanged);
    _stopLogStream();
    _searchController.dispose();
    _scrollController.dispose();
    _logsVersion.dispose();
    super.dispose();
  }

  Future<void> _startLogStream() async {
    _stopLogStream();

    // 1. Always load recent historical logs from file first so the view is never empty
    await _loadFileLogs();

    // 2. Connect real-time stream if VPN service is running
    if (!mounted || !_isTabActive || !_isStreaming || AppLifecycleStateNofity.isPaused()) {
      return;
    }
    final started = await VPNService.getStarted();
    if (started && mounted && _isTabActive && _isStreaming) {
      _connectStream();
    }
  }

  void _connectStream() {
    _stopLogStream();
    if (!_isStreaming || !_isTabActive || !mounted || AppLifecycleStateNofity.isPaused()) {
      return;
    }

    try {
      final stream = ClashHttpApi.getLogsStream(level: "debug");
      _logSubscription = stream.listen(
        (log) {
          if (!mounted || !_isStreaming || !_isTabActive) return;

          _pendingLogs.add(log);
          if (_userScrolledUp &&
              LogsScreen.matchesFilter(
                log,
                selectedLevel: _selectedLevel,
                searchKeyword: _searchKeyword,
              )) {
            _newLogsWhilePaused++;
          }

          _scheduleBatchUpdate();
        },
        onError: (_) {
          _scheduleStreamReconnect();
        },
        onDone: () {
          _scheduleStreamReconnect();
        },
        cancelOnError: true,
      );
    } catch (_) {
      _scheduleStreamReconnect();
    }
  }

  void _scheduleStreamReconnect() {
    if (!mounted || !_isStreaming || !_isTabActive || AppLifecycleStateNofity.isPaused()) {
      return;
    }
    if (_reconnectTimer?.isActive == true) return;
    _reconnectTimer = Timer(const Duration(seconds: 3), () async {
      if (!mounted || !_isStreaming || !_isTabActive || AppLifecycleStateNofity.isPaused()) {
        return;
      }
      final started = await VPNService.getStarted();
      if (started && mounted && _isStreaming && _isTabActive) {
        _connectStream();
      }
    });
  }

  void _scheduleBatchUpdate() {
    if (_batchUpdateTimer?.isActive == true) return;
    _batchUpdateTimer = Timer(const Duration(milliseconds: 120), () {
      if (!mounted || _pendingLogs.isEmpty) return;
      _appendPendingLogs();
      _notifyLogsChanged();

      if (_autoScroll && !_userScrolledUp && _scrollController.hasClients) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted &&
              _autoScroll &&
              !_userScrolledUp &&
              _scrollController.hasClients) {
            _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
          }
        });
      }
    });
  }

  Future<void> _loadFileLogs() async {
    try {
      final logs = await _readRecentLogsFromFile();
      if (!mounted) return;
      _entries
        ..clear()
        ..addAll(logs.map(_LogEntry.new));
      _userScrolledUp = false;
      _newLogsWhilePaused = 0;
      _recomputeLogCaches();
      _notifyLogsChanged();
      if (_autoScroll && _scrollController.hasClients) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _scrollController.hasClients) {
            _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
          }
        });
      }
    } catch (_) {}
  }

  Future<List<ClashLog>> _readRecentLogsFromFile({
    int limit = _initialHistoryCount,
  }) async {
    final List<ClashLog> loaded = [];
    try {
      final logPath = await PathUtils.serviceLogFilePath();
      final file = File(logPath);
      if (await file.exists()) {
        final result = await _parseLinesFromTail(file, limit: limit);
        if (result.$1.isNotEmpty) {
          _hasMoreHistory = result.$2;
          return result.$1;
        }
      }

      // Fallback to std error file if core log doesn't exist or is empty
      final errPath = await PathUtils.serviceStdErrorFilePath();
      final errFile = File(errPath);
      if (await errFile.exists()) {
        final result = await _parseLinesFromTail(errFile, limit: limit);
        _hasMoreHistory = result.$2;
        return result.$1;
      }
      _hasMoreHistory = false;
    } catch (_) {}
    return loaded;
  }

  Future<void> _loadMoreHistory() async {
    if (_isLoadingMoreHistory || !_hasMoreHistory) return;
    _isLoadingMoreHistory = true;
    _notifyLogsChanged();
    try {
      final nextLimit = _loadedHistoryLimit + _historyPageStep;
      final logs = await _readRecentLogsFromFile(limit: nextLimit);
      if (!mounted) return;
      _loadedHistoryLimit = nextLimit;
      if (logs.isNotEmpty) {
        final existingCount = _entries.length;
        final prevMaxExtent = _scrollController.hasClients
            ? _scrollController.position.maxScrollExtent
            : 0.0;
        final prevOffset =
            _scrollController.hasClients ? _scrollController.offset : 0.0;
        final extraCount = logs.length - existingCount;
        if (extraCount > 0) {
          final older = logs.take(extraCount).map(_LogEntry.new).toList();
          _entries.insertAll(0, older);
          _recomputeLogCaches();
          _notifyLogsChanged();
          if (_scrollController.hasClients) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted || !_scrollController.hasClients) return;
              final newMaxExtent = _scrollController.position.maxScrollExtent;
              final delta = newMaxExtent - prevMaxExtent;
              if (delta > 0) {
                _scrollController.jumpTo(
                  (prevOffset + delta).clamp(0.0, newMaxExtent),
                );
              }
            });
          }
        }
      }
    } finally {
      _isLoadingMoreHistory = false;
      if (mounted) _notifyLogsChanged();
    }
  }

  static Future<(List<ClashLog>, bool)> _parseLinesFromTail(
    File file, {
    int limit = _initialHistoryCount,
  }) async {
    final List<ClashLog> logs = [];
    bool hasMore = false;
    try {
      final length = await file.length();
      if (length == 0) return (logs, false);

      List<String> lines;
      final int maxReadBytes =
          (limit * 768).clamp(384 * 1024, 5 * 1024 * 1024);
      if (length > maxReadBytes) {
        hasMore = true;
        final raf = await file.open(mode: FileMode.read);
        try {
          await raf.setPosition(length - maxReadBytes);
          final bytes = await raf.read(maxReadBytes);
          final text = utf8.decode(bytes, allowMalformed: true);
          lines = const LineSplitter().convert(text);
          if (lines.isNotEmpty) {
            lines.removeAt(0); // discard incomplete line
          }
        } finally {
          await raf.close();
        }
      } else {
        lines = await file.readAsLines();
      }

      final nonEmpty = lines.where((l) => l.trim().isNotEmpty).toList();
      if (nonEmpty.length > limit) {
        hasMore = true;
      }
      final recent =
          nonEmpty.length > limit ? nonEmpty.sublist(nonEmpty.length - limit) : nonEmpty;
      for (final line in recent) {
        logs.add(ClashLog.fromLogLine(line));
      }
    } catch (_) {}
    return (logs, hasMore);
  }

  void _stopLogStream() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _logSubscription?.cancel();
    _logSubscription = null;
  }

  Color _getLevelColor(String type) {
    switch (LogsScreen.normalizeLevel(type)) {
      case "ERROR":
        return const Color(0xFFEF4444);
      case "WARN":
        return const Color(0xFFF59E0B);
      case "INFO":
        return const Color(0xFF3B82F6);
      case "DEBUG":
        return const Color(0xFFA855F7);
      default:
        return const Color(0xFF64748B);
    }
  }

  String _formatTime(DateTime time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    final s = time.second.toString().padLeft(2, '0');
    final ms = (time.millisecond).toString().padLeft(3, '0');
    return "$h:$m:$s.$ms";
  }

  String _formatFullDateTime(DateTime time) {
    final y = time.year.toString();
    final mo = time.month.toString().padLeft(2, '0');
    final d = time.day.toString().padLeft(2, '0');
    return "$y-$mo-$d ${_formatTime(time)}";
  }

  Future<void> _copyAllLogs() async {
    final tcontext = Translations.of(context);
    final text = _cachedFilteredEntries
        .map(
          (e) =>
              "[${_formatTime(e.log.time)}] [${e.normalizedLevel}] ${e.log.payload}",
        )
        .join('\n');
    if (text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(tcontext.meta.copySuccess),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _copySingleLog(_LogEntry entry) async {
    final tcontext = Translations.of(context);
    await Clipboard.setData(ClipboardData(text: entry.log.payload));
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(tcontext.meta.copiedLogContent),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showLogDetail(_LogEntry entry) {
    final log = entry.log;
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final level = entry.normalizedLevel;
    final color = _getLevelColor(level);
    final category = entry.category;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? ThemeDefine.kColorDarkInner : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            12,
            20,
            MediaQuery.of(sheetContext).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      level,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (category.tag != null) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: (category.color ?? Colors.blueGrey)
                            .withValues(alpha: isDark ? 0.2 : 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        category.tag!,
                        style: TextStyle(
                          color: category.color ?? Colors.blueGrey,
                          fontWeight: FontWeight.w700,
                          fontSize: 11.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(width: 8),
                  Text(
                    _formatFullDateTime(log.time),
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.pop(sheetContext),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Content box
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxHeight: 360),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF262629) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: theme.dividerColor.withValues(alpha: 0.2),
                  ),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    log.payload,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12.5,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Action Buttons
              Row(
                children: [
                  if (category.rawBracketTag != null) ...[
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(sheetContext);
                          final tag = category.rawBracketTag!;
                          _searchController.value = TextEditingValue(
                            text: tag,
                            selection: TextSelection.collapsed(offset: tag.length),
                          );
                        },
                        icon: const Icon(Icons.filter_alt_outlined, size: 18),
                        label: Text(
                          tcontext.meta.filterCategory(p: category.tag!),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: log.payload));
                        if (!mounted) return;
                        if (sheetContext.mounted) {
                          Navigator.pop(sheetContext);
                        }
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(tcontext.meta.copiedLogContent),
                            duration: const Duration(seconds: 1),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy_rounded, size: 18),
                      label: Text(tcontext.meta.copyLog),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _scrollToBottom({bool animate = true}) {
    if (!_scrollController.hasClients) return;
    _isProgrammaticScroll = true;
    final target = _scrollController.position.maxScrollExtent;
    _userScrolledUp = false;
    _newLogsWhilePaused = 0;
    _notifyLogsChanged();
    if (animate) {
      _scrollController
          .animateTo(
            target,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          )
          .whenComplete(() {
            _isProgrammaticScroll = false;
            if (mounted &&
                _autoScroll &&
                !_userScrolledUp &&
                _scrollController.hasClients) {
              final latestMax = _scrollController.position.maxScrollExtent;
              if ((latestMax - _scrollController.position.pixels).abs() > 8) {
                _scrollController.jumpTo(latestMax);
              }
            }
          });
    } else {
      _scrollController.jumpTo(target);
      _isProgrammaticScroll = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final actions = [
      // Refresh / Reload
      IconButton(
        tooltip: tcontext.meta.refresh,
        icon: const Icon(Icons.refresh_rounded, size: 20),
        onPressed: () {
          HapticFeedback.selectionClick();
          _startLogStream();
        },
      ),
      // Auto-scroll toggle
      IconButton(
        tooltip: _autoScroll
            ? tcontext.meta.autoScrollEnabled
            : tcontext.meta.autoScrollDisabled,
        icon: Icon(
          Icons.vertical_align_bottom_rounded,
          color: _autoScroll
              ? ThemeDefine.kColorBlue
              : theme.colorScheme.onSurface.withValues(alpha: 0.5),
        ),
        onPressed: () {
          HapticFeedback.selectionClick();
          setState(() {
            _autoScroll = !_autoScroll;
          });
          if (_autoScroll) {
            _scrollToBottom();
          }
        },
      ),
      // Pause/Resume Stream
      IconButton(
        tooltip: _isStreaming
            ? tcontext.meta.pauseLogs
            : tcontext.meta.resumeLogs,
        icon: Icon(
          _isStreaming
              ? Icons.pause_rounded
              : Icons.play_arrow_rounded,
          color: _isStreaming
              ? theme.colorScheme.onSurface.withValues(alpha: 0.6)
              : Colors.orange,
        ),
        onPressed: () {
          HapticFeedback.selectionClick();
          setState(() {
            _isStreaming = !_isStreaming;
          });
          if (_isStreaming) {
            _connectStream();
          } else {
            _batchUpdateTimer?.cancel();
            _pendingLogs.clear();
            _stopLogStream();
          }
        },
      ),
      // Copy all filtered logs (disabled when empty)
      ValueListenableBuilder<int>(
        valueListenable: _logsVersion,
        builder: (context, _, _) {
          final hasFiltered = _cachedFilteredEntries.isNotEmpty;
          return IconButton(
            tooltip: tcontext.meta.copy,
            icon: Icon(
              Icons.copy_rounded,
              size: 20,
              color: hasFiltered
                  ? null
                  : theme.colorScheme.onSurface.withValues(alpha: 0.25),
            ),
            onPressed: hasFiltered
                ? () {
                    HapticFeedback.selectionClick();
                    _copyAllLogs();
                  }
                : null,
          );
        },
      ),
      // Clear logs (disabled when empty, also resets scroll-pause banner)
      ValueListenableBuilder<int>(
        valueListenable: _logsVersion,
        builder: (context, _, _) {
          final hasLogs = _entries.isNotEmpty;
          return IconButton(
            tooltip: tcontext.meta.clear,
            icon: Icon(
              Icons.delete_outline_rounded,
              size: 22,
              color: hasLogs
                  ? null
                  : theme.colorScheme.onSurface.withValues(alpha: 0.25),
            ),
            onPressed: hasLogs
                ? () {
                    HapticFeedback.lightImpact();
                    _batchUpdateTimer?.cancel();
                    _entries.clear();
                    _pendingLogs.clear();
                    _userScrolledUp = false;
                    _newLogsWhilePaused = 0;
                    _recomputeLogCaches();
                    _notifyLogsChanged();
                  }
                : null,
          );
        },
      ),
    ];

    return Scaffold(
      appBar: WmimoAppBar(
        title: tcontext.meta.coreLog,
        badge: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 7,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            color: ThemeDefine.kColorBlue.withValues(
              alpha: isDark ? 0.25 : 0.12,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ValueListenableBuilder<int>(
            valueListenable: _logsVersion,
            builder: (context, _, _) {
              final isFiltered =
                  _searchKeyword.isNotEmpty || _selectedLevel != "ALL";
              final text = isFiltered
                  ? "${_cachedFilteredEntries.length}/${_entries.length}"
                  : "${_entries.length}";
              return Text(
                text,
                style: TextStyle(
                  color: ThemeDefine.kColorBlue,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              );
            },
          ),
        ),
        actions: actions,
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
          child: Column(
            children: [
              // Search bar (isolated from 120ms streaming rebuilds) and level filters
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    WmimoSearchBar(
                      controller: _searchController,
                      hintText:
                          "${tcontext.meta.search}${tcontext.meta.searchLogsHint}",
                    ),
                    const SizedBox(height: 8),

                    // Level Filter Chips with Live Counters
                    ValueListenableBuilder<int>(
                      valueListenable: _logsVersion,
                      builder: (context, _, _) {
                        final counts = _cachedLevelCounts;
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildLevelChip("ALL", counts["ALL"] ?? 0),
                              const SizedBox(width: 6),
                              _buildLevelChip("INFO", counts["INFO"] ?? 0, color: const Color(0xFF3B82F6)),
                              const SizedBox(width: 6),
                              _buildLevelChip("WARN", counts["WARN"] ?? 0, color: const Color(0xFFF59E0B)),
                              const SizedBox(width: 6),
                              _buildLevelChip("ERROR", counts["ERROR"] ?? 0, color: const Color(0xFFEF4444)),
                              const SizedBox(width: 6),
                              _buildLevelChip("DEBUG", counts["DEBUG"] ?? 0, color: const Color(0xFFA855F7)),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Logs Console View (isolated rebuild on incoming logs)
              Expanded(
                child: ValueListenableBuilder<int>(
                  valueListenable: _logsVersion,
                  builder: (context, _, _) {
                    final filtered = _cachedFilteredEntries;
                    return Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: isDark
                                ? ThemeDefine.kColorDarkInner
                                : const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: theme.dividerColor.withValues(alpha: 0.35),
                              width: 0.8,
                            ),
                          ),
                          child: filtered.isEmpty
                              ? Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.terminal_rounded,
                                        size: 48,
                                        color: theme.colorScheme.onSurface.withValues(alpha: 0.25),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        _entries.isEmpty
                                            ? tcontext.meta.noLogsPrompt
                                            : tcontext.meta.noFilterResults,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : SelectionArea(
                                  child: RefreshIndicator(
                                    onRefresh: _startLogStream,
                                    child: ListView.builder(
                                      controller: _scrollController,
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                      cacheExtent: 300,
                                      addAutomaticKeepAlives: false,
                                      itemCount: filtered.length + (_hasMoreHistory ? 1 : 0),
                                      itemBuilder: (context, index) {
                                        if (_hasMoreHistory && index == 0) {
                                          return Center(
                                            child: Padding(
                                              padding: const EdgeInsets.only(bottom: 6),
                                              child: TextButton.icon(
                                                onPressed: _isLoadingMoreHistory ? null : _loadMoreHistory,
                                                icon: _isLoadingMoreHistory
                                                    ? const SizedBox(
                                                        width: 14,
                                                        height: 14,
                                                        child: CircularProgressIndicator(strokeWidth: 2),
                                                      )
                                                    : const Icon(Icons.history_rounded, size: 16),
                                                label: Text(
                                                  '$_loadedHistoryLimit + $_historyPageStep',
                                                  style: const TextStyle(fontSize: 12),
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        final itemIndex = _hasMoreHistory ? index - 1 : index;
                                        return RepaintBoundary(
                                          child: _buildLogItem(filtered[itemIndex]),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                        ),

                        // Floating Jump-to-Bottom Banner (When user scrolled up and new logs arrive)
                        if (_userScrolledUp && filtered.isNotEmpty)
                          Positioned(
                            bottom: 12,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Material(
                                elevation: 4,
                                borderRadius: BorderRadius.circular(20),
                                color: ThemeDefine.kColorBlue,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: _scrollToBottom,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.arrow_downward_rounded, size: 16, color: Colors.white),
                                        const SizedBox(width: 6),
                                        Text(
                                          _newLogsWhilePaused > 0
                                              ? "${tcontext.meta.scrollToLatest} ${tcontext.meta.newLogsCount(p: _newLogsWhilePaused.toString())}"
                                              : tcontext.meta.scrollToBottom,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelChip(String level, int count, {Color? color}) {
    final isSelected = _selectedLevel == level;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final chipColor = color ?? ThemeDefine.kColorBlue;

    return Material(
      color: isSelected
          ? chipColor
          : (isDark ? const Color(0xFF262629) : const Color(0xFFF1F5F9)),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          if (_selectedLevel != level) {
            _selectedLevel = level;
            _recomputeLogCaches();
            _notifyLogsChanged();
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                level,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? Colors.white
                      : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0.5),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.25)
                      : (isDark ? Colors.black26 : Colors.black12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  "$count",
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogItem(_LogEntry entry) {
    final log = entry.log;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final level = entry.normalizedLevel;
    final color = _getLevelColor(level);
    final timeStr = _formatTime(log.time);

    final parsedCategory = entry.category;
    final categoryTag = parsedCategory.tag;
    final tagColor = parsedCategory.color;
    final displayPayload = parsedCategory.displayPayload;

    Color textColor;
    if (level == "ERROR") {
      textColor = const Color(0xFFEF4444);
    } else if (level == "WARN") {
      textColor = isDark ? const Color(0xFFFBBF24) : const Color(0xFFD97706);
    } else {
      textColor = isDark ? const Color(0xFFE2E8F0) : const Color(0xFF1E293B);
    }

    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: () => _showLogDetail(entry),
      onLongPress: () {
        HapticFeedback.selectionClick();
        _copySingleLog(entry);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.5, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timestamp
            Text(
              timeStr,
              style: TextStyle(
                fontSize: 10,
                fontFamily: 'monospace',
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ),
            const SizedBox(width: 6),

            // Level Tag Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0.5),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                level,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
            const SizedBox(width: 4),

            // Category tag (DNS, TCP, UDP, etc.)
            if (categoryTag != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 3.5, vertical: 0.5),
                decoration: BoxDecoration(
                  color: (tagColor ?? Colors.blueGrey).withValues(alpha: isDark ? 0.2 : 0.12),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  categoryTag,
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    color: tagColor ?? (isDark ? Colors.blueGrey.shade200 : Colors.blueGrey.shade800),
                  ),
                ),
              ),
              const SizedBox(width: 4),
            ],

            // Log Payload Content
            Expanded(
              child: Text(
                displayPayload,
                style: TextStyle(
                  fontSize: 11,
                  fontFamily: 'monospace',
                  height: 1.35,
                  color: textColor,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
