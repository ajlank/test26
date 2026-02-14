import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

import 'selection_option.dart';

/// A card widget for displaying a selectable option with radio button indicator.
class SelectionCard<T> extends StatelessWidget {
  const SelectionCard({
    super.key,
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final SelectionOption<T> option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: twelvePx),
        padding: padding16,
        decoration: BoxDecoration(
          color: themeColor.cardBgColor,
          borderRadius: radius12,
          border: Border.all(
            color: isSelected
                ? themeColor.primaryColor
                : themeColor.borderColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              option.title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
            if (option.subtitle != null) ...[
              gapH4,
              Text(
                option.subtitle!,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: context.bodySmallFontSize,
                  color: themeColor.subTitleColor,
                ),
              ),
            ],
            if (option.description != null) ...[
              gapH12,
              Container(
                padding: padding12,
                decoration: BoxDecoration(
                  color: themeColor.primaryColor10,
                  borderRadius: radius8,
                ),
                child: Text(
                  option.description!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: context.bodySmallFontSize,
                    color: themeColor.subTitleColor,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
