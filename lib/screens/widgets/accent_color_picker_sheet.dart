import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/themes.dart';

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
  late TextEditingController _hexController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _selectedColor = SettingManager.getConfig().ui.accentColor;
    _hexController = TextEditingController(
      text: ThemeDefine.formatHexColor(_selectedColor),
    );
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  Future<void> _applyColor(int colorValue) async {
    HapticFeedback.selectionClick();
    final normalized = (colorValue & 0x00FFFFFF) | 0xFF000000;
    setState(() {
      _selectedColor = normalized;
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
  }

  void _onApplyHex() {
    final parsed = ThemeDefine.parseHexColor(_hexController.text);
    if (parsed == null) {
      setState(() {
        _errorText = Translations.of(context).meta.accentColorInvalidHex;
      });
      return;
    }
    _applyColor(parsed);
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
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Preset color grid
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: ThemeDefine.kPresetAccentColors.map((colorVal) {
                    final selected = _selectedColor == colorVal;
                    final c = Color(colorVal);
                    return GestureDetector(
                      key: Key('accent_preset_${colorVal.toRadixString(16)}'),
                      onTap: () => _applyColor(colorVal),
                      child: AnimatedContainer(
                        duration: ThemeDefine.durationMicro,
                        width: 42,
                        height: 42,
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
                            ? const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 20,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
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
                        onSubmitted: (_) => _onApplyHex(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: currentColor,
                          foregroundColor: Colors.white,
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
