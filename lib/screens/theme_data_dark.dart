import 'package:wmimo/screens/theme_define.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ThemeDataDark {
  static const Color mainColor = ThemeDefine.kColorDarkCard;
  static const Color mainBgColor = ThemeDefine.kColorDarkBg;

  static ThemeData theme(BuildContext context) {
    final darkPrimary = ThemeDefine.adaptiveAccent(Brightness.dark);
    final isAmoled = ThemeDefine.amoledDark;
    final bgColor = isAmoled ? Colors.black : ThemeDefine.kColorDarkBg;
    final sidebarColor =
        isAmoled ? const Color(0xFF060607) : ThemeDefine.kColorDarkSidebar;
    final cardColor =
        isAmoled ? const Color(0xFF0D0D0F) : ThemeDefine.kColorDarkCard;
    final elevatedColor =
        isAmoled ? const Color(0xFF17171A) : ThemeDefine.kColorDarkElevated;
    final borderColor =
        isAmoled ? const Color(0xFF1F1F23) : ThemeDefine.kColorDarkBorder;
    final cardRadius = ThemeDefine.uiCardRadius;

    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: darkPrimary,
      primary: darkPrimary,
      onPrimary: ThemeDefine.onColor(darkPrimary),
      brightness: Brightness.dark,
      surface: bgColor,
    ).copyWith(
      surface: bgColor,
      surfaceDim: isAmoled ? Colors.black : const Color(0xFF0D0D0E),
      surfaceBright: const Color(0xFF2C2C2E),
      surfaceContainerLowest: isAmoled ? Colors.black : const Color(0xFF0E0E10),
      surfaceContainerLow: sidebarColor,
      surfaceContainer: cardColor,
      surfaceContainerHigh: elevatedColor,
      surfaceContainerHighest: const Color(0xFF323236),
      onSurface: const Color(0xFFF2F2F7),
      onSurfaceVariant: const Color(0xFF98989D),
      outline: const Color(0xFF3A3A3C),
      outlineVariant: borderColor,
      surfaceTint: Colors.transparent,
    );

    return ThemeData(
      useMaterial3: true,
      visualDensity: ThemeDefine.visualDensity,
      colorScheme: scheme,
      platform: TargetPlatform.iOS,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      scaffoldBackgroundColor: bgColor,
      canvasColor: cardColor,
      cardColor: cardColor,
      dividerColor: borderColor,
      focusColor: ThemeDefine.kColorBlue.withValues(alpha: 0.22),
      appBarTheme: AppBarTheme(
        backgroundColor: bgColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: ThemeDefine.buildCardTheme(
        color: cardColor,
        borderColor: borderColor,
        isDark: true,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cardColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius.clamp(8.0, 22.0)),
          side: BorderSide(
            color: borderColor,
            width: 0.8,
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: elevatedColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: borderColor,
            width: 0.8,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 0.8,
        space: 1,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardColor,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: ThemeDefine.kColorDarkInner,
        filled: true,
        labelStyle: TextStyle(color: Color(0xFF98989D)),
        floatingLabelStyle: TextStyle(color: ThemeDefine.kColorBlue),
        helperStyle: TextStyle(color: Color(0xFF98989D)),
        hintStyle: TextStyle(color: Color(0xFF8E8E93)),
        errorStyle: TextStyle(color: ThemeDefine.kColorRed),
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: ThemeDefine.kColorDarkBorder),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ThemeDefine.kColorDarkBorder),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ThemeDefine.kColorBlue, width: 1.5),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      listTileTheme: ListTileThemeData(
        dense: ThemeDefine.listRowDensity == ThemeDefine.kDensityCompact,
        visualDensity: ThemeDefine.listTileVisualDensity,
        minVerticalPadding: ThemeDefine.listTileMinVerticalPadding,
        contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(0),
          backgroundColor: WidgetStateProperty.resolveWith((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.focused)) {
              return ThemeDefine.kColorBlueDark;
            }
            if (states.contains(WidgetState.selected)) {
              return ThemeDefine.kColorBlueLight;
            }
            return ThemeDefine.kColorBlue;
          }),
          foregroundColor: WidgetStateProperty.all(Colors.white),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return null;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ThemeDefine.kColorBlue;
          }
          return null;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.all(ThemeDefine.kColorDarkElevated),
        checkColor: WidgetStateProperty.all(ThemeDefine.kColorBlue),
        overlayColor: WidgetStateProperty.all(Colors.grey),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 60,
        backgroundColor: ThemeDefine.kColorDarkSidebar,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: ThemeDefine.kColorBlue.withValues(alpha: 0.2),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: ThemeDefine.kColorBlue, size: 22);
          }
          return const IconThemeData(color: Color(0xFF8E8E93), size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: ThemeDefine.kColorBlue,
            );
          }
          return const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xFF98989D),
          );
        }),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(strokeWidth: 2.5),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        elevation: 3,
        backgroundColor: ThemeDefine.kColorDarkElevated,
        contentTextStyle: const TextStyle(color: Color(0xFFF2F2F7), fontSize: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThemeDefine.kRadiusMedium),
          side: const BorderSide(color: ThemeDefine.kColorDarkBorder, width: 0.8),
        ),
      ),
    );
  }
}
