import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Reusable menu list item for bottom sheets.
///
/// Displays an SVG icon and text label in a row, with tap feedback.
/// Used in bottom sheets to show action options.
class MenuListItem extends StatelessWidget {
  /// SVG icon path to display on the left.
  final String iconPath;

  /// Text label to display.
  final String label;

  /// Callback when the item is tapped.
  final VoidCallback? onTap;

  /// Optional custom icon color. Defaults to theme primary color.
  final Color? iconColor;

  /// Optional custom text color. Defaults to theme text primary color.
  final Color? textColor;

  const MenuListItem({
    super.key,
    required this.iconPath,
    required this.label,
    this.onTap,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    // Cache theme lookups at entry
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    // Resolve colors with fallback to theme
    final Color resolvedIconColor = iconColor ?? themeColor.primaryColor;
    final Color resolvedTextColor = textColor ?? themeColor.textPrimaryColor;

    return InkWell(
      onTap: onTap,
      borderRadius: radius12,
      child: Padding(
        padding: paddingV14,
        child: Row(
          children: [
            gapW10,
            SvgImage(
              iconPath,
              width: twentyTwoPx,
              height: twentyTwoPx,
              color: resolvedIconColor,
            ),
            gapW16,
            Expanded(
              child: Text(
                label,
                style: textTheme.bodyLarge?.copyWith(
                  color: resolvedTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            gapW10,
          ],
        ),
      ),
    );
  }
}
