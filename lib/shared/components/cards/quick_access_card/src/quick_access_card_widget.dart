import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/buttons/ontap_widget.dart';

class QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final Color? titleColor;
  final double borderRadius;
  final double width;
  final double height;
  final double iconSize;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry iconPadding;
  final TextStyle? titleStyle;

  const QuickAccessCard({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.iconColor,
    this.titleColor,
    this.borderRadius = twelvePx,
    this.width = 135.0,
    this.height = 96.0,
    this.iconSize = 26.0,
    this.padding = padding12,
    this.iconPadding = padding8,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeColor = context.colors;

    // Use theme colors as defaults
    final resolvedBackgroundColor = backgroundColor ?? themeColor.cardBgColor;
    final resolvedIconBackgroundColor =
        iconBackgroundColor ?? themeColor.primaryColor10;
    final resolvedIconColor = iconColor ?? themeColor.primaryColor;
    final resolvedTitleColor = titleColor ?? themeColor.titleColor;

    return OnTapWidget(
      onTap: onTap,
      borderRadius: borderRadius,
      enableRipple: true,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          color: resolvedBackgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: iconPadding,
              decoration: BoxDecoration(
                color: resolvedIconBackgroundColor,
                borderRadius: radius8,
              ),
              child: Icon(icon, size: iconSize, color: resolvedIconColor),
            ),
            gapH8,
            Expanded(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  title,
                  style:
                      titleStyle ??
                      theme.textTheme.bodyMedium?.copyWith(
                        fontSize: context.titleMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: resolvedTitleColor,
                        height: 1.2,
                      ),
                  softWrap: true,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
