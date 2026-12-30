import 'package:wmimo/app/modules/diversion_template_manager.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/proxygroup_templates_add_or_edit_screen.dart';

import 'package:wmimo/screens/theme_config.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/framework.dart';
import 'package:flutter/material.dart';

class ProxyGroupsTemplatesScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routSettings() {
    return RouteSettings(name: "ProxyGroupsTemplatesScreen");
  }

  const ProxyGroupsTemplatesScreen({super.key});

  @override
  State<ProxyGroupsTemplatesScreen> createState() => _ProxyGroupsScreenState();
}

class _ProxyGroupsScreenState
    extends LasyRenderingState<ProxyGroupsTemplatesScreen> {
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
                    InkWell(
                      onTap: () async {
                        onTapAdd();
                      },
                      child: const SizedBox(
                        width: 50,
                        height: 30,
                        child: Icon(Icons.add_outlined, size: 26),
                      ),
                    ),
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
      child: ReorderableListView.builder(
        itemCount: proxyGroups.length,
        onReorderItem: (int oldIndex, int newIndex) {
          DiversionTemplateManager.reorderProxyGroupTemplates(
            oldIndex,
            newIndex,
          );
          DiversionTemplateManager.save();
          setState(() {});
        },
        itemBuilder: (context, i) => createWidget(i, proxyGroups[i]),
      ),
    );
  }

  Widget createWidget(int index, ProxyGroupTemplate current) {
    final theme = Theme.of(context);
    return Container(
      key: ValueKey(current.name),
      margin: const EdgeInsets.only(bottom: 6),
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
            constraints: const BoxConstraints(
              minHeight: ThemeConfig.kListItemHeight2,
            ),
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
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        ProxyGroupTemplate.toClashProtocolTypeString(
                          current.type,
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: Translations.of(context).meta.remove,
                  onPressed: () => onTapDelete(current.name),
                  icon: const Icon(
                    Icons.remove_circle_outline_rounded,
                    size: 22,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onTapAdd() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: ProxyGroupTemplatesAddOrEditScreen.routSettings(),
        builder: (context) => ProxyGroupTemplatesAddOrEditScreen(),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  void onTapDelete(String name) async {
    final tcontext = Translations.of(context);
    final ok = await DialogUtils.showConfirmDialog(
      context,
      "${tcontext.meta.remove}: $name?",
    );
    if (ok != true) return;
    DiversionTemplateManager.removeProxyGroupTemplateByName(name);
    DiversionTemplateManager.save();
    if (!mounted) return;
    setState(() {});
  }

  void onTapEdit(String name) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: ProxyGroupTemplatesAddOrEditScreen.routSettings(),
        builder: (context) => ProxyGroupTemplatesAddOrEditScreen(name: name),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }
}
