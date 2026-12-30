import 'package:flutter/material.dart';

class ThemeDefine {
  // Brand Accents (dynamically customizable via Accent Color setting)
  static const int kDefaultAccentColorValue = 0xFF00BCDF;
  static const List<int> kPresetAccentColors = [
    0xFF00BCDF, // Wmimo Cyan Blue (Default)
    0xFF38BDF8, // Sky Light Blue
    0xFF2563EB, // Royal Blue
    0xFF6366F1, // Indigo
    0xFFA78BFA, // Soft Lavender
    0xFF8B5CF6, // Violet
    0xFFF472B6, // Sakura Pink
    0xFFEC4899, // Rose Pink
    0xFFF97316, // Coral Orange
    0xFFF59E0B, // Warm Amber
    0xFF14B8A6, // Mint Teal
    0xFF10B981, // Emerald
  ];

  static Color kColorBlue = const Color(kDefaultAccentColorValue);
  static Color kColorBlueLight = const Color(0xFF38BDF8);
  static Color kColorBlueDark = const Color(0xFF0284C7);

  static int get accentColorValue => kColorBlue.toARGB32();

  /// Returns a high-contrast foreground color (dark slate or white) for text/icons
  /// placed on top of [color], preventing illegible white-on-pastel buttons.
  static Color onColor(Color color) {
    return color.computeLuminance() > 0.55
        ? const Color(0xFF0F172A)
        : Colors.white;
  }

  static Color get onPrimaryColor => onColor(kColorBlue);

  /// Returns an accent color tuned for [brightness] readability: in dark mode,
  /// overly dark custom colors are lifted so they stay legible on dark cards.
  static Color adaptiveAccent(Brightness brightness) {
    if (brightness == Brightness.dark) {
      final hsl = HSLColor.fromColor(kColorBlue);
      if (hsl.lightness < 0.48) {
        return hsl.withLightness(0.60).toColor();
      }
    }
    return kColorBlue;
  }

  static void applyAccentColor(int colorValue) {
    final normalized = (colorValue & 0x00FFFFFF) | 0xFF000000;
    if (normalized == kDefaultAccentColorValue) {
      kColorBlue = const Color(kDefaultAccentColorValue);
      kColorBlueLight = const Color(0xFF38BDF8);
      kColorBlueDark = const Color(0xFF0284C7);
      return;
    }
    final primary = Color(normalized);
    final hsl = HSLColor.fromColor(primary);
    kColorBlue = primary;
    kColorBlueLight = hsl
        .withLightness((hsl.lightness + 0.12).clamp(0.0, 0.92))
        .toColor();
    kColorBlueDark = hsl
        .withLightness((hsl.lightness - 0.12).clamp(0.08, 1.0))
        .toColor();
  }

  static String formatHexColor(int colorValue) {
    final rgb = colorValue & 0x00FFFFFF;
    return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  static int? parseHexColor(String raw) {
    var s = raw.trim().toUpperCase();
    if (s.startsWith('#')) s = s.substring(1);
    if (s.startsWith('0X')) s = s.substring(2);
    if (s.length == 3) {
      s = '${s[0]}${s[0]}${s[1]}${s[1]}${s[2]}${s[2]}';
    }
    if (s.length == 8) {
      s = s.substring(2);
    }
    if (s.length != 6) return null;
    final parsed = int.tryParse(s, radix: 16);
    if (parsed == null) return null;
    return 0xFF000000 | parsed;
  }

  // Neutral Colors
  static const kColorGrey = Color(0xFF98989D);
  static const kColorGreyLight = Color(0xFFE2E8F0);

  // Status Colors
  static const kColorGreenBright = Color(0xFF10B981);
  static const kColorAmber = Color(0xFFF59E0B);
  static const kColorRed = Color(0xFFEF4444);

  // Backgrounds & Surfaces (Native Desktop Black / Neutral Dark Palette)
  static const kColorLightBg = Color(0xFFF8FAFC);
  static const kColorLightCard = Color(0xFFFFFFFF);
  static const kColorDarkBg = Color(0xFF121212);
  static const kColorDarkSidebar = Color(0xFF161618);
  static const kColorDarkInner = Color(0xFF141416);
  static const kColorDarkCard = Color(0xFF1C1C1E);
  static const kColorDarkElevated = Color(0xFF262629);
  static const kColorDarkBorder = Color(0xFF2C2C2E);

  static const String kThemeSystem = "system";
  static const String kThemeLight = "light";
  static const String kThemeDark = "dark";

  static const String kLayoutModeAuto = "auto";
  static const String kLayoutModeDesktop = "desktop";
  static const String kLayoutModeMobile = "mobile";

  // UI Customization Tokens
  static const String kDensityCompact = "compact";
  static const String kDensityStandard = "standard";
  static const String kDensityComfortable = "comfortable";
  static const String kDensityLarge = "large";

  static const String kCardStyleOutlined = "outlined";
  static const String kCardStyleElevated = "elevated";
  static const String kCardStyleFlat = "flat";

  static const String kConnectStyleButton = "button";
  static const String kConnectStyleSwitch = "switch";

  static const String kTopLayoutAuto = "auto";
  static const String kTopLayoutSplit = "split";
  static const String kTopLayoutStacked = "stacked";

  static const String kSplitRatioLeftNarrow = "left_narrow";
  static const String kSplitRatioBalanced = "balanced";
  static const String kSplitRatioLeftWide = "left_wide";

  static const double kDefaultCardRadius = 18.0;
  static const double kDefaultHomeCardSpacing = 10.0;
  static const double kDefaultFontScale = 1.0;

  static String uiDensity = kDensityStandard;
  static double uiFontScale = kDefaultFontScale;
  static double uiCardRadius = kDefaultCardRadius;
  static String uiCardStyle = kCardStyleOutlined;
  static bool amoledDark = false;
  static bool sidebarDefaultCollapsed = false;
  static String sidebarWidthMode = kDensityStandard;
  static String listRowDensity = kDensityStandard;

  static VisualDensity get listTileVisualDensity => switch (listRowDensity) {
        kDensityCompact => VisualDensity.compact,
        kDensityComfortable => VisualDensity.comfortable,
        _ => VisualDensity.standard,
      };

  static double get listTileMinVerticalPadding => switch (listRowDensity) {
        kDensityCompact => 2.0,
        kDensityComfortable => 8.0,
        _ => 4.0,
      };

  static VisualDensity get visualDensity => switch (uiDensity) {
        kDensityCompact => VisualDensity.compact,
        kDensityComfortable => VisualDensity.comfortable,
        _ => VisualDensity.standard,
      };

  static CardThemeData buildCardTheme({
    required Color color,
    required Color borderColor,
    required bool isDark,
  }) {
    final radius = BorderRadius.circular(uiCardRadius);
    switch (uiCardStyle) {
      case kCardStyleElevated:
        return CardThemeData(
          color: color,
          surfaceTintColor: Colors.transparent,
          elevation: isDark ? 4 : 3,
          shadowColor: Colors.black.withValues(alpha: isDark ? 0.55 : 0.14),
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: radius),
        );
      case kCardStyleFlat:
        return CardThemeData(
          color: color,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: radius),
        );
      default:
        return CardThemeData(
          color: color,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: borderColor, width: 0.8),
          ),
        );
    }
  }

  // 4-Tier Radius Hierarchy
  static const double kRadiusLarge = 16.0;
  static const double kRadiusMedium = 12.0;
  static const double kRadiusSmall = 8.0;
  static const double kRadiusMicro = 4.0;

  static const BorderRadius kBorderRadius = BorderRadius.all(
    Radius.circular(kRadiusLarge),
  );
  static const BorderRadius kCardBorderRadius = BorderRadius.all(
    Radius.circular(kRadiusLarge),
  );
  static const BorderRadius kButtonBorderRadius = BorderRadius.all(
    Radius.circular(kRadiusMedium),
  );

  // Unified Motion Tokens
  static bool enableAnimations = true;

  static const Duration kDurationMicro = Duration(milliseconds: 150);
  static const Duration kDurationState = Duration(milliseconds: 200);
  static const Duration kDurationView = Duration(milliseconds: 220);

  static Duration get durationMicro =>
      enableAnimations ? kDurationMicro : Duration.zero;
  static Duration get durationState =>
      enableAnimations ? kDurationState : Duration.zero;
  static Duration get durationView =>
      enableAnimations ? kDurationView : Duration.zero;

  static Duration duration(Duration d) =>
      enableAnimations ? d : Duration.zero;

  static const Curve kCurveStandard = Curves.easeOutCubic;
  static const Curve kCurveEmphasized = Curves.easeOutQuart;
  static const Curve kCurveView = Curves.fastOutSlowIn;
}
