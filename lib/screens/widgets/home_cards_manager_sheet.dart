import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:wmimo/app/modules/setting_manager.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/themes.dart';

class HomeCardsManagerSheet extends StatefulWidget {
  final bool isDialog;

  const HomeCardsManagerSheet({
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
        routeSettings: const RouteSettings(name: "HomeCardsManagerDialog"),
        builder: (dialogCtx) => const HomeCardsManagerSheet(isDialog: true),
      );
    }
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      routeSettings: const RouteSettings(name: "HomeCardsManagerSheet"),
      builder: (sheetCtx) => const HomeCardsManagerSheet(isDialog: false),
    );
  }

  @override
  State<HomeCardsManagerSheet> createState() => _HomeCardsManagerSheetState();
}

class _HomeCardsManagerSheetState extends State<HomeCardsManagerSheet> {
  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final ui = SettingManager.getConfig().ui;

    final cardBg = isDark ? ThemeDefine.kColorDarkCard : Colors.white;

    if (widget.isDialog) {
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Container(
          width: 480,
          constraints: BoxConstraints(
            maxWidth: 480,
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(context, isDark, theme, tcontext),
              const Divider(height: 1, thickness: 0.8),
              _buildQuickActionsRow(context, isDark, theme, tcontext, ui),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildStyleControlsSection(
                        context,
                        isDark,
                        theme,
                        tcontext,
                        ui,
                      ),
                      const SizedBox(height: 12),
                      _buildTilesList(context, isDark, theme, tcontext, ui),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Mobile Bottom Sheet
    return GestureDetector(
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
              constraints: BoxConstraints(
                maxWidth: 520,
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
                    blurRadius: 24,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Drag handle
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 10, bottom: 4),
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF475569)
                              : const Color(0xFFCBD5E1),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    _buildHeader(context, isDark, theme, tcontext),
                    const Divider(height: 1, thickness: 0.8),
                    _buildQuickActionsRow(context, isDark, theme, tcontext, ui),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildStyleControlsSection(
                              context,
                              isDark,
                              theme,
                              tcontext,
                              ui,
                            ),
                            const SizedBox(height: 12),
                            _buildTilesList(
                              context,
                              isDark,
                              theme,
                              tcontext,
                              ui,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    bool isDark,
    ThemeData theme,
    Translations tcontext,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: ThemeDefine.kColorBlue.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.dashboard_customize_outlined,
              size: 20,
              color: ThemeDefine.kColorBlue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tcontext.meta.homeCardsManage,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tcontext.meta.homeCardsManageTips,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsRow(
    BuildContext context,
    bool isDark,
    ThemeData theme,
    Translations tcontext,
    SettingConfigItemUI ui,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildQuickPill(
                        icon: Icons.unfold_less_rounded,
                        label: tcontext.meta.collapseAllCards,
                        onTap: _collapseAll,
                      ),
                      const SizedBox(width: 8),
                      _buildQuickPill(
                        icon: Icons.unfold_more_rounded,
                        label: tcontext.meta.expandAllCards,
                        onTap: _expandAll,
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  _buildQuickPill(
                    icon: Icons.refresh_rounded,
                    label: tcontext.meta.resetDefaultCards,
                    onTap: _resetDefaults,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTilesList(
    BuildContext context,
    bool isDark,
    ThemeData theme,
    Translations tcontext,
    SettingConfigItemUI ui,
  ) {
    final order = ui.homeCardsOrder;
    for (final id in SettingConfigItemUI.kDefaultHomeCardsOrder) {
      if (!order.contains(id)) {
        order.add(id);
      }
    }

    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      itemCount: order.length,
      proxyDecorator: (child, index, animation) {
        return Material(
          elevation: 6,
          color: Colors.transparent,
          shadowColor: Colors.black54,
          borderRadius: BorderRadius.circular(12),
          child: child,
        );
      },
      onReorderItem: (int oldIndex, int newIndex) {
        HapticFeedback.selectionClick();
        setState(() {
          final item = order.removeAt(oldIndex);
          order.insert(newIndex, item);
        });
        _saveAndNotify();
      },
      itemBuilder: (context, index) {
        final id = order[index];
        return _buildCardItem(
          key: ValueKey(id),
          id: id,
          index: index,
          context: context,
          isDark: isDark,
          theme: theme,
          tcontext: tcontext,
          ui: ui,
        );
      },
    );
  }

  Widget _buildCardItem({
    required Key key,
    required String id,
    required int index,
    required BuildContext context,
    required bool isDark,
    required ThemeData theme,
    required Translations tcontext,
    required SettingConfigItemUI ui,
  }) {
    final IconData icon;
    final Color iconColor;
    final String title;
    final bool value;
    final ValueChanged<bool> onChanged;

    switch (id) {
      case 'traffic':
        icon = Icons.ssid_chart_rounded;
        iconColor = ThemeDefine.kColorAmber;
        title = tcontext.meta.trafficStats;
        value = ui.showTrafficChart;
        onChanged = (val) {
          setState(() => ui.showTrafficChart = val);
          _saveAndNotify();
        };
        break;
      case 'web_test':
        icon = Icons.wifi_tethering_rounded;
        iconColor = ThemeDefine.kColorBlue;
        title = tcontext.meta.websiteTest;
        value = ui.showWebsiteTest;
        onChanged = (val) {
          setState(() => ui.showWebsiteTest = val);
          _saveAndNotify();
        };
        break;
      case 'ip_info':
        icon = Icons.public_rounded;
        iconColor = ThemeDefine.kColorBlue;
        title = tcontext.meta.ipInfo;
        value = ui.showIpInfo;
        onChanged = (val) {
          setState(() => ui.showIpInfo = val);
          _saveAndNotify();
        };
        break;
      case 'plan_usage':
        icon = Icons.donut_large_rounded;
        iconColor = ThemeDefine.kColorGreenBright;
        title = tcontext.meta.planUsage;
        value = ui.showSubscription;
        onChanged = (val) {
          setState(() => ui.showSubscription = val);
          _saveAndNotify();
        };
        break;
      case 'quick_tools':
      default:
        icon = Icons.grid_view_rounded;
        iconColor = const Color(0xFF8B5CF6);
        title = tcontext.meta.quickActions;
        value = ui.showQuickActions;
        onChanged = (val) {
          setState(() => ui.showQuickActions = val);
          _saveAndNotify();
        };
        break;
    }

    return _buildSwitchTile(
      key: key,
      index: index,
      icon: icon,
      iconColor: iconColor,
      title: title,
      value: value,
      onChanged: onChanged,
    );
  }

  Widget _buildQuickPill({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5.5),
          decoration: BoxDecoration(
            color: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.dividerColor.withValues(alpha: isDark ? 0.2 : 0.1),
              width: 0.8,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 13.5,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required Key key,
    required int index,
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bgColor = isDark ? ThemeDefine.kColorDarkInner : const Color(0xFFF8FAFC);
    final borderColor = theme.dividerColor.withValues(alpha: isDark ? 0.25 : 0.12);

    return Container(
      key: key,
      margin: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: borderColor, width: 0.8),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onChanged(!value);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Transform.scale(
                  scale: 0.82,
                  child: Switch.adaptive(
                    value: value,
                    activeTrackColor: ThemeDefine.kColorBlue,
                    activeThumbColor: Colors.white,
                    onChanged: (v) {
                      HapticFeedback.lightImpact();
                      onChanged(v);
                    },
                  ),
                ),
                const SizedBox(width: 6),
                ReorderableDragStartListener(
                  index: index,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.grab,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        Icons.drag_indicator_rounded,
                        size: 20,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStyleControlsSection(
    BuildContext context,
    bool isDark,
    ThemeData theme,
    Translations tcontext,
    SettingConfigItemUI ui,
  ) {
    final c = tcontext.uiCustom;
    final bg = isDark
        ? ThemeDefine.kColorDarkInner
        : const Color(0xFFF8FAFC);
    final border = theme.dividerColor.withValues(alpha: isDark ? 0.3 : 0.45);

    Widget choiceRow<T>({
      required String label,
      required T value,
      required List<(T, String)> options,
      required ValueChanged<T> onSelected,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(
              width: 108,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
                ),
              ),
            ),
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                alignment: WrapAlignment.end,
                children: [
                  for (final opt in options)
                    Builder(builder: (_) {
                      final selected = opt.$1 == value;
                      return ChoiceChip(
                        label: Text(
                          opt.$2,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                        ),
                        selected: selected,
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        showCheckmark: false,
                        selectedColor:
                            ThemeDefine.kColorBlue.withValues(alpha: 0.2),
                        side: BorderSide(
                          color: selected
                              ? ThemeDefine.kColorBlue.withValues(alpha: 0.65)
                              : border,
                          width: 0.8,
                        ),
                        onSelected: (_) {
                          HapticFeedback.selectionClick();
                          onSelected(opt.$1);
                        },
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            c.sectionHome,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          choiceRow<String>(
            label: c.homeTopDensity,
            value: ui.homeTopDensity,
            options: [
              (ThemeDefine.kDensityCompact, c.densityCompact),
              (ThemeDefine.kDensityStandard, c.densityStandard),
              (ThemeDefine.kDensityLarge, c.densityLarge),
            ],
            onSelected: (v) {
              setState(() => ui.homeTopDensity = v);
              _saveAndNotify();
            },
          ),
          choiceRow<String>(
            label: c.homeConnectStyle,
            value: ui.homeConnectStyle,
            options: [
              (ThemeDefine.kConnectStyleButton, c.connectStyleButton),
              (ThemeDefine.kConnectStyleSwitch, c.connectStyleSwitch),
            ],
            onSelected: (v) {
              setState(() => ui.homeConnectStyle = v);
              _saveAndNotify();
            },
          ),
          choiceRow<String>(
            label: c.homeTopLayout,
            value: ui.homeTopLayout,
            options: [
              (ThemeDefine.kTopLayoutAuto, c.topLayoutAuto),
              (ThemeDefine.kTopLayoutSplit, c.topLayoutSplit),
              (ThemeDefine.kTopLayoutStacked, c.topLayoutStacked),
            ],
            onSelected: (v) {
              setState(() => ui.homeTopLayout = v);
              _saveAndNotify();
            },
          ),
          choiceRow<double>(
            label: c.homeCardSpacing,
            value: ui.homeCardSpacing,
            options: [
              (6.0, "6px"),
              (10.0, "10px"),
              (14.0, "14px"),
            ],
            onSelected: (v) {
              setState(() => ui.homeCardSpacing = v);
              _saveAndNotify();
            },
          ),
          choiceRow<String>(
            label: c.homeSplitRatio,
            value: ui.homeSplitRatio,
            options: [
              (ThemeDefine.kSplitRatioLeftNarrow, c.ratioLeftNarrow),
              (ThemeDefine.kSplitRatioBalanced, c.ratioBalanced),
              (ThemeDefine.kSplitRatioLeftWide, c.ratioLeftWide),
            ],
            onSelected: (v) {
              setState(() => ui.homeSplitRatio = v);
              _saveAndNotify();
            },
          ),
          choiceRow<double>(
            label: c.cardRadius,
            value: ui.uiCardRadius,
            options: [
              (6.0, "6"),
              (14.0, "14"),
              (18.0, "18"),
              (24.0, "24"),
            ],
            onSelected: (v) {
              setState(() {
                ui.uiCardRadius = v;
                ThemeDefine.uiCardRadius = v;
              });
              _refreshThemesIfProvided();
              _saveAndNotify();
            },
          ),
        ],
      ),
    );
  }

  void _collapseAll() {
    HapticFeedback.lightImpact();
    final ui = SettingManager.getConfig().ui;
    setState(() {
      ui.collapseTrafficChart = true;
      ui.collapseWebsiteTest = true;
      ui.collapseIpInfo = true;
      ui.collapseSubscription = true;
      ui.collapseQuickActions = true;
    });
    _saveAndNotify();
  }

  void _expandAll() {
    HapticFeedback.lightImpact();
    final ui = SettingManager.getConfig().ui;
    setState(() {
      ui.collapseTrafficChart = false;
      ui.collapseWebsiteTest = false;
      ui.collapseIpInfo = false;
      ui.collapseSubscription = false;
      ui.collapseQuickActions = false;
    });
    _saveAndNotify();
  }

  void _resetDefaults() {
    HapticFeedback.lightImpact();
    final ui = SettingManager.getConfig().ui;
    setState(() {
      ui.showTrafficChart = true;
      ui.showWebsiteTest = true;
      ui.showIpInfo = true;
      ui.showSubscription = true;
      ui.showQuickActions = true;
      ui.collapseTrafficChart = false;
      ui.collapseWebsiteTest = false;
      ui.collapseIpInfo = false;
      ui.collapseSubscription = false;
      ui.collapseQuickActions = false;
      ui.maskIp = true;
      ui.homeTopDensity = ThemeDefine.kDensityStandard;
      ui.homeConnectStyle = ThemeDefine.kConnectStyleButton;
      ui.homeTopLayout = ThemeDefine.kTopLayoutAuto;
      ui.homeCardSpacing = ThemeDefine.kDefaultHomeCardSpacing;
      ui.homeSplitRatio = ThemeDefine.kSplitRatioLeftNarrow;
      ui.uiCardRadius = ThemeDefine.kDefaultCardRadius;
      ThemeDefine.uiCardRadius = ThemeDefine.kDefaultCardRadius;
      ui.homeCardsOrder = List<String>.from(SettingConfigItemUI.kDefaultHomeCardsOrder);
    });
    _refreshThemesIfProvided();
    _saveAndNotify();
  }

  void _refreshThemesIfProvided() {
    try {
      Provider.of<Themes>(context, listen: false).refresh();
    } on ProviderNotFoundException {
      // Optional in standalone widget tests.
    }
  }

  void _saveAndNotify() {
    SettingManager.save();
    SettingManager.notifyHomeCardsChanged();
  }
}
