import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/theme_define.dart';

class ProfilesReorderSheet extends StatefulWidget {
  final bool isDialog;
  final VoidCallback? onChanged;

  const ProfilesReorderSheet({
    super.key,
    this.isDialog = false,
    this.onChanged,
  });

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onChanged,
  }) {
    HapticFeedback.selectionClick();
    final isDesktop = Platform.isWindows || Platform.isMacOS || Platform.isLinux;
    if (isDesktop) {
      return showDialog<void>(
        context: context,
        barrierDismissible: true,
        routeSettings: const RouteSettings(name: "ProfilesReorderDialog"),
        builder: (dialogCtx) => ProfilesReorderSheet(
          isDialog: true,
          onChanged: onChanged,
        ),
      );
    }
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      routeSettings: const RouteSettings(name: "ProfilesReorderSheet"),
      builder: (sheetCtx) => ProfilesReorderSheet(
        isDialog: false,
        onChanged: onChanged,
      ),
    );
  }

  @override
  State<ProfilesReorderSheet> createState() => _ProfilesReorderSheetState();
}

class _ProfilesReorderSheetState extends State<ProfilesReorderSheet> {
  void _onReorder(int oldIndex, int newIndex) {
    HapticFeedback.lightImpact();
    ProfileManager.reorder(oldIndex, newIndex);
    unawaited(ProfileManager.save());
    widget.onChanged?.call();
    setState(() {});
  }

  void _pinToTop(int index) {
    if (index <= 0) return;
    HapticFeedback.lightImpact();
    ProfileManager.reorder(index, 0);
    unawaited(ProfileManager.save());
    widget.onChanged?.call();
    setState(() {});
  }

  IconData _profileIcon(ProfileSetting profile) {
    if (profile.isMerged()) {
      return Icons.layers_outlined;
    }
    if (profile.isRemote()) {
      return Icons.cloud_outlined;
    }
    return Icons.description_outlined;
  }

  String _profileSubtitle(BuildContext context, ProfileSetting profile) {
    final tcontext = Translations.of(context);
    if (profile.isMerged()) {
      return "${tcontext.meta.mergeProfilesBadge} (${profile.mergedSourceIds.length})";
    }
    if (profile.isRemote()) {
      try {
        final host = Uri.parse(profile.url).host;
        if (host.isNotEmpty) return host;
      } catch (_) {}
      return tcontext.meta.remoteSubscription;
    }
    return tcontext.meta.localProfile;
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardBg = isDark ? ThemeDefine.kColorDarkCard : Colors.white;
    final profiles = ProfileManager.getProfiles();
    final currentId = ProfileManager.getCurrent()?.id ?? "";

    final content = Column(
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
        _buildHeader(context, isDark, theme, tcontext, profiles.length),
        const Divider(height: 1, thickness: 0.8),
        Flexible(
          child: profiles.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
                  child: Text(
                    tcontext.meta.noFilterResults,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                    ),
                  ),
                )
              : ReorderableListView.builder(
                  shrinkWrap: true,
                  buildDefaultDragHandles: false,
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                  itemCount: profiles.length,
                  onReorder: _onReorder,
                  proxyDecorator: (child, index, animation) {
                    return AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return Material(
                          color: Colors.transparent,
                          elevation: 8,
                          shadowColor: Colors.black.withValues(alpha: isDark ? 0.45 : 0.18),
                          borderRadius: BorderRadius.circular(14),
                          child: child,
                        );
                      },
                      child: child,
                    );
                  },
                  itemBuilder: (context, index) {
                    final profile = profiles[index];
                    final isCurrent = profile.id == currentId;
                    return _buildProfileTile(
                      key: ValueKey('reorder_profile_${profile.id}'),
                      context: context,
                      index: index,
                      profile: profile,
                      isCurrent: isCurrent,
                      isDark: isDark,
                      theme: theme,
                      tcontext: tcontext,
                    );
                  },
                ),
        ),
      ],
    );

    if (widget.isDialog) {
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Container(
          width: 460,
          constraints: BoxConstraints(
            maxWidth: 460,
            maxHeight: MediaQuery.of(context).size.height * 0.82,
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
          child: content,
        ),
      );
    }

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
                maxHeight: MediaQuery.of(context).size.height * 0.82,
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
                child: content,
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
    int count,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: ThemeDefine.kColorBlue.withValues(alpha: isDark ? 0.2 : 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.swap_vert_rounded,
              size: 20,
              color: ThemeDefine.kColorBlue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        tcontext.meta.sortProfiles,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: ThemeDefine.kColorBlue.withValues(alpha: isDark ? 0.2 : 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: ThemeDefine.kColorBlue,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  tcontext.meta.sortProfilesTips,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTile({
    required Key key,
    required BuildContext context,
    required int index,
    required ProfileSetting profile,
    required bool isCurrent,
    required bool isDark,
    required ThemeData theme,
    required Translations tcontext,
  }) {
    final innerBg = isCurrent
        ? ThemeDefine.kColorBlue.withValues(alpha: isDark ? 0.16 : 0.08)
        : (isDark ? ThemeDefine.kColorDarkInner : const Color(0xFFF8FAFC));
    final borderColor = isCurrent
        ? ThemeDefine.kColorBlue.withValues(alpha: 0.45)
        : theme.dividerColor.withValues(alpha: isDark ? 0.25 : 0.18);

    return Container(
      key: key,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: innerBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: isCurrent ? 1.0 : 0.8),
      ),
      child: ReorderableDelayedDragStartListener(
        index: index,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
          child: Row(
            children: [
              // Rank badge
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isCurrent
                      ? ThemeDefine.kColorBlue.withValues(alpha: 0.18)
                      : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.06),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: isCurrent
                        ? ThemeDefine.kColorBlue
                        : theme.colorScheme.onSurface.withValues(alpha: 0.65),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Profile type icon
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isCurrent
                      ? ThemeDefine.kColorBlue.withValues(alpha: isDark ? 0.22 : 0.14)
                      : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.07 : 0.05),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  _profileIcon(profile),
                  size: 17,
                  color: isCurrent
                      ? ThemeDefine.kColorBlue
                      : theme.colorScheme.onSurface.withValues(alpha: 0.65),
                ),
              ),
              const SizedBox(width: 10),
              // Name & subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profile.getShowName(),
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: isCurrent
                                  ? ThemeDefine.kColorBlue
                                  : theme.colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isCurrent) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              tcontext.meta.inUse,
                              style: const TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.green,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _profileSubtitle(context, profile),
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (index > 0)
                Tooltip(
                  message: tcontext.meta.pinToTop,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => _pinToTop(index),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(
                        Icons.vertical_align_top_rounded,
                        size: 17,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
              ReorderableDragStartListener(
                index: index,
                child: MouseRegion(
                  cursor: SystemMouseCursors.grab,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    child: Icon(
                      Icons.drag_handle_rounded,
                      size: 20,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
