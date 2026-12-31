import 'dart:async';
import 'package:libclash_vpn_service/state.dart';
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/utils/app_lifecycle_state_notify.dart';
import 'package:wmimo/app/utils/log.dart';

class CoreWatchdog {
  static const Duration foregroundInterval = Duration(seconds: 4);
  static const Duration backgroundInterval = Duration(seconds: 20);
  static const int _lifecycleListenerId = 0x57444F47; // 'WDOG'

  static bool _initialized = false;
  static bool _userWantsConnected = false;
  static bool _isWatchdogEnabled = true;
  static bool _isChecking = false;
  static bool _isBackground = false;
  static Timer? _watchdogTimer;
  static Duration? _activeInterval;
  static int _consecutiveCrashes = 0;
  static const int _maxRetries = 3;

  static bool get isTimerActive => _watchdogTimer?.isActive ?? false;
  static Duration? get activeInterval => _activeInterval;

  static void setUserConnected(bool connected) {
    _userWantsConnected = connected;
    if (!connected) {
      _consecutiveCrashes = 0;
    }
    _syncTimer();
  }

  static bool getUserWantsConnected() => _userWantsConnected;

  static void init() {
    _initialized = true;
    _isBackground = AppLifecycleStateNofity.isPaused();
    AppLifecycleStateNofity.onStatePaused(
      _lifecycleListenerId,
      _onAppPaused,
    );
    AppLifecycleStateNofity.onStateResumed(
      _lifecycleListenerId,
      _onAppResumed,
    );
    _syncTimer();
    Log.i("CoreWatchdog: Initialized adaptive core watchdog service");
  }

  static void _onAppPaused() {
    if (_isBackground) return;
    _isBackground = true;
    _syncTimer();
  }

  static void _onAppResumed() {
    if (!_isBackground) return;
    _isBackground = false;
    _syncTimer();
    if (_initialized && _isWatchdogEnabled && _userWantsConnected) {
      unawaited(_checkOnce());
    }
  }

  static void _syncTimer() {
    if (!_initialized || !_isWatchdogEnabled || !_userWantsConnected) {
      _stopTimer();
      return;
    }
    final desired = _isBackground ? backgroundInterval : foregroundInterval;
    if (_watchdogTimer != null &&
        _watchdogTimer!.isActive &&
        _activeInterval == desired) {
      return;
    }
    _stopTimer();
    _activeInterval = desired;
    _watchdogTimer = Timer.periodic(desired, (_) {
      unawaited(_checkOnce());
    });
  }

  static void _stopTimer() {
    _watchdogTimer?.cancel();
    _watchdogTimer = null;
    _activeInterval = null;
  }

  static Future<void> _checkOnce() async {
    if (!_isWatchdogEnabled || !_userWantsConnected || _isChecking) return;
    if (VPNService.isOperating) return;

    _isChecking = true;
    try {
      final isRunning = await VPNService.getStarted();
      if (!isRunning && _userWantsConnected) {
        if (_consecutiveCrashes >= _maxRetries) {
          Log.w("CoreWatchdog: Max crash recovery retries reached ($_maxRetries), stopping auto-recovery");
          _userWantsConnected = false;
          _stopTimer();
          VPNService.notifyStateChanged(FlutterVpnServiceState.disconnected);
          return;
        }

        _consecutiveCrashes++;
        Log.w("CoreWatchdog: Detected unexpected core termination! Auto-recovering (attempt $_consecutiveCrashes/$_maxRetries)...");
        try {
          final err = await VPNService.start(const Duration(seconds: 20));
          if (err != null) {
            Log.w(
              "CoreWatchdog: Recovery attempt $_consecutiveCrashes returned error: ${err.message}",
            );
          }
        } catch (e) {
          Log.e("CoreWatchdog: Recovery attempt failed: $e");
        }
      } else if (isRunning) {
        _consecutiveCrashes = 0;
      }
    } finally {
      _isChecking = false;
    }
  }

  static void setWatchdogEnabled(bool enabled) {
    _isWatchdogEnabled = enabled;
    _syncTimer();
  }

  static bool get isWatchdogEnabled => _isWatchdogEnabled;

  static void destroy() {
    _initialized = false;
    _isBackground = false;
    AppLifecycleStateNofity.onStatePaused(_lifecycleListenerId, null);
    AppLifecycleStateNofity.onStateResumed(_lifecycleListenerId, null);
    _stopTimer();
  }
}
