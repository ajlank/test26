import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Bottom bar for Create Task screen with action buttons
class CreateTaskBottomBar extends StatelessWidget {
  const CreateTaskBottomBar({
    super.key,
    this.onCreateTap,
    required this.selectedColor,
    this.onColorSelected,
  });

  final VoidCallback? onCreateTap;
  final Color selectedColor;
  final void Function(Color)? onColorSelected;

  static const List<Color> availableColors = [
    AppColor.taskCardOrange,
    AppColor.taskCardGreen,
    AppColor.taskCardPurple,
    AppColor.taskCardYellow,
    AppColor.taskCardRed,
    AppColor.taskCardBlue,
  ];

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: paddingH12V12,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        border: Border(
          top: BorderSide(
            color: themeColor.textSecondaryColor.withValues(alpha: 0.1),
            width: onePx,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.text_fields_outlined,
                color: themeColor.textSecondaryColor,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.format_list_bulleted,
                color: themeColor.textSecondaryColor,
              ),
            ),
            IconButton(
              onPressed: () => showColorPicker(context),
              icon: Icon(Icons.circle, color: selectedColor),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.settings_outlined,
                color: themeColor.textSecondaryColor,
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: onCreateTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor.primaryButtonColor,
                foregroundColor: themeColor.backgroundColor,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: radius8),
                padding: paddingH12V12,
              ),
              child: Text(
                'Create Task',
                style: textTheme.labelLarge?.copyWith(
                  fontSize: sixteenPx,
                  fontWeight: FontWeight.w600,
                  color: AppColor.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Show color picker bottom sheet
  void showColorPicker(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          padding: padding20,
          decoration: BoxDecoration(
            color: themeColor.cardBgColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(twentyPx),
              topRight: Radius.circular(twentyPx),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Task Color',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: context.headlineExtraSmallFontSize,
                    fontWeight: FontWeight.w600,
                    color: themeColor.titleColor,
                  ),
                ),
                gapH20,
                Wrap(
                  spacing: sixteenPx,
                  runSpacing: sixteenPx,
                  children: availableColors.map((Color color) {
                    final bool isSelected = color == selectedColor;
                    return GestureDetector(
                      onTap: () {
                        onColorSelected?.call(color);
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: fiftyPx,
                        height: fiftyPx,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(
                                  color: themeColor.primaryColor,
                                  width: threePx,
                                )
                              : null,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: AppColor.white,
                                size: twentyFourPx,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                gapH20,
              ],
            ),
          ),
        );
      },
    );
  }
}
