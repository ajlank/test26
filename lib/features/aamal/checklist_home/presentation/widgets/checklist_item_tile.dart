import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/aamal/domain/entities/daily_aamal_summary.dart';

/// Individual checklist item tile widget
/// Shows checkbox, task name, info icon (if has description), and chart icon
class ChecklistItemTile extends StatelessWidget {
  final TaskWithCompletion taskWithCompletion;
  final String languageCode;
  final VoidCallback onToggle;
  final VoidCallback? onInfoTap;
  final VoidCallback? onChartTap;
  final VoidCallback? onEditTap;
  final VoidCallback? onDeleteTap;

  const ChecklistItemTile({
    super.key,
    required this.taskWithCompletion,
    required this.languageCode,
    required this.onToggle,
    this.onInfoTap,
    this.onChartTap,
    this.onEditTap,
    this.onDeleteTap,
  });

  void _showOptionsMenu(BuildContext context) {
    final themeColor = context.colors;
    final task = taskWithCompletion.task;

    showModalBottomSheet(
      context: context,
      backgroundColor: themeColor.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sixteenPx)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            gapH8,
            Container(
              width: fortyPx,
              height: fourPx,
              decoration: BoxDecoration(
                color: themeColor.borderColor,
                borderRadius: radius4,
              ),
            ),
            gapH16,
            Text(
              task.getName(languageCode),
              style: TextStyle(
                fontSize: context.headlineExtraSmallFontSize,
                fontWeight: FontWeight.w600,
                color: themeColor.titleColor,
              ),
            ),
            gapH16,
            ListTile(
              leading: Icon(
                Icons.edit_outlined,
                color: themeColor.primaryColor,
              ),
              title: Text(
                'Edit Task',
                style: TextStyle(
                  fontSize: context.labelSmallFontSize,
                  fontWeight: FontWeight.w600,
                  color: themeColor.titleColor,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                onEditTap?.call();
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline,
                color: AppColor.errorColor,
              ),
              title: Text(
                'Delete Task',
                style: TextStyle(
                  fontSize: context.labelSmallFontSize,
                  fontWeight: FontWeight.w600,
                  color: AppColor.errorColor,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                onDeleteTap?.call();
              },
            ),
            gapH16,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final task = taskWithCompletion.task;
    final isCompleted = taskWithCompletion.isCompleted;
    final taskName = task.getName(languageCode);
    final hasDescription = task.hasDescription;
    final isUserTask = !task.isSystem;

    return GestureDetector(
      onLongPress: isUserTask ? () => _showOptionsMenu(context) : null,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: tenPx,
        ),
        decoration: BoxDecoration(
          color: themeColor.cardColor,
          borderRadius: radius10,
          border: Border.all(
            color: isCompleted
                ? themeColor.primaryColor.withValues(alpha: 0.3)
                : themeColor.borderColor.withValues(alpha: 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: themeColor.cardShadowColor.withValues(alpha: 0.05),
              blurRadius: fourPx,
              offset: const Offset(0, twoPx),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Checkbox
            GestureDetector(
              onTap: onToggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: twentyFourPx,
                height: twentyFourPx,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? themeColor.primaryColor
                      : Colors.transparent,
                  borderRadius: radius6,
                  border: Border.all(
                    color: isCompleted
                        ? themeColor.primaryColor
                        : themeColor.borderColor,
                    width: isCompleted ? 0 : 1.5,
                  ),
                ),
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        color: AppColor.white,
                        size: sixteenPx,
                      )
                    : null,
              ),
            ),
            gapW12,

            // Task name (expanded, multiline)
            Expanded(
              child: Text(
                taskName,
                style: TextStyle(
                  color: isCompleted
                      ? themeColor.subTitleColor
                      : themeColor.titleColor,
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w500,
                  decoration: isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: themeColor.subTitleColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Info icon (if has description)
            if (hasDescription) ...[
              gapW8,
              GestureDetector(
                onTap: onInfoTap,
                child: Container(
                  padding: padding4,
                  child: Icon(
                    Icons.info_outline,
                    color: themeColor.subTitleColor,
                    size: twentyPx,
                  ),
                ),
              ),
            ],

            // Chart/Stats icon
            gapW4,
            GestureDetector(
              onTap: onChartTap,
              child: Container(
                padding: padding4,
                child: Icon(
                  Icons.bar_chart_rounded,
                  color: themeColor.subTitleColor,
                  size: twentyPx,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
