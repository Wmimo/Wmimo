import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:wmimo/app/local_services/vpn_service.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/app/modules/profile_patch_manager.dart';
import 'package:wmimo/app/runtime/return_result.dart';
import 'package:wmimo/app/utils/path_utils.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/dialog_utils.dart';
import 'package:wmimo/screens/file_view_screen.dart';
import 'package:wmimo/screens/profile_patch_settings_edit_screen.dart';
import 'package:wmimo/screens/theme_define.dart';
import 'package:wmimo/screens/widgets/sheet.dart';

Future<void> _reloadCoreSafely() async {
  try {
    if (await VPNService.getStarted()) {
      await VPNService.reload(const Duration(seconds: 5), smooth: true);
    }
  } catch (_) {}
}

/// Opens the patch/script viewer & editor with validation, atomic save,
/// automatic core reload, and dry-run testing for JS scripts.
Future<void> openPatchEditor(
  BuildContext context,
  ProfilePatchSetting setting,
) async {
  final tcontext = Translations.of(context);
  final filePath = await ProfilePatchManager.getProfilePatchPath(setting.id);
  if (filePath.isEmpty || !await File(filePath).exists()) {
    return;
  }
  final content = await File(filePath).readAsString();
  if (!context.mounted) return;
  final isRemote = setting.isRemote();
  final isJs = setting.type == ProfilePatchFileType.js;

  await Navigator.push(
    context,
    MaterialPageRoute(
      settings: FileViewScreen.routSettings(),
      builder: (context) => FileViewScreen(
        title: setting.getShowName(context),
        content: content,
        onSave: isRemote
            ? null
            : (BuildContext editContext, String editedContent) async {
                final validationErr = ProfilePatchManager.validatePatchContent(
                  setting.type,
                  editedContent,
                );
                if (validationErr != null) {
                  if (!editContext.mounted) return;
                  await DialogUtils.showAlertDialog(
                    editContext,
                    validationErr,
                    showCopy: true,
                    showFAQ: false,
                    withVersion: false,
                  );
                  return;
                }
                final tmpPath = "$filePath.tmp";
                await File(tmpPath).writeAsString(editedContent, flush: true);
                try {
                  await File(tmpPath).rename(filePath);
                } catch (_) {
                  await File(filePath)
                      .writeAsString(editedContent, flush: true);
                  try {
                    await File(tmpPath).delete();
                  } catch (_) {}
                }
                if (ProfilePatchManager.getCurrent().id == setting.id ||
                    ProfilePatchManager.isGlobalScriptEnabled(setting.id)) {
                  unawaited(_reloadCoreSafely());
                }
                if (!editContext.mounted) return;
                ScaffoldMessenger.of(editContext).hideCurrentSnackBar();
                ScaffoldMessenger.of(editContext).showSnackBar(
                  SnackBar(
                    content: Text(tcontext.meta.save),
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
        onTest: isJs ? runScriptTestDialog : null,
        testTooltip: tcontext.script.dryRun,
      ),
    ),
  );
}

/// Runs a JS script against the active subscription (or sample config) and
/// presents the output YAML preview (with elapsed time) or error dialog.
Future<void> runScriptTestDialog(
  BuildContext context,
  String scriptContent,
) async {
  String? corePath;
  String profileName = 'Sample';
  try {
    final currentProfile = ProfileManager.getCurrent();
    if (currentProfile != null && currentProfile.id.isNotEmpty) {
      final candidate = path.join(
        await PathUtils.profilesDir(),
        currentProfile.id,
      );
      if (await File(candidate).exists()) {
        corePath = candidate;
        profileName = currentProfile.remark;
      }
    }
  } catch (_) {}

  if (!context.mounted) return;
  bool loadingClosed = false;
  showDialog<void>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: false,
    builder: (ctx) => const PopScope(
      canPop: false,
      child: Center(child: CircularProgressIndicator()),
    ),
  ).whenComplete(() {
    loadingClosed = true;
  });

  final sw = Stopwatch()..start();
  late ReturnResult<String> result;
  try {
    result = await ProfilePatchManager.testScriptContent(
      scriptContent,
      corePath: corePath,
      profileName: profileName,
    );
  } catch (e) {
    result = ReturnResult(error: ReturnResultError(e.toString()));
  } finally {
    sw.stop();
    if (!loadingClosed && context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
  if (!context.mounted) return;

  final tcontext = Translations.of(context);
  final isError = result.error != null;
  final title = isError
      ? tcontext.script.dryRunFailed
      : tcontext.script.dryRunSuccess(
          profile: profileName,
          ms: sw.elapsedMilliseconds.toString(),
        );
  final bodyText = isError ? result.error!.message : (result.data ?? '');
  final previewText = bodyText.length > 12000
      ? '${bodyText.substring(0, 12000)}\n\n${tcontext.script.truncated(total: bodyText.length.toString())}'
      : bodyText;

  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          Icon(
            isError ? Icons.error_outline_rounded : Icons.check_circle_rounded,
            color: isError ? Colors.redAccent : ThemeDefine.kColorGreenBright,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 380),
          child: SingleChildScrollView(
            child: SelectableText(
              previewText,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Clipboard.setData(ClipboardData(text: bodyText));
            Navigator.of(ctx).pop();
          },
          child: Text(tcontext.meta.copy),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(tcontext.meta.close),
        ),
      ],
    ),
  );
}

class ProfilesPatchBoardItem extends StatelessWidget {
  const ProfilesPatchBoardItem({
    super.key,
    required this.setting,
    required this.selected,
    required this.showDivider,
    required this.onTap,
    this.globalScriptEnabled = false,
    this.globalScriptOrder,
    this.onToggleGlobalScript,
    this.onTapMore,
  });

  final ProfilePatchSetting setting;
  final bool selected;
  final bool showDivider;
  final VoidCallback onTap;
  final bool globalScriptEnabled;
  final int? globalScriptOrder;
  final VoidCallback? onToggleGlobalScript;
  final VoidCallback? onTapMore;

  Widget _buildPill(
    String label,
    Color color, {
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.2 : 0.12),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    String updateInterval = "";

    if (setting.isRemote() && setting.update != null) {
      final interval = DateTime.now().difference(setting.update!);
      if (interval.inDays > 0) {
        updateInterval = "> ${interval.inDays} d";
      } else if (interval.inHours > 0) {
        updateInterval = "> ${interval.inHours} h";
      } else {
        updateInterval = "< 1 h";
      }
    }

    final isBuildIn = setting.isBuildIn();
    final isJs = setting.type == ProfilePatchFileType.js;
    final typeColor = isBuildIn
        ? ThemeDefine.kColorBlue
        : (isJs ? const Color(0xFFA855F7) : const Color(0xFF10B981));
    final typeLabel = isBuildIn ? setting.getType() : setting.type.name.toUpperCase();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 11),
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 20,
                  color: selected
                      ? ThemeDefine.kColorBlue
                      : theme.colorScheme.onSurface.withValues(alpha: 0.35),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        setting.getShowName(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: selected ? ThemeDefine.kColorBlue : null,
                          fontSize: 13.5,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          _buildPill(typeLabel, typeColor, isDark: isDark),
                          if (!isBuildIn)
                            _buildPill(
                              setting.getType(),
                              setting.isRemote()
                                  ? ThemeDefine.kColorBlue
                                  : const Color(0xFF64748B),
                              isDark: isDark,
                            ),
                          if (updateInterval.isNotEmpty)
                            Text(
                              updateInterval,
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.5),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isJs && onToggleGlobalScript != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Tooltip(
                      message: globalScriptEnabled
                          ? tcontext.script.overlayOnTip
                          : tcontext.script.overlayOffTip,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: onToggleGlobalScript,
                        child: AnimatedContainer(
                          duration: ThemeDefine.durationMicro,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: globalScriptEnabled
                                ? const Color(0xFFA855F7)
                                    .withValues(alpha: isDark ? 0.25 : 0.14)
                                : theme.colorScheme.onSurface
                                    .withValues(alpha: isDark ? 0.08 : 0.05),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: globalScriptEnabled
                                  ? const Color(0xFFA855F7)
                                      .withValues(alpha: 0.6)
                                  : Colors.transparent,
                              width: 0.8,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.layers_rounded,
                                size: 13,
                                color: globalScriptEnabled
                                    ? const Color(0xFFA855F7)
                                    : theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                globalScriptEnabled && globalScriptOrder != null
                                    ? tcontext.script.overlayOrder(
                                        order: globalScriptOrder.toString(),
                                      )
                                    : tcontext.script.overlay,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: globalScriptEnabled
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: globalScriptEnabled
                                      ? const Color(0xFFA855F7)
                                      : theme.colorScheme.onSurface
                                          .withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                if (onTapMore != null)
                  SizedBox(
                    width: 38,
                    height: 38,
                    child: ProfilePatchManager.updating.contains(setting.id)
                        ? const Center(
                            child: SizedBox(
                              width: 18,
                              height: 18,
                              child: RepaintBoundary(
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          )
                        : IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.more_vert_rounded, size: 20),
                            onPressed: onTapMore,
                          ),
                  ),
              ],
            ),
          ),
        ),
        if (showDivider) const Divider(height: 1, thickness: 0.35),
      ],
    );
  }
}

class ProfilesPatchBoardScreenWidget extends StatefulWidget {
  const ProfilesPatchBoardScreenWidget({super.key, required this.settings});
  final List<ProfilePatchSetting> settings;

  @override
  State<ProfilesPatchBoardScreenWidget> createState() =>
      _ProfilesPatchBoardScreenWidget();
}

class _ProfilesPatchBoardScreenWidget
    extends State<ProfilesPatchBoardScreenWidget> {
  @override
  void dispose() {
    ProfilePatchManager.save();
    super.dispose();
  }

  Future<void> _selectPatch(String id) async {
    final previous = ProfilePatchManager.getCurrent().id;
    ProfilePatchManager.setCurrent(id);
    await ProfilePatchManager.save();
    if (previous != id) {
      unawaited(_reloadCoreIfRunning());
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _reloadCoreIfRunning() async {
    try {
      if (await VPNService.getStarted()) {
        await VPNService.reload(const Duration(seconds: 5), smooth: true);
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final current = ProfilePatchManager.getCurrent();

    final buildinOverwrite = ProfilePatchSetting(
      id: kProfilePatchBuildinOverwrite,
    );
    final buildinNoOverwrite = ProfilePatchSetting(
      id: kProfilePatchBuildinNoOverwrite,
    );

    return Column(
      children: [
        // Hint banner showing YAML + JS script chaining capability
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFA855F7).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: const Color(0xFFA855F7).withValues(alpha: 0.22),
              width: 0.8,
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.javascript_rounded,
                size: 20,
                color: Color(0xFFA855F7),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  tcontext.script.bannerTip,
                  style: const TextStyle(fontSize: 11.5, height: 1.35),
                ),
              ),
            ],
          ),
        ),
        // Built-in modes (non-draggable)
        Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ProfilesPatchBoardItem(
                  setting: buildinOverwrite,
                  selected: current.id == buildinOverwrite.id,
                  showDivider: true,
                  onTap: () => _selectPatch(buildinOverwrite.id),
                ),
                ProfilesPatchBoardItem(
                  setting: buildinNoOverwrite,
                  selected: current.id == buildinNoOverwrite.id,
                  showDivider: false,
                  onTap: () => _selectPatch(buildinNoOverwrite.id),
                ),
              ],
            ),
          ),
        ),
        if (widget.settings.isNotEmpty) ...[
          const SizedBox(height: 12),
          Expanded(
            child: Card(
              elevation: 0,
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Scrollbar(
                  child: ReorderableListView.builder(
                    itemCount: widget.settings.length,
                    onReorderItem: (int oldIndex, int newIndex) {
                      ProfilePatchManager.reorder(oldIndex, newIndex);
                      ProfilePatchManager.save();
                      if (ProfilePatchManager.getEnabledGlobalScriptIds()
                          .length >
                          1) {
                        unawaited(_reloadCoreSafely());
                      }
                      setState(() {});
                    },
                    itemBuilder: (context, index) {
                      final setting = widget.settings[index];
                      final enabledIds =
                          ProfilePatchManager.getEnabledGlobalScriptIds();
                      final orderIndex =
                          setting.type == ProfilePatchFileType.js
                          ? enabledIds.indexOf(setting.id)
                          : -1;
                      final isGlobalEnabled = orderIndex >= 0;
                      return SizedBox(
                        key: ValueKey(setting.id),
                        child: ProfilesPatchBoardItem(
                          setting: setting,
                          selected: current.id == setting.id,
                          showDivider: index != widget.settings.length - 1,
                          globalScriptEnabled: isGlobalEnabled,
                          globalScriptOrder:
                              isGlobalEnabled && enabledIds.length > 1
                              ? orderIndex + 1
                              : null,
                          onToggleGlobalScript:
                              setting.type == ProfilePatchFileType.js
                              ? () async {
                                  await ProfilePatchManager
                                      .setGlobalScriptEnabled(
                                        setting.id,
                                        !isGlobalEnabled,
                                      );
                                  unawaited(_reloadCoreIfRunning());
                                  if (mounted) setState(() {});
                                }
                              : null,
                          onTap: () => _selectPatch(setting.id),
                          onTapMore: () => showMore(setting),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  void showMore(ProfilePatchSetting setting) {
    final tcontext = Translations.of(context);

    final widgets = <Widget>[
      ListTile(
        leading: Icon(
          setting.isRemote() ? Icons.visibility_outlined : Icons.edit_note_rounded,
          size: 20,
        ),
        title: Text(
          setting.isRemote() ? tcontext.meta.view : tcontext.meta.edit,
        ),
        onTap: () async {
          Navigator.of(context).pop();
          if (!mounted) return;
          await openPatchEditor(context, setting);
        },
      ),
      if (setting.type == ProfilePatchFileType.js)
        ListTile(
          leading: const Icon(
            Icons.play_arrow_rounded,
            size: 20,
            color: Color(0xFFA855F7),
          ),
          title: Text(tcontext.script.dryRun),
          onTap: () async {
            Navigator.of(context).pop();
            final filePath = await ProfilePatchManager.getProfilePatchPath(
              setting.id,
            );
            if (filePath.isEmpty || !await File(filePath).exists()) return;
            final content = await File(filePath).readAsString();
            if (!mounted) return;
            await runScriptTestDialog(context, content);
          },
        ),
      if (setting.isRemote())
        ListTile(
          leading: const Icon(Icons.sync_rounded, size: 20),
          title: Text(tcontext.meta.update),
          onTap: () async {
            Navigator.of(context).pop();
            ReturnResultError? err = await ProfilePatchManager.update(
              setting.id,
            );
            if (err != null) {
              if (!mounted) return;
              DialogUtils.showAlertDialog(
                context,
                err.message,
                showCopy: true,
                showFAQ: true,
                withVersion: true,
              );
            } else if (ProfilePatchManager.getCurrent().id == setting.id ||
                ProfilePatchManager.isGlobalScriptEnabled(setting.id)) {
              unawaited(_reloadCoreIfRunning());
            }
          },
        ),
      if (setting.isRemote())
        ListTile(
          leading: const Icon(Icons.link_rounded, size: 20),
          title: Text(tcontext.meta.copyUrl),
          onTap: () async {
            Navigator.of(context).pop();
            try {
              await Clipboard.setData(ClipboardData(text: setting.url));
              if (!mounted) return;
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(tcontext.meta.copySuccess),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            } catch (_) {}
          },
        ),
      ListTile(
        leading: const Icon(Icons.tune_rounded, size: 20),
        title: Text(tcontext.meta.profileEdit),
        onTap: () async {
          Navigator.of(context).pop();
          await Navigator.push(
            context,
            MaterialPageRoute(
              settings: ProfilesPatchSettingsEditScreen.routSettings(),
              builder: (context) =>
                  ProfilesPatchSettingsEditScreen(profileid: setting.id),
            ),
          );
          if (!mounted) return;
          setState(() {});
        },
      ),
      ListTile(
        leading: const Icon(
          Icons.delete_outline_rounded,
          size: 20,
          color: Colors.redAccent,
        ),
        title: Text(
          tcontext.meta.remove,
          style: const TextStyle(color: Colors.redAccent),
        ),
        onTap: () async {
          Navigator.of(context).pop();
          final confirmed = await DialogUtils.showConfirmDialog(
            context,
            "${tcontext.meta.remove}: ${setting.getShowName(context)}",
          );
          if (confirmed != true || !mounted) return;
          final wasActive =
              ProfilePatchManager.getCurrent().id == setting.id ||
              ProfilePatchManager.isGlobalScriptEnabled(setting.id);
          await ProfilePatchManager.remove(setting.id);
          if (wasActive) {
            unawaited(_reloadCoreIfRunning());
          }
        },
      ),
    ];

    showSheet(
      context: context,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < widgets.length; i++) ...[
                if (i > 0) const Divider(height: 1, thickness: 0.35),
                widgets[i],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
