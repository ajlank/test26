import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A reusable selection box widget for settings pages.
///
/// Displays an optional title above a tappable container that shows
/// the currently selected value with a forward arrow icon.
///
/// Example usage:
/// ```dart
/// SelectionBox(
///   title: 'App Language',
///   value: 'English',
///   onTap: () => Navigator.push(...),
/// )
/// ```
class SelectionBox extends StatelessWidget {
  const SelectionBox({
    super.key,
    this.title,
    required this.value,
    required this.onTap,
    this.isEnabled = true,
  });

  /// Optional title displayed above the selection box.
  final String? title;

  /// The currently selected value to display in the box.
  final String value;

  /// Callback when the selection box is tapped.
  final VoidCallback onTap;

  /// Whether the selection box is enabled.
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: textTheme.bodyMedium?.copyWith(
              fontSize: 13.6,
              fontWeight: FontWeight.w600,
              color: themeColor.titleColor,
            ),
          ),
          gapH20,
        ],
        GestureDetector(
          onTap: isEnabled ? onTap : null,
          child: AnimatedOpacity(
            opacity: isEnabled ? 1.0 : 0.5,
            duration: const Duration(milliseconds: 200),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: twelvePx,
              ),
              decoration: BoxDecoration(
                color: themeColor.primaryColor.withValues(alpha: 0.08),
                borderRadius: radius8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: themeColor.textPrimaryColor,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: sixteenPx,
                    color: themeColor.textSecondaryColor,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
