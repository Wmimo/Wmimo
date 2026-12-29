import 'package:flutter/material.dart';
import 'package:wmimo/screens/theme_define.dart';

/// Lightweight pulsing list skeleton placeholder that honors
/// [ThemeDefine.enableAnimations] without using heavy shader passes.
class SkeletonListPlaceholder extends StatefulWidget {
  final int itemCount;
  final double itemHeight;
  final EdgeInsetsGeometry padding;

  const SkeletonListPlaceholder({
    super.key,
    this.itemCount = 6,
    this.itemHeight = 56,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  });

  @override
  State<SkeletonListPlaceholder> createState() =>
      _SkeletonListPlaceholderState();
}

class _SkeletonListPlaceholderState extends State<SkeletonListPlaceholder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    if (ThemeDefine.enableAnimations) {
      _controller.repeat(reverse: true);
    } else {
      _controller.value = 0.5;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.black.withValues(alpha: 0.05);
    final pulseColor = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.black.withValues(alpha: 0.10);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final color = Color.lerp(baseColor, pulseColor, _controller.value)!;
        return ListView.separated(
          padding: widget.padding,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, _) => Container(
            height: widget.itemHeight,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(ThemeDefine.kRadiusMedium),
            ),
          ),
        );
      },
    );
  }
}
