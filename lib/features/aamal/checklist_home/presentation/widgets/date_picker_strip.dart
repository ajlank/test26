import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/animation_constants.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Horizontal date picker strip widget showing 7 days of the week
/// With left/right arrows for week navigation
class DatePickerStrip extends StatelessWidget {
  final List<DateTime> weekDates;
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;
  final bool canGoNext;

  const DatePickerStrip({
    super.key,
    required this.weekDates,
    required this.selectedDate,
    required this.onDateSelected,
    required this.onPreviousWeek,
    required this.onNextWeek,
    this.canGoNext = true,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: eightPx),
      decoration: BoxDecoration(
        color: themeColor.cardColor,
        borderRadius: radius12,
        border: Border.all(
          color: themeColor.borderColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          // Left arrow
          IconButton(
            onPressed: onPreviousWeek,
            icon: Icon(
              Icons.chevron_left,
              color: themeColor.primaryColor,
              size: twentyFourPx,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: thirtyTwoPx,
              minHeight: thirtyTwoPx,
            ),
          ),

          // Days row
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: weekDates.map((date) {
                final isSelected = _isSameDay(date, selectedDate);
                final isToday = _isSameDay(date, DateTime.now());

                return _DayItem(
                  date: date,
                  isSelected: isSelected,
                  isToday: isToday,
                  onTap: () => onDateSelected(date),
                );
              }).toList(),
            ),
          ),

          // Right arrow
          IconButton(
            onPressed: canGoNext ? onNextWeek : null,
            icon: Icon(
              Icons.chevron_right,
              color: canGoNext
                  ? themeColor.primaryColor
                  : themeColor.primaryColor.withValues(alpha: 0.3),
              size: twentyFourPx,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: thirtyTwoPx,
              minHeight: thirtyTwoPx,
            ),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

/// Individual day item in the date picker strip
class _DayItem extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isToday;
  final VoidCallback onTap;

  const _DayItem({
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final dayName = DateFormat('E').format(date).substring(0, 2);
    final dayNumber = date.day.toString();

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AnimationDurations.quick,
        width: thirtyEightPx,
        padding: const EdgeInsets.symmetric(vertical: sixPx),
        decoration: BoxDecoration(
          color: isSelected
              ? themeColor.primaryColor
              : isToday
                  ? themeColor.primaryColor.withValues(alpha: 0.1)
                  : Colors.transparent,
          borderRadius: radius8,
          border: isToday && !isSelected
              ? Border.all(
                  color: themeColor.primaryColor.withValues(alpha: 0.4),
                  width: 1.5,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Day name (Mon, Tue, etc.)
            Text(
              dayName,
              style: TextStyle(
                color: isSelected
                    ? AppColor.white
                    : themeColor.subTitleColor,
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
            gapH4,
            // Day number
            Text(
              dayNumber,
              style: TextStyle(
                color: isSelected
                    ? AppColor.white
                    : isToday
                        ? themeColor.primaryColor
                        : themeColor.titleColor,
                fontSize: context.bodyMediumFontSize,
                fontWeight: isSelected || isToday
                    ? FontWeight.w700
                    : FontWeight.w600,
              ),
            ),
            // Today indicator dot
            if (isToday && !isSelected) ...[
              gapH2,
              Container(
                width: fourPx,
                height: fourPx,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeColor.primaryColor,
                ),
              ),
            ] else
              gapH6,
          ],
        ),
      ),
    );
  }
}
