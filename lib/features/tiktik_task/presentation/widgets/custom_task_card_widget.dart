import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tiktik_task/presentation/presenter/tiktik_task_home_ui_state.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Task card widget with sophisticated checkbox design and grid/list view support
///
/// Features:
/// - Asymmetric checkbox with custom rounded corners positioned at top-right
/// - Grid/List layout adaptability (Column vs Row for info section)
/// - Strikethrough support for completed tasks
/// - Theme-aware colors (light/dark mode)
/// - Semi-transparent info section background
class CustomTaskCard extends StatelessWidget {
  final String headingText;
  final String? bodyText;
  final bool isCompleted;
  final bool isStrikethrough;
  final Color? cardColor;
  final String? dateText;
  final String? timeText;
  final VoidCallback? onTap;
  final VoidCallback? onToggle;
  final TaskViewMode viewMode;

  const CustomTaskCard({
    super.key,
    required this.headingText,
    this.bodyText,
    this.isCompleted = false,
    this.isStrikethrough = false,
    this.cardColor,
    this.dateText,
    this.timeText,
    this.onTap,
    this.onToggle,
    this.viewMode = TaskViewMode.grid,
  });

  @override
  Widget build(BuildContext context) {
    // Step 1: Cache theme lookups
    final ThemeData theme = Theme.of(context);
    final AppThemeColor contextColor = context.colors;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // Step 2: Define constants
    const double checkboxSize = 32.0;
    const double checkIconSize = 18.0;
    const double borderWidth = 1.5;
    final BorderRadius defaultBorderRadius = radius10;

    // Step 3: Calculate text colors & decoration
    final Color textColor = isStrikethrough
        ? (isDark ? AppColor.grey600 : AppColor.textSecondaryColorLight)
        : (isDark ? AppColor.white : AppColor.textPrimaryColorLight);

    final TextDecoration textDecoration = isStrikethrough
        ? TextDecoration.lineThrough
        : TextDecoration.none;

    // Step 4: Build text styles
    final TextStyle? resolvedHeadingStyle = theme.textTheme.bodyMedium
        ?.copyWith(
          fontSize: eighteenPx,
          fontWeight: FontWeight.w600,
          color: textColor,
          decoration: textDecoration,
          decorationColor: textColor,
          decorationThickness: 2.0,
        );

    final TextStyle? resolvedBodyStyle = theme.textTheme.bodySmall?.copyWith(
      fontSize: fourteenPx,
      color: isStrikethrough
          ? textColor
          : (isDark ? AppColor.grey300 : AppColor.textSecondaryColorLight),
      decoration: textDecoration,
      decorationColor: textColor,
      decorationThickness: 2.0,
    );

    final TextStyle? resolvedInfoTextStyle = theme.textTheme.bodySmall
        ?.copyWith(
          fontSize: twelvePx,
          color: isDark
              ? AppColor.grey300.withValues(alpha: 0.8)
              : AppColor.textSecondaryColorLight.withValues(alpha: 0.8),
        );

    // Step 5: Calculate colors
    final Color infoSectionBgColor = isDark
        ? AppColor.taskCardInfoBgDark
        : AppColor.taskCardInfoBgLight;

    final Color checkboxBgColor = isCompleted
        ? AppColor.primaryColorDark100
        : (isDark ? AppColor.black54 : AppColor.white);

    final Color checkboxBorderColor = isCompleted
        ? AppColor.white
        : (isDark
              ? contextColor.borderColor.withValues(alpha: 0.5)
              : AppColor.grey300);

    // Step 6: Build checkbox icon
    final Widget checkIcon = isCompleted
        ? const Icon(Icons.check, color: AppColor.white, size: checkIconSize)
        : const Icon(Icons.check, color: AppColor.grey300, size: checkIconSize);

    // Step 7: Calculate margins
    final EdgeInsets cardMargin = viewMode == TaskViewMode.list
        ? paddingH8V4
        : padding8;

    const EdgeInsets cardPadding = EdgeInsets.all(12);

    // Step 8: Build date/time rows
    final Widget dateRow = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgImage(
          SvgPath.icCalendar2,
          width: fourteenPx,
          height: fourteenPx,
          color: resolvedInfoTextStyle?.color,
        ),
        gapW8,
        Text(dateText!, style: resolvedInfoTextStyle),
      ],
    );

    final Widget timeRow = Row(
      children: [
        SvgImage(
          SvgPath.icClock2,
          width: fourteenPx,
          height: fourteenPx,
          color: resolvedInfoTextStyle?.color,
        ),
        gapW8,
        Text(timeText!, style: resolvedInfoTextStyle),
      ],
    );

    // Step 9: Build info section content (Column for grid, Row for list)
    final Widget infoSectionContent;

    if (viewMode == TaskViewMode.grid) {
      infoSectionContent = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (dateText != null) dateRow,
          if (dateText != null && timeText != null) gapH4,
          if (timeText != null) timeRow,
        ],
      );
    } else {
      infoSectionContent = Row(
        children: [
          if (dateText != null) dateRow,
          if (dateText != null && timeText != null) gapW20,
          if (timeText != null) timeRow,
        ],
      );
    }

    // Step 10: Build body text widget
    final Widget bodyTextWidget = Text(
      bodyText!,
      style: resolvedBodyStyle,
      maxLines: viewMode == TaskViewMode.list ? 2 : 3,
      overflow: TextOverflow.ellipsis,
    );

    // Step 11: Return final widget tree
    return InkWell(
      onTap: onTap,
      borderRadius: defaultBorderRadius,
      child: Container(
        margin: cardMargin,
        decoration: BoxDecoration(
          color: cardColor ?? contextColor.cardBgColor,
          borderRadius: defaultBorderRadius,
        ),
        child: Stack(
          children: [
            // MAIN CONTENT
            Padding(
              padding: cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    headingText,
                    style: resolvedHeadingStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // Body Text (Expanded for grid, Padding for list)
                  if (bodyText != null && bodyText!.isNotEmpty)
                    viewMode == TaskViewMode.grid
                        ? Expanded(child: bodyTextWidget)
                        : Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: bodyTextWidget,
                          ),
                  gapH8,

                  // Info Section
                  if (dateText != null || timeText != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: infoSectionBgColor,
                        borderRadius: radius4,
                      ),
                      child: infoSectionContent,
                    ),
                ],
              ),
            ),

            // CHECKBOX positioned at top-right
            Positioned(
              top: 0,
              right: 0,
              child: InkWell(
                onTap: onToggle,
                child: Container(
                  width: checkboxSize,
                  height: checkboxSize,
                  decoration: BoxDecoration(
                    color: checkboxBgColor,
                    shape: BoxShape.rectangle,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(twentyPx),
                      bottomRight: Radius.circular(twentyPx),
                      bottomLeft: Radius.circular(twentyPx),
                    ),
                    border: Border.all(
                      color: checkboxBorderColor,
                      width: borderWidth,
                    ),
                  ),
                  child: Center(child: checkIcon),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
