/// Resolves seasonal holiday-themed Wmimo app logo assets based on calendar date.
abstract final class HolidayLogoUtils {
  static const String defaultIconAsset = 'assets/images/app_icon_256.png';
  static bool enabled = true;

  static const Map<String, String> holidayAssets = {
    'new_year': 'assets/images/holidays/new_year.png',
    'valentine': 'assets/images/holidays/valentine.png',
    'st_patrick': 'assets/images/holidays/st_patrick.png',
    'easter': 'assets/images/holidays/easter.png',
    'independence': 'assets/images/holidays/independence.png',
    'halloween': 'assets/images/holidays/halloween.png',
    'thanksgiving': 'assets/images/holidays/thanksgiving.png',
    'christmas': 'assets/images/holidays/christmas.png',
  };

  /// Returns the asset path for the active holiday logo, or [fallback] outside
  /// holiday windows or when seasonal holiday icons are disabled.
  static String currentAppIconAsset({
    DateTime? now,
    String fallback = defaultIconAsset,
  }) {
    if (!enabled) {
      return fallback;
    }
    final id = activeHolidayId(now: now);
    if (id == null) {
      return fallback;
    }
    return holidayAssets[id] ?? fallback;
  }

  /// Returns the holiday tray icon asset path when today is inside a holiday
  /// window (`.ico` on Windows, `.png` on macOS/Linux), or `null` otherwise.
  static String? currentTrayIconAsset({
    bool isWindows = false,
    DateTime? now,
  }) {
    if (!enabled) {
      return null;
    }
    final id = activeHolidayId(now: now);
    if (id == null) {
      return null;
    }
    return isWindows
        ? 'assets/images/holidays/$id.ico'
        : 'assets/images/holidays/$id.png';
  }

  /// Returns the active holiday key for [now] (defaults to local `DateTime.now()`),
  /// or `null` if today is not within a holiday window.
  static String? activeHolidayId({DateTime? now}) {
    final d = now ?? DateTime.now();
    final today = DateTime(d.year, d.month, d.day);
    final m = today.month;
    final day = today.day;

    // New Year's Day: Dec 31 - Jan 3
    if ((m == 12 && day == 31) || (m == 1 && day <= 3)) {
      return 'new_year';
    }
    // Valentine's Day: Feb 13 - Feb 15
    if (m == 2 && day >= 13 && day <= 15) {
      return 'valentine';
    }
    // St. Patrick's Day: Mar 16 - Mar 18
    if (m == 3 && day >= 16 && day <= 18) {
      return 'st_patrick';
    }
    // Easter Sunday (±1 day)
    final easter = easterSunday(today.year);
    if ((today.difference(easter).inDays).abs() <= 1) {
      return 'easter';
    }
    // Independence Day: Jul 3 - Jul 5
    if (m == 7 && day >= 3 && day <= 5) {
      return 'independence';
    }
    // Halloween: Oct 29 - Nov 1
    if ((m == 10 && day >= 29) || (m == 11 && day == 1)) {
      return 'halloween';
    }
    // Thanksgiving (4th Thursday of November, ±1 day)
    final thanksgiving = thanksgivingDay(today.year);
    if ((today.difference(thanksgiving).inDays).abs() <= 1) {
      return 'thanksgiving';
    }
    // Christmas Day: Dec 23 - Dec 26
    if (m == 12 && day >= 23 && day <= 26) {
      return 'christmas';
    }
    return null;
  }

  /// Anonymous Gregorian algorithm (Meeus/Jones/Butcher) for Easter Sunday.
  static DateTime easterSunday(int year) {
    final a = year % 19;
    final b = year ~/ 100;
    final c = year % 100;
    final d = b ~/ 4;
    final e = b % 4;
    final f = (b + 8) ~/ 25;
    final g = (b - f + 1) ~/ 3;
    final h = (19 * a + b - d - g + 15) % 30;
    final i = c ~/ 4;
    final k = c % 4;
    final l = (32 + 2 * e + 2 * i - h - k) % 7;
    final m = (a + 11 * h + 22 * l) ~/ 451;
    final month = (h + l - 7 * m + 114) ~/ 31;
    final day = ((h + l - 7 * m + 114) % 31) + 1;
    return DateTime(year, month, day);
  }

  /// Computes the 4th Thursday of November for [year].
  static DateTime thanksgivingDay(int year) {
    final nov1 = DateTime(year, 11, 1);
    final offsetToFirstThu = (DateTime.thursday - nov1.weekday + 7) % 7;
    final fourthThuDay = 1 + offsetToFirstThu + 21;
    return DateTime(year, 11, fourthThuDay);
  }
}
