import 'dart:io';

import 'package:wmimo/app/clash/clash_http_api.dart';
import 'package:wmimo/app/modules/diversion_template_manager.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/proxygroup_select_screen.dart';
import 'package:wmimo/screens/theme_config.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/framework.dart';
import 'package:flutter/material.dart';

class ProxyGroupsScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routSettings() {
    return RouteSettings(name: "ProxyGroupsScreen");
  }

  final ProfileSetting profile;
  final List<ClashProxiesNode> nodes;
  const ProxyGroupsScreen({
    super.key,
    required this.profile,
    required this.nodes,
  });

  @override
  State<ProxyGroupsScreen> createState() => _ProxyGroupsScreenState();
}

class _ProxyGroupsScreenState extends LasyRenderingState<ProxyGroupsScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.zero, child: AppBar()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: const SizedBox(
                        width: 50,
                        height: 30,
                        child: Icon(Icons.arrow_back_ios_outlined, size: 26),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        tcontext.meta.proxyGroups,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: ThemeConfig.kFontWeightTitle,
                          fontSize: ThemeConfig.kFontSizeTitle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 50, height: 30),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
                  child: _loadListView(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loadListView() {
    final tcontext = Translations.of(context);
    final proxyGroups = DiversionTemplateManager.getProxyGroupTemplates();
    if (proxyGroups.isEmpty) {
      return Center(
        child: Text(
          tcontext.meta.none,
          style: TextStyle(
            fontSize: ThemeConfig.kFontSizeGroupItem,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return Scrollbar(
      child: ListView.builder(
        itemCount: proxyGroups.length,
        itemBuilder: (context, i) => createWidget(i, proxyGroups[i]),
      ),
    );
  }

  Widget createWidget(int index, ProxyGroupTemplate current) {
    final selectedCount =
        widget.profile.proxyGroups[current.name]?.proxies.length ?? 0;
    final typeLabel =
        ProxyGroupTemplate.toClashProtocolTypeString(current.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: Material(
        borderRadius: ThemeDefine.kBorderRadius,
        child: InkWell(
          borderRadius: ThemeDefine.kBorderRadius,
          onTap: () {
            onTapEdit(current.name);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            width: double.infinity,
            height: ThemeConfig.kListItemHeight2 - 2,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current.name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: ThemeConfig.kFontSizeGroupItem,
                          fontFamilyFallback: Platform.isWindows
                              ? const ['Emoji']
                              : null,
                        ),
                      ),
                      Text(
                        "$typeLabel ($selectedCount)",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onTapEdit(String name) async {
    List<ClashProxiesNode> nodes = [];
    final proxyGroups = DiversionTemplateManager.getProxyGroupTemplates();
    for (var pg in proxyGroups) {
      if (pg.name != name) {
        ClashProxiesNode cn = ClashProxiesNode();
        cn.name = pg.name;
        cn.type = ProxyGroupTemplate.toClashProtocolTypeString(pg.type);
        nodes.add(cn);
      }
    }
    nodes.addAll(widget.nodes);
    widget.profile.proxyGroups[name] ??= ProfileSettingProxyGroup();
    final pg = await Navigator.push(
      context,
      MaterialPageRoute(
        settings: ProxyGroupScreenScreen.routSettings(),
        builder: (context) => ProxyGroupScreenScreen(
          name: name,
          proxies: widget.profile.proxyGroups[name]!.proxies,
          nodes: nodes,
        ),
      ),
    );
    if (pg != null) {
      widget.profile.proxyGroups[name]?.proxies = pg;
      if (mounted) {
        setState(() {});
      }
    }
  }
}
