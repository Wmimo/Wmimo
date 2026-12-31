import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as path;

import 'package:wmimo/app/clash/clash_config.dart';
import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/biz.dart';
import 'package:wmimo/app/modules/board_provider_notice_manager.dart';
import 'package:wmimo/app/modules/clash_setting_manager.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/screens/rules_screen.dart';
import 'package:wmimo/screens/logs_screen.dart';
import 'package:wmimo/app/utils/app_hotkey_manager.dart';
import 'package:wmimo/app/utils/app_lifecycle_state_notify.dart';
import 'package:wmimo/app/utils/app_scheme_actions.dart';
import 'package:wmimo/app/utils/home_widget_service.dart';
import 'package:wmimo/app/utils/log.dart';
import 'package:wmimo/app/utils/mobile_permission_helper.dart';
import 'package:wmimo/app/utils/move_to_background_utils.dart';
import 'package:wmimo/app/utils/node_delay_cache.dart';
import 'package:wmimo/app/utils/node_selection_cache.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/app/utils/platform_utils.dart';
import 'package:wmimo/app/utils/proxy_node_loader.dart';
import 'package:wmimo/app/utils/vpn_action_handler.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/add_profile_by_import_from_file_screen.dart';
import 'package:wmimo/screens/add_profile_by_scan_qrcode_screen.dart';
import 'package:wmimo/screens/add_profile_by_url_screen.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/file_view_screen.dart';
import 'package:wmimo/screens/group_helper.dart';
import 'package:wmimo/screens/net_check_screen.dart';
import 'package:wmimo/screens/speed_test_screen.dart';
import 'package:wmimo/screens/profiles_board_screen.dart';
import 'package:wmimo/screens/proxy_board_screen.dart';
import 'package:wmimo/screens/widgets/sidebar_traffic_card.dart';
import 'package:wmimo/screens/settings_screen.dart';
import 'package:wmimo/screens/perapp_android_screen.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/ip_info_card.dart';
import 'package:wmimo/screens/widgets/segmented_elevated_button.dart';
import 'package:wmimo/screens/widgets/traffic_chart_card.dart';
import 'package:wmimo/screens/widgets/website_test_card.dart';
import 'package:wmimo/screens/widgets/home_cards_manager_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:libclash_vpn_service/state.dart';
import 'package:libclash_vpn_service/vpn_service.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:tuple/tuple.dart';

class ProxyHttpOverrides extends HttpOverrides {
  ProxyHttpOverrides(this.proxyPort);

  final int proxyPort;

  static String resolveProxy(Uri uri, int proxyPort) {
    if (proxyPort <= 0) return "DIRECT";
    final host = uri.host.toLowerCase();
    if (host == "localhost" || host == "127.0.0.1" || host == "::1") {
      return "DIRECT";
    }
    return "PROXY 127.0.0.1:$proxyPort; DIRECT";
  }

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.findProxy = (Uri uri) => resolveProxy(uri, proxyPort);
    return client;
  }
}

class HomeScreenWidgetPart1 extends StatefulWidget {
  final Function(int tabIndex)? onNavigateToTab;
  const HomeScreenWidgetPart1({super.key, this.onNavigateToTab});

  static Future<void> refreshQuickActions() async {
    if (!Platform.isIOS && !Platform.isAndroid) {
      return;
    }
    try {
      final qa = QuickActions();
      await qa.setShortcutItems(<ShortcutItem>[
        ShortcutItem(
          type: AppSchemeActions.connectAction(),
          localizedTitle: t.meta.connect,
          icon: 'ic_launcher',
        ),
        ShortcutItem(
          type: AppSchemeActions.disconnectAction(),
          localizedTitle: t.meta.disconnect,
          icon: 'ic_launcher',
        ),
        ShortcutItem(
          type: 'open_proxies',
          localizedTitle: t.meta.proxy,
          icon: 'ic_launcher',
        ),
        ShortcutItem(
          type: 'open_profiles',
          localizedTitle: t.meta.myProfiles,
          icon: 'ic_launcher',
        ),
      ]);
    } catch (err) {
      Log.w("refreshQuickActions exception ${err.toString()}");
    }
  }

  @override
  State<HomeScreenWidgetPart1> createState() => _HomeScreenWidgetPart1();
}

class _HomeScreenWidgetPart1 extends State<HomeScreenWidgetPart1> {
  static final String _kNoSpeed = "↑ 0 B/s   ↓ 0 B/s";
  static final String _kNoTrafficTotal = "↑ 0 B   ↓ 0 B";
  final FocusNode _focusNodeConnect = FocusNode();
  FlutterVpnServiceState _state = FlutterVpnServiceState.disconnected;
  bool? _desiredConnected;
  Timer? _debounceToggleTimer;
  Timer? _timerStateChecker;
  Timer? _timerConnectToCore;
  QuickActions? _quickActions;
  bool _quickActionWorking = false;
  bool _isSwitchOperating = false;

  bool get _isEffectiveConnected {
    if (_desiredConnected != null) {
      return _desiredConnected!;
    }
    return _state == FlutterVpnServiceState.connected ||
        _state == FlutterVpnServiceState.connecting;
  }

  bool get _isTransitioning {
    if (_desiredConnected != null) {
      final actualConnected = _state == FlutterVpnServiceState.connected;
      if (_desiredConnected != actualConnected) return true;
    }
    return _state == FlutterVpnServiceState.connecting ||
        _state == FlutterVpnServiceState.disconnecting ||
        _state == FlutterVpnServiceState.reasserting;
  }

  final ValueNotifier<int> _chartTick = ValueNotifier<int>(0);
  final List<TrafficDataRecord> _trafficHistory = [];
  final ValueNotifier<String> _trafficSpeed = ValueNotifier<String>(_kNoSpeed);
  final ValueNotifier<String> _trafficTotal = ValueNotifier<String>(
    _kNoTrafficTotal,
  );
  final ValueNotifier<num> _uploadSpeedRaw = ValueNotifier<num>(0);
  final ValueNotifier<num> _downloadSpeedRaw = ValueNotifier<num>(0);
  final ValueNotifier<num> _uploadTotalRaw = ValueNotifier<num>(0);
  final ValueNotifier<num> _downloadTotalRaw = ValueNotifier<num>(0);
  final ValueNotifier<num> _memoryRaw = ValueNotifier<num>(0);
  final ValueNotifier<String> _proxyNow = ValueNotifier<String>("");
  final ValueNotifier<int?> _proxyNowDelay = ValueNotifier<int?>(null);
  final ValueNotifier<String> _connectedDuration = ValueNotifier<String>("");
  DateTime? _connectedSince;
  Timer? _uptimeTimer;
  bool _proxyNowUpdating = false;
  bool _testingCurrentNode = false;
  bool _updatingCurrentProfile = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    for (int i = 59; i >= 0; i--) {
      _trafficHistory.add(TrafficDataRecord(
        time: now.subtract(Duration(seconds: i)),
        upload: 0.0,
        download: 0.0,
      ));
    }
    VPNService.onEventStateChanged.add(_onStateChanged);
    VpnActionHandler.vpnConnect = _vpnConnect;
    VpnActionHandler.vpnDisconnect = _vpnDisconnect;
    VpnActionHandler.vpnReconnect = _vpnReconnect;
    AppLifecycleStateNofity.onStateResumed(hashCode, _onStateResumed);
    AppLifecycleStateNofity.onStatePaused(hashCode, _onStatePaused);
    ProfileManager.onEventCurrentChanged.add(_onCurrentChanged);
    ProfileManager.onEventAdd.add(_onProfileAdded);
    ProfileManager.onEventRemove.add(_onCurrentChanged);
    ProfileManager.onEventUpdate.add(_onUpdate);
    BoardProviderNoticeManager.onEventCheck.add(_onNoticeUpdate);
    BoardProviderNoticeManager.onEventReaded.add(_onNoticeReaded);
    if (!AppLifecycleStateNofity.isPaused()) {
      _onStateResumed();
    }
    Biz.onEventInitAllFinish.add(_onInitAllFinishEvent);
    ClashSettingManager.onEventModeChanged.add(_onModeChangedEvent);
    Biz.onEventProxySelected.add(_onProxySelectedEvent);
    SettingManager.onSideBySideLayoutChanged.add(_onLayoutChangedEvent);
    SettingManager.onHomeCardsChanged.add(_onLayoutChangedEvent);
    AppHotkeyManager.stateChangeTick.addListener(_onLayoutChangedEvent);
    _updateProxyNow();
  }

  Future<void> _onInitAllFinishEvent() async {
    if (Platform.isAndroid) {
      final appSetting = SettingManager.getConfig();
      FlutterVpnService.setExcludeFromRecents(appSetting.excludeFromRecent);
      FlutterVpnService.updateVpnKeepAlive(appSetting.keepVpnOnTaskRemoved);
      FlutterVpnService.updateWakeLock(appSetting.wakeLock);
      FlutterVpnService.updateAutoConnectAtBoot(appSetting.autoConnectAtBoot);
    }
    await _onInitAllFinish();
  }

  void _onLayoutChangedEvent() {
    if (!mounted) return;
    setState(() {});
  }

  void _onModeChangedEvent() {
    if (!mounted) return;
    setState(() {});
    _updateProxyNow();
  }

  void _onProxySelectedEvent(String nodeName) {
    if (!mounted) return;
    if (nodeName.isNotEmpty) {
      _proxyNow.value = nodeName;
    }
    if (_state == FlutterVpnServiceState.connected) {
      _updateProxyNow();
    }
  }

  @override
  void dispose() {
    _currentChangedDebounce?.cancel();
    _timerStateChecker?.cancel();
    _timerStateChecker = null;
    _timerConnectToCore?.cancel();
    _timerConnectToCore = null;
    Biz.onEventInitAllFinish.remove(_onInitAllFinishEvent);
    ClashSettingManager.onEventModeChanged.remove(_onModeChangedEvent);
    Biz.onEventProxySelected.remove(_onProxySelectedEvent);
    SettingManager.onSideBySideLayoutChanged.remove(_onLayoutChangedEvent);
    SettingManager.onHomeCardsChanged.remove(_onLayoutChangedEvent);
    AppHotkeyManager.stateChangeTick.removeListener(_onLayoutChangedEvent);
    VPNService.onEventStateChanged.remove(_onStateChanged);
    AppLifecycleStateNofity.onStateResumed(hashCode, null);
    AppLifecycleStateNofity.onStatePaused(hashCode, null);
    ProfileManager.onEventCurrentChanged.remove(_onCurrentChanged);
    ProfileManager.onEventAdd.remove(_onProfileAdded);
    ProfileManager.onEventRemove.remove(_onCurrentChanged);
    ProfileManager.onEventUpdate.remove(_onUpdate);
    BoardProviderNoticeManager.onEventCheck.remove(_onNoticeUpdate);
    BoardProviderNoticeManager.onEventReaded.remove(_onNoticeReaded);
    _debounceToggleTimer?.cancel();
    _uptimeTimer?.cancel();
    _uptimeTimer = null;
    _chartTick.dispose();
    _trafficSpeed.dispose();
    _trafficTotal.dispose();
    _uploadSpeedRaw.dispose();
    _downloadSpeedRaw.dispose();
    _uploadTotalRaw.dispose();
    _downloadTotalRaw.dispose();
    _memoryRaw.dispose();
    _proxyNow.dispose();
    _proxyNowDelay.dispose();
    _connectedDuration.dispose();
    _focusNodeConnect.dispose();
    super.dispose();
  }

  void initQuickAction() async {
    if (!Platform.isIOS && !Platform.isAndroid) {
      return;
    }
    String connect = AppSchemeActions.connectAction();
    String disconnect = AppSchemeActions.disconnectAction();
    const String openProxies = 'open_proxies';
    const String openProfiles = 'open_profiles';
    try {
      final tcontext = Translations.of(context);
      _quickActions ??= QuickActions();
      await _quickActions!.initialize((String shortcutType) async {
        if (_quickActionWorking) {
          return;
        }
        _quickActionWorking = true;
        var state = await VPNService.getState();
        if (shortcutType == connect) {
          if (state != FlutterVpnServiceState.invalid &&
              state != FlutterVpnServiceState.disconnected) {
            MoveToBackgroundUtils.moveToBackground(
              duration: const Duration(milliseconds: 300),
            );
            _quickActionWorking = false;
            return;
          }

          bool ok = await start("quickAction");
          if (ok) {
            MoveToBackgroundUtils.moveToBackground(
              duration: const Duration(milliseconds: 300),
            );
          }
        } else if (shortcutType == disconnect) {
          if (state == FlutterVpnServiceState.connected) {
            await stop();
          }
          MoveToBackgroundUtils.moveToBackground(
            duration: const Duration(milliseconds: 300),
          );
        } else if (shortcutType == openProxies) {
          if (widget.onNavigateToTab != null) {
            widget.onNavigateToTab!(1);
          } else if (mounted) {
            await Navigator.push(
              context,
              MaterialPageRoute(
                settings: ProxyBoardScreen.routSettings(),
                builder: (context) => ProxyBoardScreen(),
              ),
            );
          }
        } else if (shortcutType == openProfiles) {
          if (widget.onNavigateToTab != null) {
            widget.onNavigateToTab!(2);
          }
        }
        _quickActionWorking = false;
      });

      await _quickActions!.setShortcutItems(<ShortcutItem>[
        ShortcutItem(
          type: connect,
          localizedTitle: tcontext.meta.connect,
          icon: 'ic_launcher',
        ),
        ShortcutItem(
          type: disconnect,
          localizedTitle: tcontext.meta.disconnect,
          icon: 'ic_launcher',
        ),
        ShortcutItem(
          type: openProxies,
          localizedTitle: tcontext.meta.proxy,
          icon: 'ic_launcher',
        ),
        ShortcutItem(
          type: openProfiles,
          localizedTitle: tcontext.meta.myProfiles,
          icon: 'ic_launcher',
        ),
      ]);
    } catch (err) {
      Log.w("initQuickAction exception ${err.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final connected = _isEffectiveConnected;
    final isTransitioning = _isTransitioning;
    final currentProfile = ProfileManager.getCurrent();
    final settings = SettingManager.getConfig();
    Tuple2<bool, String>? tranfficExpire;
    if (currentProfile != null && currentProfile.isRemote() && currentProfile.expire.isNotEmpty) {
      tranfficExpire = currentProfile.getExpireTime(settings.languageTag);
    }
    final Widget statusAndNodeInfo = Row(
      children: [
        AnimatedContainer(
          duration: ThemeDefine.duration(const Duration(milliseconds: 240)),
          curve: ThemeDefine.kCurveStandard,
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: connected
                ? ThemeDefine.kColorGreenBright
                : (isTransitioning
                    ? ThemeDefine.kColorBlue
                    : const Color(0xFF94A3B8)),
            shape: BoxShape.circle,
            boxShadow: connected
                ? [
                    BoxShadow(
                      color: ThemeDefine.kColorGreenBright.withValues(alpha: 0.45),
                      blurRadius: 8,
                      spreadRadius: 1.5,
                    ),
                  ]
                : const [],
          ),
        ),
        const SizedBox(width: 8),
        AnimatedSwitcher(
          duration: ThemeDefine.duration(const Duration(milliseconds: 180)),
          switchInCurve: ThemeDefine.kCurveStandard,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.25),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: Text(
            isTransitioning
                ? tcontext.meta.connecting
                : (connected
                    ? tcontext.meta.connected
                    : tcontext.meta.disconnected),
            key: ValueKey<String>(
              isTransitioning
                  ? 'connecting'
                  : (connected ? 'connected' : 'disconnected'),
            ),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ),
        if (isTransitioning) ...[
          const SizedBox(width: 8),
          SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: ThemeDefine.kColorBlue,
            ),
          ),
        ] else if (connected) ...[
          ValueListenableBuilder<String>(
            valueListenable: _connectedDuration,
            builder: (context, uptime, _) {
              if (uptime.isEmpty) {
                return const SizedBox.shrink();
              }
              return Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  '· $uptime',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                  ),
                ),
              );
            },
          ),
        ],
        const SizedBox(width: 8),
        Flexible(
          child: ValueListenableBuilder<String>(
            valueListenable: _proxyNow,
            builder: (context, proxyName, _) {
              if (proxyName.trim().isEmpty) {
                return const SizedBox.shrink();
              }
              return InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () async {
                  if (widget.onNavigateToTab != null) {
                    widget.onNavigateToTab!(1);
                    return;
                  }
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      settings: ProxyBoardScreen.routSettings(),
                      builder: (context) => ProxyBoardScreen(),
                    ),
                  );
                  _updateProxyNow();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black)
                        .withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: AnimatedSwitcher(
                    duration: ThemeDefine.duration(const Duration(milliseconds: 180)),
                    switchInCurve: ThemeDefine.kCurveStandard,
                    transitionBuilder: (child, animation) =>
                        FadeTransition(opacity: animation, child: child),
                    child: Row(
                      key: ValueKey<String>(proxyName),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            proxyName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.88),
                              fontFamilyFallback:
                                  Platform.isWindows ? const ['Emoji'] : null,
                            ),
                          ),
                        ),
                        if (connected)
                          ValueListenableBuilder<int?>(
                            valueListenable: _proxyNowDelay,
                            builder: (context, delay, _) {
                              return InkWell(
                                borderRadius: BorderRadius.circular(4),
                                onTap: _testingCurrentNode
                                    ? null
                                    : _testCurrentNodeDelay,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: AnimatedSwitcher(
                                    duration: ThemeDefine.durationMicro,
                                    transitionBuilder: (child, animation) =>
                                        ScaleTransition(
                                      scale: animation,
                                      child: FadeTransition(
                                        opacity: animation,
                                        child: child,
                                      ),
                                    ),
                                    child: _testingCurrentNode
                                        ? SizedBox(
                                            key: const ValueKey('testing'),
                                            width: 11,
                                            height: 11,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 1.6,
                                              color: ThemeDefine.kColorBlue,
                                            ),
                                          )
                                        : (delay != null && delay > 0)
                                            ? Text(
                                                '${delay}ms',
                                                key: ValueKey<String>('delay_$delay'),
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w700,
                                                  color: delay < 300
                                                      ? ThemeDefine.kColorGreenBright
                                                      : (delay < 800
                                                          ? ThemeDefine.kColorAmber
                                                          : ThemeDefine.kColorRed),
                                                ),
                                              )
                                            : Icon(
                                                Icons.bolt_rounded,
                                                key: const ValueKey('bolt'),
                                                size: 14,
                                                color: ThemeDefine.kColorBlue
                                                    .withValues(alpha: 0.85),
                                              ),
                                  ),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );

    final topDensity = settings.ui.homeTopDensity;
    final connectStyle = settings.ui.homeConnectStyle;
    final topLayout = settings.ui.homeTopLayout;
    final cardSpacing = settings.ui.homeCardSpacing;
    final splitRatio = settings.ui.homeSplitRatio;

    final double controlHeight = switch (topDensity) {
      ThemeDefine.kDensityCompact => 36.0,
      ThemeDefine.kDensityLarge => 46.0,
      _ => 40.0,
    };
    final double cardPad = switch (topDensity) {
      ThemeDefine.kDensityCompact => 10.0,
      ThemeDefine.kDensityLarge => 14.0,
      _ => 12.0,
    };
    final double innerGap = switch (topDensity) {
      ThemeDefine.kDensityCompact => 8.0,
      ThemeDefine.kDensityLarge => 10.0,
      _ => 9.0,
    };
    final double buttonFontSize = switch (topDensity) {
      ThemeDefine.kDensityCompact => 13.0,
      ThemeDefine.kDensityLarge => 14.5,
      _ => 13.5,
    };
    final int leftFlex = switch (splitRatio) {
      ThemeDefine.kSplitRatioBalanced => 50,
      ThemeDefine.kSplitRatioLeftWide => 58,
      _ => 42,
    };
    final int rightFlex = 100 - leftFlex;

    final Widget heroConnectButton = connectStyle ==
            ThemeDefine.kConnectStyleSwitch
        ? SizedBox(
            height: controlHeight,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Switch.adaptive(
                focusNode: _focusNodeConnect,
                value: connected,
                activeThumbColor: Colors.white,
                activeTrackColor: ThemeDefine.kColorBlue,
                onChanged: (val) {
                  HapticFeedback.lightImpact();
                  _requestToggle(val, from: "switch");
                },
              ),
            ),
          )
        : SizedBox(
            height: controlHeight,
            child: FilledButton.icon(
              focusNode: _focusNodeConnect,
              style: FilledButton.styleFrom(
                backgroundColor: connected
                    ? ThemeDefine.kColorBlue
                    : (Theme.of(context).brightness == Brightness.dark
                        ? Colors.white.withValues(alpha: 0.12)
                        : ThemeDefine.kColorBlue.withValues(alpha: 0.12)),
                foregroundColor: connected
                    ? Colors.white
                    : Theme.of(context).colorScheme.onSurface,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              icon: isTransitioning
                  ? SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: connected
                            ? Colors.white
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                    )
                  : Icon(
                      connected
                          ? Icons.power_settings_new_rounded
                          : Icons.play_arrow_rounded,
                      size: topDensity == ThemeDefine.kDensityCompact ? 18 : 20,
                    ),
              label: Text(
                isTransitioning
                    ? tcontext.meta.connecting
                    : (connected
                        ? tcontext.meta.disconnect
                        : tcontext.meta.connect),
                style: TextStyle(
                  fontSize: buttonFontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onPressed: () {
                HapticFeedback.lightImpact();
                _requestToggle(!connected, from: "switch");
              },
            ),
          );

    final Widget tuneCardsButton = Tooltip(
      message: tcontext.meta.homeCardsManage,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          await HomeCardsManagerSheet.show(context);
          if (mounted) setState(() {});
        },
        child: Container(
          width: controlHeight,
          height: controlHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: (Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black)
                .withValues(alpha: 0.06),
            border: Border.all(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.3),
              width: 0.8,
            ),
          ),
          child: Icon(
            Icons.tune_rounded,
            size: topDensity == ThemeDefine.kDensityCompact ? 18 : 20,
            color: Theme.of(context)
                .colorScheme
                .onSurface
                .withValues(alpha: 0.78),
          ),
        ),
      ),
    );

    final Widget modeSegmentedBar = SizedBox(
      height: controlHeight,
      child: SegmentedElevatedButton(
        segments: [
          SegemntedElevatedButtonItem(
            value: ClashConfigsMode.rule.index,
            text: tcontext.meta.rule,
          ),
          SegemntedElevatedButtonItem(
            value: ClashConfigsMode.global.index,
            text: tcontext.meta.global,
          ),
          SegemntedElevatedButtonItem(
            value: ClashConfigsMode.direct.index,
            text: tcontext.meta.direct,
          ),
        ],
        selected: ClashSettingManager.getConfigsMode().index,
        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 5),
        onPressed: (int value) async {
          HapticFeedback.selectionClick();
          ClashConfigsMode type = ClashConfigsMode.values[value];
          var error = await ClashSettingManager.setConfigsMode(type);
          if (!context.mounted) {
            return;
          }
          if (error != null) {
            DialogUtils.showAlertDialog(
              context,
              error.message,
              withVersion: true,
            );
            return;
          }
          _updateProxyNow();
        },
      ),
    );

    final Widget quickModeToggles = Row(
      children: [
        if (Platform.isAndroid) ...[
          Expanded(
            child: Builder(
              builder: (context) {
                final perapp = ClashSettingManager.getConfig().Extension?.Tun.perApp;
                final enabled = perapp?.Enable == true;
                final isWhitelist = perapp?.WhiteList ?? false;
                final count = perapp?.PackageIds?.length ?? 0;
                final modeText = isWhitelist
                    ? tcontext.meta.proxySelectedMode
                    : tcontext.meta.bypassSelectedMode;
                return _buildClashVergeModeSwitch(
                  context: context,
                  icon: Icons.apps_rounded,
                  iconColor: ThemeDefine.kColorBlue,
                  title: tcontext.PerAppAndroidScreen.title,
                  isActive: enabled,
                  subtitle: enabled
                      ? "$modeText · $count"
                      : tcontext.meta.disable,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: PerAppAndroidScreen.routSettings(),
                        builder: (context) => const PerAppAndroidScreen(),
                      ),
                    );
                    if (!mounted) return;
                    setState(() {});
                  },
                  onSettingsTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: PerAppAndroidScreen.routSettings(),
                        builder: (context) => const PerAppAndroidScreen(),
                      ),
                    );
                    if (!mounted) return;
                    setState(() {});
                  },
                  onChanged: (bool value) async {
                    if (perapp != null) {
                      perapp.Enable = value;
                      await ClashSettingManager.save();
                      if (!mounted) return;
                      setState(() {});
                      if (_state == FlutterVpnServiceState.connected) {
                        final applied = await VPNService.updateAndroidPerApp();
                        if (!applied) {
                          VpnActionHandler.vpnReconnect?.call("perapp", false);
                        }
                      }
                    }
                  },
                );
              },
            ),
          ),
          const SizedBox(width: 10),
        ] else if (PlatformUtils.isPC()) ...[
          Expanded(
            child: _buildClashVergeModeSwitch(
              context: context,
              icon: Icons.laptop_windows_rounded,
              iconColor: ThemeDefine.kColorBlue,
              title: tcontext.meta.systemProxy,
              isActive: SettingManager.getConfig().autoSetSystemProxy,
              onChanged: (bool value) async {
                SettingManager.getConfig().autoSetSystemProxy = value;
                SettingManager.save();
                if (_state == FlutterVpnServiceState.connected) {
                  await VPNService.setSystemProxy(value);
                }
                if (!mounted) return;
                setState(() {});
              },
            ),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: _buildClashVergeModeSwitch(
            context: context,
            icon: Icons.shield_outlined,
            iconColor: ThemeDefine.kColorBlue,
            title: tcontext.meta.tunMode,
            isActive: (ClashSettingManager.getConfig().Tun?.OverWrite == true &&
                ClashSettingManager.getConfig().Tun?.Enable == true),
            onSettingsTap: () async {
              await GroupHelper.showClashSettingsTUN(context);
              if (!mounted) return;
              setState(() {});
            },
            onChanged: (bool value) async {
              var tun = ClashSettingManager.getConfig().Tun;
              if (tun != null) {
                tun.OverWrite = true;
                tun.Enable = value;
                await ClashSettingManager.save();
                if (!mounted) return;
                setState(() {});
                if (_state == FlutterVpnServiceState.connected) {
                  VpnActionHandler.vpnReconnect?.call("tun", false);
                }
              }
            },
          ),
        ),
      ],
    );

    return Column(
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(cardPad),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = switch (topLayout) {
                  ThemeDefine.kTopLayoutSplit => constraints.maxWidth >= 480,
                  ThemeDefine.kTopLayoutStacked => false,
                  _ => constraints.maxWidth >= 720,
                };
                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: leftFlex,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            statusAndNodeInfo,
                            SizedBox(height: innerGap + 2),
                            Row(
                              children: [
                                if (connectStyle ==
                                    ThemeDefine.kConnectStyleSwitch) ...[
                                  heroConnectButton,
                                  const Spacer(),
                                ] else ...[
                                  Expanded(child: heroConnectButton),
                                  SizedBox(width: innerGap),
                                ],
                                tuneCardsButton,
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: rightFlex,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            modeSegmentedBar,
                            SizedBox(height: innerGap),
                            quickModeToggles,
                          ],
                        ),
                      ),
                    ],
                  );
                }
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: statusAndNodeInfo),
                        const SizedBox(width: 8),
                        if (connectStyle ==
                            ThemeDefine.kConnectStyleSwitch) ...[
                          heroConnectButton,
                          const SizedBox(width: 6),
                        ],
                        tuneCardsButton,
                      ],
                    ),
                    if (connectStyle != ThemeDefine.kConnectStyleSwitch) ...[
                      SizedBox(height: innerGap),
                      SizedBox(
                        width: double.infinity,
                        child: heroConnectButton,
                      ),
                    ],
                    SizedBox(height: innerGap),
                    modeSegmentedBar,
                    SizedBox(height: innerGap),
                    quickModeToggles,
                  ],
                );
              },
            ),
          ),
        ),
        if (ProfileManager.getProfiles().isEmpty) ...[
          SizedBox(height: cardSpacing),
          _buildQuickStartCard(context, tcontext),
        ],
        // 首页卡片动态排布 (支持自定义拖拽排序、卡片显隐与宽屏双栏并列)
        LayoutBuilder(
          builder: (context, constraints) {
            final sideBySide = settings.ui.sideBySideLayout;
            final layoutMode = settings.ui.layoutMode;
            final isWide = sideBySide &&
                layoutMode != ThemeDefine.kLayoutModeMobile &&
                constraints.maxWidth >= 580;
            final order = settings.ui.homeCardsOrder;

            Widget? buildCard(String id) {
              switch (id) {
                case 'traffic':
                  if (!settings.ui.showTrafficChart) return null;
                  return TrafficChartCard(
                    history: _trafficHistory,
                    isConnected: connected,
                    tickNotifier: _chartTick,
                    uploadSpeed: _uploadSpeedRaw,
                    downloadSpeed: _downloadSpeedRaw,
                    uploadTotal: _uploadTotalRaw,
                    downloadTotal: _downloadTotalRaw,
                  );
                case 'web_test':
                  if (!settings.ui.showWebsiteTest) return null;
                  return WebsiteTestCard(
                    mixedPort: ClashSettingManager.getMixedPort(),
                  );
                case 'ip_info':
                  if (!settings.ui.showIpInfo) return null;
                  return IpInfoCard(
                    isConnected: _state == FlutterVpnServiceState.connected,
                    mixedPort: ClashSettingManager.getMixedPort(),
                  );
                case 'plan_usage':
                  if (!settings.ui.showSubscription) return null;
                  return _buildSubscriptionOrProfileCard(
                    context: context,
                    profile: currentProfile,
                    expireInfo: tranfficExpire,
                  );
                case 'quick_tools':
                  if (!settings.ui.showQuickActions) return null;
                  return _buildQuickActionCard(context, tcontext);
                default:
                  return null;
              }
            }

            final List<Widget> renderedRows = [];
            List<Widget> pendingPair = [];

            void flushPendingPair() {
              if (pendingPair.isEmpty) return;
              if (pendingPair.length == 1) {
                renderedRows.add(pendingPair.first);
              } else {
                renderedRows.add(Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: pendingPair[0]),
                    SizedBox(width: cardSpacing),
                    Expanded(child: pendingPair[1]),
                  ],
                ));
              }
              pendingPair = [];
            }

            for (final cardId in order) {
              final cardWidget = buildCard(cardId);
              if (cardWidget == null) continue;

              if (cardId == 'traffic') {
                if (isWide) flushPendingPair();
                renderedRows.add(cardWidget);
              } else {
                if (isWide) {
                  pendingPair.add(cardWidget);
                  if (pendingPair.length == 2) {
                    flushPendingPair();
                  }
                } else {
                  renderedRows.add(cardWidget);
                }
              }
            }
            if (isWide) flushPendingPair();

            if (renderedRows.isEmpty) {
              return const SizedBox.shrink();
            }

            return Column(
              children: [
                for (int i = 0; i < renderedRows.length; i++) ...[
                  SizedBox(height: cardSpacing),
                  renderedRows[i],
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildQuickActionTile({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: Theme.of(context).brightness == Brightness.dark ? ThemeDefine.kColorDarkInner : Theme.of(context).colorScheme.surface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(ThemeDefine.kRadiusSmall),
        child: InkWell(
          borderRadius: BorderRadius.circular(ThemeDefine.kRadiusSmall),
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 5),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildClashVergeModeSwitch({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required bool isActive,
    required ValueChanged<bool> onChanged,
    VoidCallback? onSettingsTap,
    VoidCallback? onTap,
    String? subtitle,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final tcontext = Translations.of(context);
    final topDensity = SettingManager.getConfig().ui.homeTopDensity;
    final double wideMinHeight = switch (topDensity) {
      ThemeDefine.kDensityCompact => 48.0,
      ThemeDefine.kDensityLarge => 62.0,
      _ => 54.0,
    };
    final double widePadV = switch (topDensity) {
      ThemeDefine.kDensityCompact => 6.0,
      ThemeDefine.kDensityLarge => 10.0,
      _ => 8.0,
    };
    final double wideIconBox = switch (topDensity) {
      ThemeDefine.kDensityCompact => 28.0,
      ThemeDefine.kDensityLarge => 34.0,
      _ => 32.0,
    };

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap ??
            () {
              HapticFeedback.selectionClick();
              onChanged(!isActive);
            },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 210;
            final titleWidget = Text(
              title,
              style: TextStyle(
                fontSize: isCompact ? 13 : 13.5,
                fontWeight: FontWeight.w600,
                color: isActive
                    ? theme.colorScheme.onSurface
                    : theme.colorScheme.onSurface.withValues(alpha: 0.78),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            );
            final subtitleWidget = Text(
              subtitle ?? (isActive ? tcontext.meta.enable : tcontext.meta.disable),
              style: TextStyle(
                fontSize: isCompact ? 11 : 11.5,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? iconColor
                    : theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            );
            final iconBox = AnimatedContainer(
              duration: ThemeDefine.durationState,
              curve: ThemeDefine.kCurveStandard,
              width: isCompact ? 30 : wideIconBox,
              height: isCompact ? 30 : wideIconBox,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: (isActive ? iconColor : const Color(0xFF94A3B8))
                    .withValues(alpha: isDark ? 0.22 : 0.14),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(
                icon,
                size: isCompact
                    ? 16
                    : (topDensity == ThemeDefine.kDensityCompact ? 16 : 18),
                color: isActive ? iconColor : const Color(0xFF94A3B8),
              ),
            );
            final settingsBtn = onSettingsTap == null
                ? null
                : InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: onSettingsTap,
                    child: SizedBox(
                      width: isCompact ? 30 : 36,
                      height: isCompact ? 30 : 36,
                      child: Icon(
                        Icons.settings_outlined,
                        size: isCompact ? 17 : 18,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                      ),
                    ),
                  );
            final switchWidget = Switch.adaptive(
              value: isActive,
              activeThumbColor: Colors.white,
              activeTrackColor: iconColor,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              onChanged: (val) {
                HapticFeedback.selectionClick();
                onChanged(val);
              },
            );

            return AnimatedContainer(
              duration: ThemeDefine.durationState,
              curve: ThemeDefine.kCurveStandard,
              constraints: BoxConstraints(
                minHeight: isCompact ? 76 : wideMinHeight,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: isCompact ? 10 : 11,
                vertical: isCompact ? 9 : widePadV,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? ThemeDefine.kColorDarkInner
                    : const Color(0xFFF1F5F9).withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isActive
                      ? iconColor.withValues(alpha: 0.5)
                      : theme.dividerColor.withValues(alpha: 0.35),
                  width: isActive ? 1.2 : 0.8,
                ),
              ),
              child: isCompact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            iconBox,
                            const Spacer(),
                            if (settingsBtn != null) settingsBtn,
                            SizedBox(
                              width: 44,
                              height: 28,
                              child: FittedBox(
                                fit: BoxFit.contain,
                                alignment: Alignment.centerRight,
                                child: switchWidget,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        titleWidget,
                        const SizedBox(height: 1),
                        subtitleWidget,
                      ],
                    )
                  : Row(
                      children: [
                        iconBox,
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              titleWidget,
                              const SizedBox(height: 1),
                              subtitleWidget,
                            ],
                          ),
                        ),
                        if (settingsBtn != null) ...[
                          settingsBtn,
                          const SizedBox(width: 2),
                        ],
                        switchWidget,
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }



  String _formatUptime(Duration d) {
    final totalSecs = d.inSeconds;
    if (totalSecs < 60) return '${totalSecs}s';
    final mins = d.inMinutes;
    if (mins < 60) return '${mins}m';
    final hours = d.inHours;
    final remMins = mins % 60;
    return remMins > 0 ? '${hours}h ${remMins}m' : '${hours}h';
  }

  void _startUptimeTimer() {
    _connectedSince ??= DateTime.now();
    _connectedDuration.value = _formatUptime(
      DateTime.now().difference(_connectedSince!),
    );
    _uptimeTimer?.cancel();
    _uptimeTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted ||
          _connectedSince == null ||
          AppLifecycleStateNofity.isPaused()) {
        return;
      }
      final next = _formatUptime(DateTime.now().difference(_connectedSince!));
      if (_connectedDuration.value != next) {
        _connectedDuration.value = next;
      }
    });
  }

  void _stopUptimeTimer() {
    _uptimeTimer?.cancel();
    _uptimeTimer = null;
    _connectedSince = null;
    _connectedDuration.value = "";
    _proxyNowDelay.value = null;
  }

  Future<void> _testCurrentNodeDelay() async {
    final nodeName = _proxyNow.value.trim();
    if (nodeName.isEmpty ||
        _state != FlutterVpnServiceState.connected ||
        _testingCurrentNode) {
      return;
    }
    setState(() => _testingCurrentNode = true);
    try {
      final setting = SettingManager.getConfig();
      final testUrl = setting.delayTestUrl.isNotEmpty
          ? setting.delayTestUrl
          : "https://www.gstatic.com/generate_204";
      final res = await ClashHttpApi.getDelay(
        nodeName,
        url: testUrl,
        timeout: Duration(milliseconds: setting.delayTestTimeout),
      );
      final delay = (res.data != null && res.data! > 0) ? res.data! : -1;
      _proxyNowDelay.value = delay > 0 ? delay : null;
      final pid = ProfileManager.getCurrent()?.id ?? "";
      if (pid.isNotEmpty) {
        NodeDelayCache.put(pid, nodeName, delay);
      }
    } catch (_) {
      _proxyNowDelay.value = null;
    } finally {
      if (mounted) {
        setState(() => _testingCurrentNode = false);
      }
    }
  }

  Future<void> _updateCurrentProfileFromHome(ProfileSetting profile) async {
    if (_updatingCurrentProfile || !profile.isRemote()) return;
    HapticFeedback.selectionClick();
    setState(() => _updatingCurrentProfile = true);
    try {
      final err = await ProfileManager.update(profile.id);
      if (!mounted) return;
      if (err != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(err.message)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _updatingCurrentProfile = false);
      }
    }
  }

  Widget _buildProfileRefreshButton(
    BuildContext context,
    ProfileSetting profile,
    Translations tcontext,
  ) {
    final isBusy =
        _updatingCurrentProfile || ProfileManager.updating.contains(profile.id);
    return Tooltip(
      message: tcontext.meta.update,
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: isBusy ? null : () => _updateCurrentProfileFromHome(profile),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: isBusy
              ? SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.8,
                    color: ThemeDefine.kColorBlue,
                  ),
                )
              : Icon(
                  Icons.sync_rounded,
                  size: 16,
                  color: ThemeDefine.kColorBlue,
                ),
        ),
      ),
    );
  }

  Widget _buildQuickStartCard(BuildContext context, Translations tcontext) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget actionPill({
      required IconData icon,
      required String label,
      required VoidCallback onTap,
      bool primary = false,
    }) {
      return Expanded(
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            decoration: BoxDecoration(
              color: primary
                  ? ThemeDefine.kColorBlue
                  : (isDark
                      ? ThemeDefine.kColorDarkInner
                      : const Color(0xFFF1F5F9)),
              borderRadius: BorderRadius.circular(10),
              border: primary
                  ? null
                  : Border.all(
                      color: theme.dividerColor.withValues(alpha: 0.3),
                      width: 0.8,
                    ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: primary ? Colors.white : ThemeDefine.kColorBlue,
                ),
                const SizedBox(height: 5),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: primary
                        ? Colors.white
                        : theme.colorScheme.onSurface.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: ThemeDefine.kColorBlue.withValues(alpha: isDark ? 0.35 : 0.25),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.rocket_launch_rounded,
                  size: 17,
                  color: ThemeDefine.kColorBlue,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    tcontext.meta.noProfilesYet,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                actionPill(
                  icon: Icons.content_paste_rounded,
                  label: tcontext.meta.importFromClipboard,
                  primary: true,
                  onTap: () async {
                    try {
                      final data = await Clipboard.getData("text/plain");
                      if (!mounted) return;
                      final text = data?.text?.trim() ?? "";
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          settings: AddProfileByUrlScreen.routSettings(),
                          builder: (_) => AddProfileByUrlScreen(url: text),
                        ),
                      );
                      if (mounted) setState(() {});
                    } catch (_) {}
                  },
                ),
                const SizedBox(width: 8),
                actionPill(
                  icon: Icons.add_link_rounded,
                  label: tcontext.meta.profileAddUrlOrContent,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        settings: AddProfileByUrlScreen.routSettings(),
                        builder: (_) => AddProfileByUrlScreen(),
                      ),
                    );
                    if (mounted) setState(() {});
                  },
                ),
                const SizedBox(width: 8),
                actionPill(
                  icon: PlatformUtils.isMobile()
                      ? Icons.qr_code_scanner_rounded
                      : Icons.file_open_outlined,
                  label: PlatformUtils.isMobile()
                      ? tcontext.meta.qrcodeScan
                      : tcontext.meta.profileImport,
                  onTap: () async {
                    if (PlatformUtils.isMobile()) {
                      final value = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          settings: AddProfileByScanQrcodeScanScreen.routSettings(),
                          builder: (_) => const AddProfileByScanQrcodeScanScreen(),
                        ),
                      );
                      if (!mounted) return;
                      if (value != null && value.qrcode != null) {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            settings: AddProfileByUrlScreen.routSettings(),
                            builder: (_) => AddProfileByUrlScreen(url: value.qrcode!),
                          ),
                        );
                      }
                    } else {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          settings: AddProfileByImportFromFileScreen.routSettings(),
                          builder: (_) => const AddProfileByImportFromFileScreen(),
                        ),
                      );
                    }
                    if (mounted) setState(() {});
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionOrProfileCard({
    required BuildContext context,
    required ProfileSetting? profile,
    required Tuple2<bool, String>? expireInfo,
  }) {
    if (profile != null && profile.isRemote() && profile.total > 0) {
      return _buildSubscriptionQuotaSection(
        context: context,
        profile: profile,
        expireInfo: expireInfo,
      );
    }

    final tcontext = Translations.of(context);
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.dividerColor.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          if (widget.onNavigateToTab != null) {
            widget.onNavigateToTab!(2);
            return;
          }
          await Navigator.push(
            context,
            MaterialPageRoute(
              settings: ProfilesBoardScreen.routSettings(),
              builder: (context) => const ProfilesBoardScreen(),
            ),
          );
          if (!mounted) return;
          setState(() {});
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 102),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: ThemeDefine.kColorBlue,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    tcontext.meta.currentProfile,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  if (profile != null && profile.isRemote()) ...[
                    _buildProfileRefreshButton(context, profile, tcontext),
                    const SizedBox(width: 4),
                  ],
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                profile?.getShowName() ?? tcontext.meta.noProfilesYet,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                profile?.isRemote() == true
                    ? tcontext.meta.remoteSubscription
                    : tcontext.meta.localProfile,
                style: TextStyle(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(BuildContext context, Translations tcontext) {
    final theme = Theme.of(context);
    final isCollapsed = SettingManager.getConfig().ui.collapseQuickActions;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.dividerColor.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: AnimatedSize(
          duration: ThemeDefine.durationView,
          curve: ThemeDefine.kCurveStandard,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Row(
                  children: [
                    Icon(
                      Icons.grid_view_rounded,
                      size: 17,
                      color: ThemeDefine.kColorBlue,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      tcontext.meta.quickActions,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: () {
                        setState(() {
                          final ui = SettingManager.getConfig().ui;
                          ui.collapseQuickActions = !ui.collapseQuickActions;
                          SettingManager.save();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: AnimatedRotation(
                          turns: isCollapsed ? 0.5 : 0.0,
                          duration: ThemeDefine.durationState,
                          curve: ThemeDefine.kCurveStandard,
                          child: Icon(
                            Icons.keyboard_arrow_up_rounded,
                            size: 18,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (!isCollapsed) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    _buildQuickActionTile(
                      context: context,
                      icon: Icons.policy_rounded,
                      label: tcontext.meta.rules,
                      onTap: _onTapRules,
                    ),
                    const SizedBox(width: 4),
                    _buildQuickActionTile(
                      context: context,
                      icon: Icons.article_outlined,
                      label: tcontext.meta.coreLog,
                      onTap: _onTapLogs,
                    ),
                    const SizedBox(width: 4),
                    _buildQuickActionTile(
                      context: context,
                      icon: Icons.network_check_rounded,
                      label: tcontext.meta.networkCheck,
                      onTap: _onTapNetCheck,
                    ),
                    const SizedBox(width: 4),
                    _buildQuickActionTile(
                      context: context,
                      icon: Icons.speed_rounded,
                      label: tcontext.meta.speedTest,
                      onTap: _onTapSpeedTest,
                    ),
                    const SizedBox(width: 4),
                    _buildQuickActionTile(
                      context: context,
                      icon: Icons.description_outlined,
                      label: tcontext.meta.runtimeProfile,
                      onTap: _onTapRunTimeProfile,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubscriptionQuotaSection({
    required BuildContext context,
    required ProfileSetting profile,
    required Tuple2<bool, String>? expireInfo,
  }) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isCollapsed = SettingManager.getConfig().ui.collapseSubscription;

    num used = profile.upload + profile.download;
    num total = profile.total;
    double percent = total > 0 ? (used / total) : 0.0;
    if (percent > 1.0) percent = 1.0;

    String usedStr = ClashHttpApi.convertTrafficToStringDouble(used);
    String totalStr = ClashHttpApi.convertTrafficToStringDouble(total);
    num remaining = (total - used).clamp(0, total);
    String remainingStr = ClashHttpApi.convertTrafficToStringDouble(remaining);

    Color statusColor = percent > 0.9
        ? Colors.red
        : (percent > 0.7 ? Colors.orange : ThemeDefine.kColorBlue);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.dividerColor.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          if (widget.onNavigateToTab != null) {
            widget.onNavigateToTab!(2);
            return;
          }
          await Navigator.push(
            context,
            MaterialPageRoute(
              settings: ProfilesBoardScreen.routSettings(),
              builder: (context) => const ProfilesBoardScreen(),
            ),
          );
          if (!mounted) return;
          setState(() {});
        },
        child: AnimatedSize(
          duration: ThemeDefine.durationView,
          curve: ThemeDefine.kCurveStandard,
          alignment: Alignment.topCenter,
          child: Container(
            constraints: BoxConstraints(minHeight: isCollapsed ? 44 : 102),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.pie_chart_outline_rounded,
                      size: 15,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${tcontext.meta.planUsage}: $usedStr / $totalStr',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${(percent * 100).toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                    const SizedBox(width: 4),
                    _buildProfileRefreshButton(context, profile, tcontext),
                    const SizedBox(width: 2),
                    InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: () {
                        setState(() {
                          final ui = SettingManager.getConfig().ui;
                          ui.collapseSubscription = !ui.collapseSubscription;
                          SettingManager.save();
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: AnimatedRotation(
                          turns: isCollapsed ? 0.5 : 0.0,
                          duration: ThemeDefine.durationState,
                          curve: ThemeDefine.kCurveStandard,
                          child: Icon(
                            Icons.keyboard_arrow_up_rounded,
                            size: 18,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (isCollapsed) ...[
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.0, end: percent),
                      duration: ThemeDefine.duration(const Duration(milliseconds: 500)),
                      curve: ThemeDefine.kCurveStandard,
                      builder: (context, value, _) {
                        return LinearProgressIndicator(
                          value: value,
                          minHeight: 3,
                          backgroundColor: (isDark ? Colors.white : Colors.black)
                              .withValues(alpha: 0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                        );
                      },
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.0, end: percent),
                      duration: ThemeDefine.duration(const Duration(milliseconds: 500)),
                      curve: ThemeDefine.kCurveStandard,
                      builder: (context, value, _) {
                        return LinearProgressIndicator(
                          value: value,
                          minHeight: 6,
                          backgroundColor: (isDark ? Colors.white : Colors.black)
                              .withValues(alpha: 0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          '${tcontext.meta.remaining}: $remainingStr',
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (expireInfo != null) ...[
                        const SizedBox(width: 8),
                        Tooltip(
                          message:
                              '${tcontext.meta.expireTime}: ${expireInfo.item2}',
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.event_outlined,
                                size: 12,
                                color: expireInfo.item1
                                    ? Colors.red
                                    : theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5),
                              ),
                              const SizedBox(width: 3),
                              Text(
                                expireInfo.item2,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: expireInfo.item1
                                      ? Colors.red
                                      : theme.colorScheme.onSurface
                                          .withValues(alpha: 0.65),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onInitAllFinish() async {
    VpnActionHandler.vpnConnect = _vpnConnect;
    VpnActionHandler.vpnDisconnect = _vpnDisconnect;
    VpnActionHandler.vpnReconnect = _vpnReconnect;
    initQuickAction();
    final currentProfile = ProfileManager.getCurrent();
    if (currentProfile != null && SettingManager.getConfig().autoConnectAfterLaunch) {
      if (!await VPNService.getStarted()) {
        await start("launch");
        final savedMode = ClashSettingManager.getConfigsMode();
        unawaited(ClashHttpApi.setConfigsMode(savedMode.name));
      }
    }
  }

  void _syncUiStatus() {
    VpnActionHandler.updateUiStatus(
      state: _state,
      desiredConnected: _desiredConnected,
      clearDesiredConnected: _desiredConnected == null,
      isOperating: VPNService.isOperating || _isSwitchOperating,
    );
  }

  void _requestToggle(
    bool targetConnected, {
    required String from,
    bool background = false,
  }) {
    if (_desiredConnected != targetConnected) {
      setState(() {
        _desiredConnected = targetConnected;
      });
    }
    _syncUiStatus();

    _debounceToggleTimer?.cancel();
    _debounceToggleTimer = Timer(const Duration(milliseconds: 140), () {
      _executeToggle(from: from, background: background);
    });
  }

  Future<void> _executeToggle({
    required String from,
    bool background = false,
  }) async {
    if (!mounted) return;
    final target = _desiredConnected;
    if (target == null) return;

    if (_isSwitchOperating) {
      if (!target) {
        unawaited(VPNService.stop());
      }
      return;
    }

    final isConnected = _state == FlutterVpnServiceState.connected;
    if (target == isConnected &&
        _state != FlutterVpnServiceState.connecting &&
        _state != FlutterVpnServiceState.disconnecting) {
      if (_desiredConnected != null) {
        setState(() {
          _desiredConnected = null;
        });
        _syncUiStatus();
      }
      if (background) {
        MoveToBackgroundUtils.moveToBackground(
          duration: const Duration(milliseconds: 300),
        );
      }
      return;
    }

    _isSwitchOperating = true;
    _syncUiStatus();
    bool ok = false;
    try {
      if (target) {
        ok = await start(from);
        if (ok && background) {
          MoveToBackgroundUtils.moveToBackground(
            duration: const Duration(milliseconds: 300),
          );
        }
      } else {
        await stop();
        ok = true;
        if (background) {
          MoveToBackgroundUtils.moveToBackground(
            duration: const Duration(milliseconds: 300),
          );
        }
      }
    } finally {
      _isSwitchOperating = false;
      if (mounted) {
        if (!ok) {
          setState(() {
            _desiredConnected = null;
            _state = FlutterVpnServiceState.disconnected;
          });
          _syncUiStatus();
        } else if (_desiredConnected != null &&
            _desiredConnected != (_state == FlutterVpnServiceState.connected)) {
          _executeToggle(from: from, background: background);
        } else {
          setState(() {
            _desiredConnected = null;
          });
          _syncUiStatus();
        }
      }
    }
  }

  Future<void> stop() async {
    if (mounted) {
      setState(() {
        _state = FlutterVpnServiceState.disconnecting;
      });
      _syncUiStatus();
    }
    try {
      await VPNService.stop();
    } finally {
      if (mounted) {
        setState(() {});
        _syncUiStatus();
      }
    }
  }

  Future<bool> start(String from) async {
    if (mounted) {
      setState(() {
        _state = FlutterVpnServiceState.connecting;
      });
      _syncUiStatus();
    }

    // Yield execution momentarily to allow Flutter UI framework to paint the "connecting" state and switch animation
    await Future.delayed(const Duration(milliseconds: 25));

    try {
      final currentProfile = ProfileManager.getCurrent();
      if (currentProfile == null) {
        await Navigator.push(
          context,
          MaterialPageRoute(
            settings: ProfilesBoardScreen.routSettings(),
            builder: (context) => ProfilesBoardScreen(),
          ),
        );
        if (mounted) {
          setState(() {
            _desiredConnected = null;
            _state = FlutterVpnServiceState.disconnected;
          });
          _syncUiStatus();
        }
        return false;
      }
      final clashSetting = ClashSettingManager.getConfig();
      final isTunEnabled = clashSetting.Tun?.Enable == true;
      if (Platform.isWindows && isTunEnabled && !VPNService.isRunAsAdmin()) {
        final bool? proceed = await DialogUtils.showConfirmDialog(
          context,
          "${t.meta.tunModeRunAsAdmin}\n\n${t.meta.tunSwitchToSystemProxy}",
        );
        if (!mounted) return false;
        if (proceed != true) {
          if (mounted) {
            setState(() {
              _desiredConnected = null;
              _state = FlutterVpnServiceState.disconnected;
            });
            _syncUiStatus();
          }
          return false;
        }
        clashSetting.Tun?.Enable = false;
        await ClashSettingManager.save();
        SettingManager.getConfig().autoSetSystemProxy = true;
        await SettingManager.save();
        if (!mounted) return false;
        setState(() {});
      }
      if ((Platform.isLinux || Platform.isMacOS) && isTunEnabled) {
        final servicePath = PathUtils.serviceExePath();
        if (!await FlutterVpnService.isServiceAuthorized(servicePath)) {
          if (!mounted) {
            return false;
          }
          // Try native privilege escalation first (e.g. pkexec on Linux, osascript on macOS)
          var result = await FlutterVpnService.authorizeService(
            servicePath,
            "",
          );
          if (result != null) {
            if (!mounted) {
              return false;
            }
            String? password =
                await DialogUtils.showPasswordInputDialog(context);
            if (Platform.isLinux && (password == null || password.isEmpty)) {
              if (mounted) {
                setState(() {
                  _desiredConnected = null;
                  _state = FlutterVpnServiceState.disconnected;
                });
                _syncUiStatus();
              }
              return false;
            }
            if (password != null && password.isNotEmpty) {
              result = await FlutterVpnService.authorizeService(
                servicePath,
                password,
              );
            }
          }
          if (result != null) {
            if (!mounted) {
              return false;
            }
            bool? ok = await DialogUtils.showConfirmDialog(
              context,
              "${result.message}\n\n${t.meta.continueConnectConfirm}",
            );
            if (!mounted) {
              return false;
            }
            setState(() {});
            if (ok != true) {
              return false;
            }
          }
        }
      }
      if (Platform.isAndroid || Platform.isIOS) {
        bool vpnGranted = await MobilePermissionHelper.requestVpnPermission();
        if (!vpnGranted) {
          if (mounted) {
            setState(() {
              _desiredConnected = null;
              _state = FlutterVpnServiceState.disconnected;
            });
            _syncUiStatus();
          }
          return false;
        }
      }

      var err = await VPNService.start(const Duration(seconds: 60));
      if (!mounted) {
        return false;
      }
      if (err != null) {
        if (mounted) {
          setState(() {
            _desiredConnected = null;
            _state = FlutterVpnServiceState.disconnected;
          });
          _syncUiStatus();
        }
        if (err.message == "willCompleteAfterRebootInstall") {
          err.message = t.meta.willCompleteAfterRebootInstall;
        } else if (err.message == "requestNeedsUserApproval") {
          err.message = t.meta.requestNeedsUserApproval;
        } else if (err.message.contains("FullDiskAccessPermissionRequired")) {
          err.message = t.meta.FullDiskAccessPermissionRequired;
        } else if (err.message == "tunCreateAdapterFailedAdmin" ||
            err.message.contains("Access is denied") ||
            err.message.contains("TUN 虚拟网卡创建失败") ||
            err.message.contains("configure tun interface: Access is denied") ||
            err.message.contains("Start TUN listening error")) {
          err.message = t.meta.tunCreateAdapterFailedAdmin;
        }

        DialogUtils.showAlertDialog(context, err.message, withVersion: true);
        return false;
      }
      final actualState = await VPNService.getState();
      if (mounted) {
        setState(() {
          _state = actualState;
          if (actualState == FlutterVpnServiceState.connected ||
              actualState == FlutterVpnServiceState.disconnected) {
            _desiredConnected = null;
          }
        });
        _syncUiStatus();
      }
      return actualState == FlutterVpnServiceState.connected;
    } finally {
      if (mounted) {
        setState(() {});
        _syncUiStatus();
      }
    }
  }

  void _vpnConnect(String from, bool background) {
    _requestToggle(true, from: from, background: background);
  }

  void _vpnDisconnect(String from, bool background) {
    _requestToggle(false, from: from, background: background);
  }

  void _vpnReconnect(String from, bool background) {
    _requestToggle(false, from: from, background: background);
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) {
        _requestToggle(true, from: from, background: background);
      }
    });
  }

  Future<void> _onStateChanged(
    FlutterVpnServiceState state,
    Map<String, String> params,
  ) async {
    if (_state == state) {
      final prevStatus = VpnActionHandler.uiStatus.value;
      _syncUiStatus();
      if (mounted && prevStatus != VpnActionHandler.uiStatus.value) {
        setState(() {});
      }
      return;
    }
    _state = state;
    if (state == FlutterVpnServiceState.disconnected) {
      _stopUptimeTimer();
      _disconnectToCore();
      Biz.vpnStateChanged(false);
      if (_desiredConnected == false) {
        _desiredConnected = null;
      }
    } else if (state == FlutterVpnServiceState.connecting) {
    } else if (state == FlutterVpnServiceState.connected) {
      _startUptimeTimer();
      final savedMode = ClashSettingManager.getConfigsMode();
      unawaited(ClashHttpApi.setConfigsMode(savedMode.name));
      if (!AppLifecycleStateNofity.isPaused()) {
        _connectToCore();
      }
      Biz.vpnStateChanged(true);
      if (_desiredConnected == true) {
        _desiredConnected = null;
      }
    } else if (state == FlutterVpnServiceState.reasserting) {
      _disconnectToCore();
    } else if (state == FlutterVpnServiceState.disconnecting) {
    } else {
      _stopUptimeTimer();
      _disconnectToCore();
      Biz.vpnStateChanged(false);
    }
    _syncUiStatus();
    if (!mounted) {
      return;
    }
    setState(() {});
  }

  Future<void> _onStateResumed() async {
    _checkState();
    _startStateCheckTimer();
    _connectToCore();

    _updateProxyNow();
  }

  Future<void> _onStatePaused() async {
    _stopStateCheckTimer();
    if (Platform.isMacOS && SettingManager.getConfig().showTrayTraffic) {
      return;
    }
    _disconnectToCore(resetUI: false);
  }

  Timer? _currentChangedDebounce;

  void _onProfileAdded(String id) {
    if (mounted) {
      setState(() {});
    }
  }

  void _onCurrentChanged(String id) {
    _currentChangedDebounce?.cancel();
    _currentChangedDebounce = Timer(const Duration(milliseconds: 250), () async {
      if (!mounted) return;
      if (id.isEmpty) {
        await VPNService.stop();
        if (mounted) {
          setState(() {});
          _updateProxyNow();
        }
        return;
      }

      final started = await VPNService.getStarted();
      if (!started) {
        if (mounted) {
          setState(() {});
          _updateProxyNow();
        }
        return;
      }

      final err = await VPNService.restart(const Duration(seconds: 60));
      if (err != null) {
        if (!mounted) {
          return;
        }
        var msg = err.message;
        if (msg == "tunCreateAdapterFailedAdmin" ||
            msg.contains("Access is denied") ||
            msg.contains("TUN 虚拟网卡创建失败") ||
            msg.contains("configure tun interface: Access is denied") ||
            msg.contains("Start TUN listening error")) {
          msg = t.meta.tunCreateAdapterFailedAdmin;
        }
        DialogUtils.showAlertDialog(context, msg, withVersion: true);
      }
      if (mounted) {
        setState(() {});
        _updateProxyNow();
      }
    });
  }

  Future<void> _onUpdate(String id, bool finish) async {
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _onNoticeUpdate() async {
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _onNoticeReaded() async {
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _checkState() async {
    if (_isSwitchOperating || VPNService.isOperating) {
      return;
    }
    var state = await VPNService.getState();
    if (!mounted) return;
    await _onStateChanged(state, {});
  }

  void _startStateCheckTimer() {
    const Duration duration = Duration(seconds: 3);
    _timerStateChecker ??= Timer.periodic(duration, (timer) async {
      if (AppLifecycleStateNofity.isPaused()) {
        return;
      }
      await _checkState();
    });
  }

  void _stopStateCheckTimer() {
    _timerStateChecker?.cancel();
    _timerStateChecker = null;
  }

  bool _isUpdatingConnections = false;
  String _lastNotifiedTrafficTotal = "";
  String _lastNotifiedTrafficSpeed = "";

  Future<void> _updateConnections() async {
    if (_isUpdatingConnections) return;
    _isUpdatingConnections = true;
    try {
      final results = await Future.wait<String>([
        FlutterVpnService.clashiApiConnections(false),
        FlutterVpnService.clashiApiTraffic(),
      ]);
      if (!mounted) return;
      final String connections = results[0];
      final String tranffic = results[1];

      String trafficTotalNew = "";
      String trafficSpeedNew = "";
      try {
        var obj = jsonDecode(connections);
        ClashConnections body = ClashConnections();
        body.fromJson(obj, false);
        _uploadTotalRaw.value = body.uploadTotal;
        _downloadTotalRaw.value = body.downloadTotal;
        _memoryRaw.value = body.memory;
        trafficTotalNew =
            "↑ ${ClashHttpApi.convertTrafficToStringDouble(body.uploadTotal)}  ↓ ${ClashHttpApi.convertTrafficToStringDouble(body.downloadTotal)} ";
      } catch (err) {
        Log.w('HomeScreen._updateConnections parse connections error: $err');
      }
      try {
        var obj = jsonDecode(tranffic);
        ClashTraffic traffic = ClashTraffic();
        traffic.fromJson(obj);
        _uploadSpeedRaw.value = traffic.upload;
        _downloadSpeedRaw.value = traffic.download;
        _trafficHistory.add(TrafficDataRecord(
          time: DateTime.now(),
          upload: traffic.upload.toDouble(),
          download: traffic.download.toDouble(),
        ));
        if (_trafficHistory.length > 3660) {
          _trafficHistory.removeRange(0, _trafficHistory.length - 3600);
        }
        trafficSpeedNew =
            "↑ ${ClashHttpApi.convertTrafficToStringDouble(traffic.upload)}/s  ↓ ${ClashHttpApi.convertTrafficToStringDouble(traffic.download)}/s";
      } catch (err) {
        Log.w('HomeScreen._updateConnections parse traffic error: $err');
      }
      if (!mounted) return;
      if (_lastNotifiedTrafficTotal != trafficTotalNew ||
          _lastNotifiedTrafficSpeed != trafficSpeedNew) {
        _lastNotifiedTrafficTotal = trafficTotalNew;
        _lastNotifiedTrafficSpeed = trafficSpeedNew;
        Biz.trafficChanged(trafficTotalNew, trafficSpeedNew);
      }
      HomeWidgetService.updateRealtimeMetrics(
        vpnState: _state,
        currentNode: _proxyNow.value,
        upSpeed: _uploadSpeedRaw.value,
        downSpeed: _downloadSpeedRaw.value,
        upTotal: _uploadTotalRaw.value,
        downTotal: _downloadTotalRaw.value,
      );
      SidebarTrafficController.update(
        uploadSpeed: _uploadSpeedRaw.value,
        downloadSpeed: _downloadSpeedRaw.value,
        uploadTotal: _uploadTotalRaw.value,
        downloadTotal: _downloadTotalRaw.value,
      );
      if (AppLifecycleStateNofity.isPaused()) {
        return;
      }
      _trafficTotal.value = trafficTotalNew;
      _trafficSpeed.value = trafficSpeedNew;
      final uiConfig = SettingManager.getConfig().ui;
      if (uiConfig.showTrafficChart && !uiConfig.collapseTrafficChart) {
        _chartTick.value++;
      }
    } finally {
      _isUpdatingConnections = false;
    }
  }

  Future<void> _connectToCore() async {
    bool started = await VPNService.getStarted();
    if (!started || !mounted) {
      return;
    }
    final keepMacTray =
        Platform.isMacOS && SettingManager.getConfig().showTrayTraffic;
    if (AppLifecycleStateNofity.isPaused() && !keepMacTray) {
      return;
    }
    final savedMode = ClashSettingManager.getConfigsMode();
    unawaited(ClashHttpApi.setConfigsMode(savedMode.name));
    await _updateConnections();
    if (!mounted) return;
    const Duration duration = Duration(seconds: 1);
    _timerConnectToCore ??= Timer.periodic(duration, (timer) async {
      final keepTray =
          Platform.isMacOS && SettingManager.getConfig().showTrayTraffic;
      if (AppLifecycleStateNofity.isPaused() && !keepTray) {
        return;
      }
      await _updateConnections();
      if (_proxyNow.value.isEmpty) {
        _updateProxyNow();
      }
    });
  }

  Future<void> _disconnectToCore({bool resetUI = true}) async {
    _timerConnectToCore?.cancel();
    _timerConnectToCore = null;
    if (resetUI) {
      _trafficTotal.value = _kNoTrafficTotal;
      _trafficSpeed.value = _kNoSpeed;
      _uploadSpeedRaw.value = 0;
      _downloadSpeedRaw.value = 0;
      _uploadTotalRaw.value = 0;
      _downloadTotalRaw.value = 0;
      _memoryRaw.value = 0;
      SidebarTrafficController.reset();
      final now = DateTime.now();
      _trafficHistory.clear();
      for (int i = 59; i >= 0; i--) {
        _trafficHistory.add(TrafficDataRecord(
          time: now.subtract(Duration(seconds: i)),
          upload: 0.0,
          download: 0.0,
        ));
      }
      Biz.trafficChanged("", "");
      _chartTick.value++;
      _updateProxyNow();
    }
  }

  Future<void> _updateProxyNow() async {
    if (AppLifecycleStateNofity.isPaused()) {
      return;
    }
    if (_proxyNowUpdating) {
      return;
    }
    _proxyNowUpdating = true;

    try {
      if (_state == FlutterVpnServiceState.connected) {
        final result = await ClashHttpApi.getNowProxy(
          ClashSettingManager.getConfig().Mode ?? ClashConfigsMode.rule.name,
        );
        if (result.error == null && result.data != null && result.data!.isNotEmpty) {
          final activeNode = result.data!.first;
          _proxyNow.value = activeNode.name;
          final liveDelay = activeNode.delay;
          if (liveDelay != null && liveDelay > 0) {
            _proxyNowDelay.value = liveDelay;
          } else {
            final pid = ProfileManager.getCurrent()?.id ?? "";
            final cached = NodeDelayCache.getForProfile(pid)[activeNode.name];
            _proxyNowDelay.value = (cached != null && cached > 0) ? cached : null;
          }
          _proxyNowUpdating = false;
          return;
        }
      }

      // Offline / disconnected fallback: load selected node from current profile
      final offlineNodes = await ProxyNodeLoader.loadCurrentProfileNodes();
      if (offlineNodes.isNotEmpty) {
        await NodeSelectionCache.ensureLoaded();
        final pid = ProfileManager.getCurrent()?.id ?? "";
        final savedSelections = NodeSelectionCache.getForProfile(pid);
        if (savedSelections.isNotEmpty) {
          for (final n in offlineNodes) {
            final saved = savedSelections[n.name];
            if (saved != null && saved.isNotEmpty && n.all.contains(saved)) {
              n.now = saved;
            }
          }
        }
        final groups = offlineNodes
            .where((n) => ClashProtocolType.isGroupType(n.type))
            .toList();
        final primaryGroup = ClashHttpApi.findPrimaryRuleGroup(groups);
        if (primaryGroup != null && primaryGroup.now.isNotEmpty) {
          final chain = ClashHttpApi.getNowChain(
            offlineNodes,
            primaryGroup,
            ClashSettingManager.getConfigsMode().name,
          );
          _proxyNow.value =
              chain.isNotEmpty ? chain.first.name : primaryGroup.now;
        } else {
          final groupWithSelection = offlineNodes.firstWhere(
            (n) => n.now.isNotEmpty,
            orElse: () => offlineNodes.first,
          );
          if (groupWithSelection.now.isNotEmpty) {
            _proxyNow.value = groupWithSelection.now;
          } else if (groupWithSelection.name.isNotEmpty) {
            _proxyNow.value = groupWithSelection.name;
          }
        }
      }
    } catch (_) {
      // keep current or fallback
    } finally {
      _proxyNowUpdating = false;
      HomeWidgetService.updateRealtimeMetrics(
        vpnState: _state,
        currentNode: _proxyNow.value,
        upSpeed: _uploadSpeedRaw.value,
        downSpeed: _downloadSpeedRaw.value,
        upTotal: _uploadTotalRaw.value,
        downTotal: _downloadTotalRaw.value,
      );
      SidebarTrafficController.update(
        uploadSpeed: _uploadSpeedRaw.value,
        downloadSpeed: _downloadSpeedRaw.value,
        uploadTotal: _uploadTotalRaw.value,
        downloadTotal: _downloadTotalRaw.value,
      );
    }
  }

  Future<void> _onTapRules() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: RulesScreen.routSettings(),
        builder: (context) => const RulesScreen(),
      ),
    );
  }

  Future<void> _onTapLogs() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: LogsScreen.routSettings(),
        builder: (context) => const LogsScreen(),
      ),
    );
  }

  Future<void> _onTapRunTimeProfile() async {
    final tcontext = Translations.of(context);
    String? content;
    try {
      final runtimePath = await PathUtils.serviceCoreRuntimeProfileFilePath();
      final runtimeFile = File(runtimePath);
      if (await runtimeFile.exists()) {
        final text = await runtimeFile.readAsString();
        if (text.trim().isNotEmpty) {
          content = text;
        }
      }

      if (content == null) {
        final patchFinalPath = await PathUtils.serviceCorePatchFinalPath();
        final patchFinalFile = File(patchFinalPath);
        if (await patchFinalFile.exists()) {
          final text = await patchFinalFile.readAsString();
          if (text.trim().isNotEmpty) {
            content = text;
          }
        }
      }

      if (content == null) {
        final currentProfile = ProfileManager.getCurrent();
        if (currentProfile != null) {
          final profileDir = await PathUtils.profilesDir();
          final profileFile = File(path.join(profileDir, currentProfile.id));
          if (await profileFile.exists()) {
            final text = await profileFile.readAsString();
            if (text.trim().isNotEmpty) {
              content = text;
            }
          }
        }
      }
    } catch (err) {
      Log.w("Read runtime profile exception: $err");
    }

    if (!mounted) {
      return;
    }

    if (content == null || content.trim().isEmpty) {
      DialogUtils.showAlertDialog(
        context,
        tcontext.meta.noProfilesYet,
        showCopy: false,
        showFAQ: false,
        withVersion: false,
      );
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: FileViewScreen.routSettings(),
        builder: (context) => FileViewScreen(
          title: tcontext.meta.runtimeProfile,
          content: content!,
        ),
      ),
    );
  }

  Future<void> _onTapNetCheck() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: NetCheckScreen.routSettings(),
        builder: (context) => const NetCheckScreen(),
      ),
    );
  }

  Future<void> _onTapSpeedTest() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: SpeedTestScreen.routSettings(),
        builder: (context) => const SpeedTestScreen(),
      ),
    );
  }
}

/// Backward-compatible alias for [SettingsScreen].
/// Settings screen logic is now cleanly isolated in `lib/screens/settings_screen.dart`.
typedef HomeScreenWidgetPart2 = SettingsScreen;

