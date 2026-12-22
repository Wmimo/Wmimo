import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/themes.dart';

void main() {
  tearDown(() {
    ThemeDefine.applyAccentColor(ThemeDefine.kDefaultAccentColorValue);
  });

  test('ThemeDefine parses, formats, and applies custom accent colors', () {
    expect(ThemeDefine.parseHexColor('#FF5733'), 0xFFFF5733);
    expect(ThemeDefine.parseHexColor('2563eb'), 0xFF2563EB);
    expect(ThemeDefine.parseHexColor('#0bf'), 0xFF00BBFF);
    expect(ThemeDefine.parseHexColor('invalid'), isNull);
    expect(ThemeDefine.formatHexColor(0xFF00BCDF), '#00BCDF');

    ThemeDefine.applyAccentColor(0xFF8B5CF6);
    expect(ThemeDefine.kColorBlue, const Color(0xFF8B5CF6));
    expect(ThemeDefine.kColorBlueLight, isNot(equals(ThemeDefine.kColorBlue)));
    expect(ThemeDefine.kColorBlueDark, isNot(equals(ThemeDefine.kColorBlue)));

    ThemeDefine.applyAccentColor(ThemeDefine.kDefaultAccentColorValue);
    expect(ThemeDefine.kColorBlue, const Color(0xFF00BCDF));
  });

  test('Themes notifies listeners and SettingConfigItemUI persists accent_color', () {
    final themes = Themes();
    int notifications = 0;
    themes.addListener(() => notifications++);

    themes.setAccentColor(0xFFEC4899, true);
    expect(notifications, 1);
    expect(themes.accentColor(), 0xFFEC4899);
    expect(ThemeDefine.kColorBlue, const Color(0xFFEC4899));

    final ui = SettingConfigItemUI()..accentColor = 0xFFEC4899;
    final json = ui.toJson();
    expect(json['accent_color'], 0xFFEC4899);

    final restored = SettingConfigItemUI.fromJsonStatic(json);
    expect(restored.accentColor, 0xFFEC4899);
  });
}
