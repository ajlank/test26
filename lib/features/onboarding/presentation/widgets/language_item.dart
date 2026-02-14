import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// A widget representing a language selection item.
///
/// Features:
/// - Displays language name in native script
/// - Shows radio/check indicator when selected
/// - Tap to select functionality
/// - Highlighted state when selected
class LanguageItem extends StatelessWidget {
  /// The language name displayed in native script.
  final String languageName;

  /// Optional subtitle for additional language info.
  final String? subtitle;

  /// Whether this language is currently selected.
  final bool isSelected;

  /// Callback triggered when the item is tapped.
  final VoidCallback onTap;

  const LanguageItem({
    super.key,
    required this.languageName,
    this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor colors = context.colors;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius12,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: paddingH12V12,
          decoration: BoxDecoration(
            color: isSelected
                ? colors.primaryColor.withValues(alpha: 0.1)
                : colors.cardBgColor,
            borderRadius: radius12,
            border: Border.all(
              color: isSelected
                  ? colors.primaryColor
                  : colors.borderColor.withValues(alpha: 0.3),
              width: isSelected ? twoPx : onePx,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      languageName,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: isSelected
                            ? colors.primaryColor
                            : colors.titleColor,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                    if (subtitle != null) ...[
                      gapH4,
                      Text(
                        subtitle!,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: colors.subTitleColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              gapW12,
              _buildSelectionIndicator(colors),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionIndicator(AppThemeColor colors) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: twentyFourPx,
      height: twentyFourPx,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? colors.primaryColor : Colors.transparent,
        border: Border.all(
          color: isSelected
              ? colors.primaryColor
              : colors.borderColor.withValues(alpha: 0.5),
          width: isSelected ? 0 : twoPx,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, size: sixteenPx, color: colors.buttonTextColor)
          : null,
    );
  }
}
