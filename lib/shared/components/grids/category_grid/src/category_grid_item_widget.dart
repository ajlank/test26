import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class CategoryGridItemWidget extends StatelessWidget {
  final int index;

  final String svgIconPath;

  final Color? itemColor;

  final VoidCallback? onTap;

  final String title;

  final double borderRadius;

  final double containerSize;

  final TextStyle? titleStyle;

  final EdgeInsets containerPadding;

  final double spacing;

  final double borderWidth;

  final bool showBorder;

  final bool showBackground;

  final double backgroundOpacity;

  final Color? customBackgroundColor;

  final List<BoxShadow>? boxShadow;

  const CategoryGridItemWidget({
    super.key,
    required this.index,
    required this.title,
    required this.svgIconPath,
    this.itemColor,
    this.onTap,
    this.borderRadius = 10.0,
    this.containerSize = 55.0,
    this.titleStyle,
    this.containerPadding = const EdgeInsets.all(2),
    this.spacing = 8.0,
    this.borderWidth = 1.5,
    this.showBorder = true,
    this.showBackground = true,
    this.backgroundOpacity = 0.15,
    this.customBackgroundColor,
    this.boxShadow,
  }) : assert(
         backgroundOpacity >= 0.0 && backgroundOpacity <= 1.0,
         'backgroundOpacity must be between 0.0 and 1.0',
       );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeColor = context.colors;

    // Use theme colors as defaults
    final resolvedItemColor = itemColor ?? themeColor.primaryColor;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: containerSize,
            width: containerSize,
            alignment: Alignment.center,
            padding: containerPadding,
            decoration: BoxDecoration(
              color: showBackground
                  ? (customBackgroundColor ??
                        resolvedItemColor.withValues(alpha: backgroundOpacity))
                  : Colors.transparent,
              border: showBorder
                  ? Border.all(color: resolvedItemColor, width: borderWidth)
                  : null,
              borderRadius: BorderRadius.circular(borderRadius),
              boxShadow: boxShadow,
            ),
            child: SvgPicture.asset(
              svgIconPath,
              colorFilter: ColorFilter.mode(resolvedItemColor, BlendMode.srcIn),
            ),
          ),
          SizedBox(height: spacing),
          Text(
            title,
            textAlign: TextAlign.center,
            style:
                titleStyle ??
                theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
