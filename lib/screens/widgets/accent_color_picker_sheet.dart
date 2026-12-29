import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/app/utils/home_widget_service.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/themes.dart';
import 'package:wmimo/screens/widgets/wmimo_logo.dart';

class AccentColorPickerSheet extends StatefulWidget {
  final bool isDialog;

  const AccentColorPickerSheet({
    super.key,
    this.isDialog = false,
  });

  static Future<void> show(BuildContext context) {
    HapticFeedback.selectionClick();
    final isDesktop = Platform.isWindows || Platform.isMacOS || Platform.isLinux;
    if (isDesktop) {
      return showDialog<void>(
        context: context,
        barrierDismissible: true,
        routeSettings: const RouteSettings(name: "AccentColorPickerDialog"),
        builder: (dialogCtx) => const AccentColorPickerSheet(isDialog: true),
      );
    }
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      routeSettings: const RouteSettings(name: "AccentColorPickerSheet"),
      builder: (sheetCtx) => const AccentColorPickerSheet(isDialog: false),
    );
  }

  @override
  State<AccentColorPickerSheet> createState() => _AccentColorPickerSheetState();
}

class _AccentColorPickerSheetState extends State<AccentColorPickerSheet> {
  late int _selectedColor;
  late HSLColor _hsl;
  late TextEditingController _hexController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _selectedColor = SettingManager.getConfig().ui.accentColor;
    _hsl = HSLColor.fromColor(Color(_selectedColor));
    _hexController = TextEditingController(
      text: ThemeDefine.formatHexColor(_selectedColor),
    );
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  void _previewHsl(HSLColor next) {
    final color = next.toColor();
    final normalized = (color.toARGB32() & 0x00FFFFFF) | 0xFF000000;
    setState(() {
      _hsl = next;
      _selectedColor = normalized;
      _errorText = null;
      _hexController.text = ThemeDefine.formatHexColor(normalized);
    });
    if (mounted) {
      Provider.of<Themes>(context, listen: false)
          .setAccentColor(normalized, true);
    }
  }

  Future<void> _applyColor(int colorValue) async {
    HapticFeedback.selectionClick();
    final normalized = (colorValue & 0x00FFFFFF) | 0xFF000000;
    setState(() {
      _selectedColor = normalized;
      _hsl = HSLColor.fromColor(Color(normalized));
      _errorText = null;
      _hexController.text = ThemeDefine.formatHexColor(normalized);
    });
    final setting = SettingManager.getConfig();
    setting.ui.accentColor = normalized;
    if (mounted) {
      Provider.of<Themes>(context, listen: false)
          .setAccentColor(normalized, true);
    }
    await SettingManager.save();
    unawaited(HomeWidgetService.refreshNodesAndSync(forceReload: false));
  }

  Future<void> _onApplyHex() async {
    final parsed = ThemeDefine.parseHexColor(_hexController.text);
    if (parsed == null) {
      setState(() {
        _errorText = Translations.of(context).meta.accentColorInvalidHex;
      });
      return;
    }
    await _applyColor(parsed);
    if (mounted) {
      Navigator.of(context).pop(parsed);
    }
  }

  Widget _buildLivePreview(
    BuildContext context,
    Color currentColor,
    bool isDark,
  ) {
    final onAccent = ThemeDefine.onColor(currentColor);
    final surface = isDark ? ThemeDefine.kColorDarkInner : ThemeDefine.kColorLightBg;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: currentColor.withValues(alpha: isDark ? 0.35 : 0.25),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              WmimoLogo(
                width: 34,
                height: 34,
                overrideAccentColor: currentColor,
              ),
              const SizedBox(width: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: currentColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  ThemeDefine.formatHexColor(_selectedColor),
                  style: TextStyle(
                    color: onAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: currentColor.withValues(alpha: isDark ? 0.2 : 0.14),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: currentColor.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt_rounded, size: 13, color: currentColor),
                    const SizedBox(width: 3),
                    Text(
                      '42 ms',
                      style: TextStyle(
                        color: currentColor,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                width: 38,
                height: 22,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: currentColor,
                  borderRadius: BorderRadius.circular(11),
                ),
                alignment: Alignment.centerRight,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.68,
              minHeight: 5,
              backgroundColor:
                  currentColor.withValues(alpha: isDark ? 0.18 : 0.14),
              valueColor: AlwaysStoppedAnimation<Color>(currentColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientSlider({
    required String label,
    required double value,
    required double min,
    required double max,
    required List<Color> gradientColors,
    required ValueChanged<double> onChanged,
    required ValueChanged<double> onChangeEnd,
  }) {
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
          width: 24,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
            ),
          ),
        ),
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: LinearGradient(colors: gradientColors),
                ),
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 8,
                  activeTrackColor: Colors.transparent,
                  inactiveTrackColor: Colors.transparent,
                  thumbColor: Colors.white,
                  overlayColor: Color(_selectedColor).withValues(alpha: 0.16),
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 8,
                    elevation: 2,
                  ),
                ),
                child: Slider(
                  value: value.clamp(min, max),
                  min: min,
                  max: max,
                  onChanged: onChanged,
                  onChangeEnd: onChangeEnd,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardBg = isDark ? ThemeDefine.kColorDarkCard : Colors.white;
    final currentColor = Color(_selectedColor);

    final content = SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!widget.isDialog)
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 10, bottom: 2),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.dividerColor.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: currentColor.withValues(alpha: isDark ? 0.22 : 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.palette_outlined,
                    size: 20,
                    color: currentColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tcontext.meta.accentColor,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tcontext.meta.accentColorTips,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.55),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: _selectedColor ==
                          ThemeDefine.kDefaultAccentColorValue
                      ? null
                      : () => _applyColor(ThemeDefine.kDefaultAccentColorValue),
                  child: Text(tcontext.meta.reset),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 0.8),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLivePreview(context, currentColor, isDark),
                const SizedBox(height: 16),
                // Preset color grid
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: ThemeDefine.kPresetAccentColors.map((colorVal) {
                    final selected = _selectedColor == colorVal;
                    final c = Color(colorVal);
                    return GestureDetector(
                      key: Key('accent_preset_${colorVal.toRadixString(16)}'),
                      onTap: () => _applyColor(colorVal),
                      child: AnimatedContainer(
                        duration: ThemeDefine.durationMicro,
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected
                                ? (isDark ? Colors.white : Colors.black87)
                                : Colors.transparent,
                            width: 2.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: c.withValues(alpha: selected ? 0.45 : 0.2),
                              blurRadius: selected ? 10 : 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: selected
                            ? Icon(
                                Icons.check_rounded,
                                color: ThemeDefine.onColor(c),
                                size: 19,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                // HSL fine-tuning sliders
                _buildGradientSlider(
                  label: 'H',
                  value: _hsl.hue,
                  min: 0,
                  max: 360,
                  gradientColors: const [
                    Color(0xFFFF0000),
                    Color(0xFFFFFF00),
                    Color(0xFF00FF00),
                    Color(0xFF00FFFF),
                    Color(0xFF0000FF),
                    Color(0xFFFF00FF),
                    Color(0xFFFF0000),
                  ],
                  onChanged: (v) => _previewHsl(_hsl.withHue(v)),
                  onChangeEnd: (_) => _applyColor(_selectedColor),
                ),
                _buildGradientSlider(
                  label: 'S',
                  value: _hsl.saturation,
                  min: 0.1,
                  max: 1.0,
                  gradientColors: [
                    _hsl.withSaturation(0.1).toColor(),
                    _hsl.withSaturation(1.0).toColor(),
                  ],
                  onChanged: (v) => _previewHsl(_hsl.withSaturation(v)),
                  onChangeEnd: (_) => _applyColor(_selectedColor),
                ),
                _buildGradientSlider(
                  label: 'L',
                  value: _hsl.lightness,
                  min: 0.18,
                  max: 0.82,
                  gradientColors: [
                    _hsl.withLightness(0.18).toColor(),
                    _hsl.withLightness(0.50).toColor(),
                    _hsl.withLightness(0.82).toColor(),
                  ],
                  onChanged: (v) => _previewHsl(_hsl.withLightness(v)),
                  onChangeEnd: (_) => _applyColor(_selectedColor),
                ),
                const SizedBox(height: 10),
                // Custom HEX input
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42,
                      height: 44,
                      decoration: BoxDecoration(
                        color: currentColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: theme.dividerColor.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _hexController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: tcontext.meta.accentColorCustomHex,
                          errorText: _errorText,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 11,
                          ),
                        ),
                        onChanged: (val) {
                          final parsed = ThemeDefine.parseHexColor(val);
                          if (parsed != null) {
                            setState(() {
                              _selectedColor = parsed;
                              _hsl = HSLColor.fromColor(Color(parsed));
                              _errorText = null;
                            });
                          }
                        },
                        onSubmitted: (_) => _onApplyHex(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: currentColor,
                          foregroundColor: ThemeDefine.onColor(currentColor),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        onPressed: _onApplyHex,
                        child: Text(tcontext.meta.ok),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (widget.isDialog) {
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Container(
          width: 440,
          constraints: const BoxConstraints(maxWidth: 440),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: theme.dividerColor.withValues(alpha: isDark ? 0.25 : 0.12),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: content,
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(context).pop(),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: GestureDetector(
            onTap: () {},
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 520),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
                      blurRadius: 24,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: SafeArea(
                  top: false,
                  child: content,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
