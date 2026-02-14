import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Animated circular number badge widget
/// Changes appearance when expanded/collapsed
class CircleNumberWidget extends StatelessWidget {
  const CircleNumberWidget({
    super.key,
    required this.number,
    required this.isExpanded,
    this.size = 32,
  });

  final int number;
  final bool isExpanded;
  final double size;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: size * 1.1,
      height: size * 1.1,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isExpanded
            ? themeColor.duaCircleTextColor
            : themeColor.duaCircleBgColor,
        border: Border.all(
          color: isExpanded
              ? themeColor.duaCircleBorderColor
              : themeColor.duaCircleBorderColor,
          width: 1,
        ),
      ),
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          style:
              textTheme.bodyMedium?.copyWith(
                color: isExpanded
                    ? themeColor.buttonTextColor
                    : themeColor.duaCircleTextColor,
                fontSize: size * 0.45,
                fontWeight: FontWeight.w600,
              ) ??
              TextStyle(
                color: isExpanded
                    ? themeColor.buttonTextColor
                    : themeColor.duaCircleTextColor,
                fontSize: size * 0.45,
                fontWeight: FontWeight.w600,
              ),
          child: Text('$number'),
        ),
      ),
    );
  }
}
