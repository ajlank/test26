import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// A row widget with icon and label on left, and dropdown-style selector on right.
///
/// Used for navigation selections like Start Surah, End Surah, Select Reciter.
/// Matches Quran-Majeed design pattern.
class RowWithDropdownWidget extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const RowWithDropdownWidget({
    super.key,
    required this.iconPath,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor colors = context.colors;
    final TextTheme textTheme = context.textTheme;

    return Padding(
      padding: paddingH12V12,
      child: Row(
        children: [
          // Left side: Icon + Label (like MenuListItem)
          Expanded(
            child: Row(
              children: [
                SvgImage(
                  iconPath,
                  width: twentyOnePx,
                  height: twentyOnePx,
                  color: colors.primaryColor,
                ),
                gapW16,
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colors.titleColor,
                      fontSize: context.titleMediumFontSize,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right side: Dropdown-style container
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(twentySevenPx),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: sixPx,
              ),
              width: MediaQuery.of(context).size.width * 0.42,
              height: MediaQuery.of(context).size.width * 0.08,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(twentySevenPx),
                color: colors.primaryColor.withValues(alpha: 0.15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      subtitle.length > 15
                          ? '${subtitle.substring(0, 15)}...'
                          : subtitle,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        overflow: TextOverflow.ellipsis,
                        color: colors.subTitleColor,
                        fontSize: context.titleMediumFontSize,
                      ),
                    ),
                  ),
                  SvgImage(
                    SvgPath.icArrowDown,
                    width: seventeenPx,
                    color: colors.primaryColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
