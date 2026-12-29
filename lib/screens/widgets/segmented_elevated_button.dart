// ignore_for_file: must_be_immutable

import 'package:wmimo/screens/theme_define.dart';
import 'package:flutter/material.dart';

class SegemntedElevatedButtonItem {
  SegemntedElevatedButtonItem({required this.value, required this.text});
  final int value;
  final String text;
}

class SegmentedElevatedButton extends StatefulWidget {
  SegmentedElevatedButton({
    super.key,
    required this.segments,
    required this.selected,
    this.padding,
    this.background,
    this.buttonStyle,
    this.onPressed,
  });

  final List<SegemntedElevatedButtonItem> segments;
  int selected;
  final EdgeInsetsGeometry? padding;
  final Color? background;
  final ButtonStyle? buttonStyle;
  final Function(int value)? onPressed;

  @override
  State<SegmentedElevatedButton> createState() => _SegmentedElevatedButtonState();
}

class _SegmentedElevatedButtonState extends State<SegmentedElevatedButton> {
  @override
  void didUpdateWidget(covariant SegmentedElevatedButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: widget.background ??
            (isDark
                ? ThemeDefine.kColorDarkInner
                : const Color(0xFFF1F5F9)),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.5),
          width: 0.8,
        ),
      ),
      padding: const EdgeInsets.all(3),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final count = widget.segments.length;
          if (count == 0) return const SizedBox.shrink();
          final clampedIndex = widget.selected.clamp(0, count - 1);
          final alignX = count == 1 ? 0.0 : -1.0 + (2.0 * clampedIndex) / (count - 1);
          return Stack(
            children: [
              // Sliding active pill indicator
              AnimatedAlign(
                alignment: Alignment(alignX, 0),
                duration: ThemeDefine.durationState,
                curve: ThemeDefine.kCurveEmphasized,
                child: FractionallySizedBox(
                  widthFactor: 1.0 / count,
                  heightFactor: 1.0,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: isDark
                          ? ThemeDefine.kColorDarkElevated
                          : Colors.white,
                      borderRadius: BorderRadius.circular(9),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.25 : 0.06,
                          ),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                children: List.generate(count, (index) {
                  final isSelected = clampedIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() {
                          widget.selected = index;
                        });
                        widget.onPressed?.call(index);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: widget.padding ??
                              const EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 4,
                              ),
                          child: AnimatedDefaultTextStyle(
                            duration: ThemeDefine.durationMicro,
                            curve: ThemeDefine.kCurveStandard,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.2,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: isSelected
                                  ? ThemeDefine.kColorBlue
                                  : theme.colorScheme.onSurface
                                      .withValues(alpha: 0.65),
                            ),
                            child: Text(
                              widget.segments[index].text,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}
