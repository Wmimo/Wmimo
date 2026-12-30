
import 'dart:async';
import 'dart:io';

import 'package:after_layout/after_layout.dart';
import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/theme_config.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/framework.dart';
import 'package:wmimo/screens/widgets/wmimo_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProxyGroupScreenScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routSettings() {
    return const RouteSettings(name: "ProxyGroupScreenScreen");
  }

  final String name;
  final List<String> proxies;
  final List<ClashProxiesNode> nodes;
  const ProxyGroupScreenScreen({
    super.key,
    required this.name,
    required this.proxies,
    required this.nodes,
  });

  @override
  State<ProxyGroupScreenScreen> createState() => _ProxyGroupScreenScreenState();
}

class _ProxyGroupScreenScreenState
    extends LasyRenderingState<ProxyGroupScreenScreen>
    with AfterLayoutMixin {
  final _searchController = TextEditingController();
  List<ClashProxiesNode> _searchedData = [];
  final List<String> _checked = [];
  List<String> _notExist = [];
  @override
  void initState() {
    super.initState();
    Set<String> nodeNames = {};
    for (var node in widget.nodes) {
      nodeNames.add(node.name);
    }

    for (var proxy in widget.proxies) {
      if (nodeNames.contains(proxy)) {
        _checked.add(proxy);
      } else {
        _notExist.add(proxy);
      }
    }
    _searchedData = widget.nodes;
  }

  @override
  FutureOr<void> afterFirstLayout(BuildContext context) async {
    final tcontext = Translations.of(context);
    if (_notExist.isNotEmpty) {
      bool tooMuch = _notExist.length > 5;
      if (tooMuch) {
        _notExist = _notExist.sublist(0, 5);
      }
      String err = "\n[${_notExist.join("\n")}${tooMuch ? "\n..." : ""}]";
      DialogUtils.showAlertDialog(
        context,
        tcontext.meta.proxyNodeFailure(p: err),
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
    }
    _notExist.clear();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadSearch(String? textVal) {
    if ((textVal != null) && textVal.isNotEmpty) {
      String search = textVal.toLowerCase();
      final data = widget.nodes.where((app) {
        String name = app.name.toLowerCase();
        return name.contains(search);
      }).toList();
      _searchedData = data;
      setState(() {});
    } else {
      _searchedData = widget.nodes;
      setState(() {});
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _searchedData = widget.nodes;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final allVisibleSelected = _searchedData.isNotEmpty &&
        _searchedData.every((n) => _checked.contains(n.name));

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          Navigator.pop(context, _checked);
        }
      },
      child: Scaffold(
        appBar: WmimoAppBar(
          title: tcontext.meta.proxyNodeList,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 19),
            onPressed: () => Navigator.pop(context, _checked),
          ),
          actions: [
            IconButton(
              tooltip: tcontext.meta.save,
              icon: Icon(
                Icons.check_rounded,
                size: 22,
                color: ThemeDefine.adaptiveAccent(theme.brightness),
              ),
              onPressed: () {
                HapticFeedback.lightImpact();
                Navigator.pop(context, _checked);
              },
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: WmimoSearchBar(
                  controller: _searchController,
                  hintText: tcontext.meta.search,
                  textInputAction: TextInputAction.done,
                  onChanged: _loadSearch,
                  onClear: _clearSearch,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: ThemeDefine.kColorBlue.withValues(
                          alpha: isDark ? 0.18 : 0.12,
                        ),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        "${widget.name} · ${_checked.length}/${widget.nodes.length}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ThemeDefine.adaptiveAccent(theme.brightness),
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (_searchedData.isNotEmpty)
                      TextButton.icon(
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (allVisibleSelected) {
                              final visibleNames =
                                  _searchedData.map((n) => n.name).toSet();
                              _checked.removeWhere(visibleNames.contains);
                            } else {
                              for (final node in _searchedData) {
                                if (!_checked.contains(node.name)) {
                                  _checked.add(node.name);
                                }
                              }
                            }
                          });
                        },
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          foregroundColor: allVisibleSelected
                              ? theme.colorScheme.onSurfaceVariant
                              : ThemeDefine.adaptiveAccent(theme.brightness),
                        ),
                        icon: Icon(
                          allVisibleSelected
                              ? Icons.deselect_rounded
                              : Icons.select_all_rounded,
                          size: 16,
                        ),
                        label: Text(
                          allVisibleSelected
                              ? tcontext.meta.deselectAll
                              : tcontext.meta.selectAll,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(child: _loadListView()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loadListView() {
    if (_searchedData.isEmpty) {
      final tcontext = Translations.of(context);
      final theme = Theme.of(context);
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.dns_outlined,
              size: 40,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 10),
            Text(
              tcontext.meta.none,
              style: TextStyle(
                fontSize: ThemeConfig.kFontSizeGroupItem,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }
    return Scrollbar(
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        itemCount: _searchedData.length,
        itemBuilder: (BuildContext context, int index) {
          ClashProxiesNode current = _searchedData[index];
          return createWidget(current, index);
        },
      ),
    );
  }

  Widget createWidget(ClashProxiesNode current, int index) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = ThemeDefine.adaptiveAccent(theme.brightness);
    final isChecked = _checked.contains(current.name);
    final cardColor = isChecked
        ? accent.withValues(alpha: isDark ? 0.14 : 0.08)
        : (isDark ? ThemeDefine.kColorDarkCard : Colors.white);
    final borderColor = isChecked
        ? accent.withValues(alpha: 0.55)
        : theme.dividerColor.withValues(alpha: isDark ? 0.35 : 0.55);

    String? delayText;
    Color? delayColor;
    if (current.delay != null && current.delay! > 0) {
      delayText = "${current.delay} ms";
      if (current.delay! < 800) {
        delayColor = ThemeDefine.kColorGreenBright;
      } else if (current.delay! < 1500) {
        delayColor = ThemeDefine.kColorAmber;
      } else {
        delayColor = ThemeDefine.kColorRed;
      }
    }

    final radius = BorderRadius.circular(
      ThemeDefine.uiCardRadius.clamp(10.0, 16.0),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              if (!isChecked) {
                _checked.add(current.name);
              } else {
                _checked.remove(current.name);
              }
            });
          },
          child: AnimatedContainer(
            duration: ThemeDefine.durationMicro,
            curve: ThemeDefine.kCurveStandard,
            constraints: const BoxConstraints(minHeight: 60),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: radius,
              border: Border.all(
                color: borderColor,
                width: isChecked ? 1.1 : 0.8,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: (isChecked ? accent : theme.colorScheme.onSurface)
                        .withValues(alpha: isChecked ? 0.16 : 0.06),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    (index + 1).toString(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isChecked
                          ? accent
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                          fontFamilyFallback: Platform.isWindows
                              ? const ['Emoji']
                              : null,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: isDark ? 0.1 : 0.06,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              current.type,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          if (delayText != null && delayColor != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: delayColor.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                delayText,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: delayColor,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                AnimatedSwitcher(
                  duration: ThemeDefine.durationMicro,
                  child: isChecked
                      ? Icon(
                          Icons.check_circle_rounded,
                          key: const ValueKey('checked'),
                          color: accent,
                          size: 24,
                        )
                      : Icon(
                          Icons.radio_button_unchecked_rounded,
                          key: const ValueKey('unchecked'),
                          color: theme.colorScheme.onSurfaceVariant.withValues(
                            alpha: 0.45,
                          ),
                          size: 24,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
