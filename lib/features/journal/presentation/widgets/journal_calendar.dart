import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';

/// A monthly calendar widget for the journal feature
/// Displays Islamic month and year with navigation
/// Shows prayer tracker progress as circular indicators on each day
class JournalCalendar extends StatelessWidget {
  /// The currently displayed month/year
  final DateTime displayedMonth;

  /// The currently selected date
  final DateTime selectedDate;

  /// Set of dates that have journal entries (for showing indicator dots)
  final Set<DateTime> datesWithEntries;

  /// Monthly prayer tracker progress (key = day of month)
  final Map<int, DailyTrackerSummary> monthlyProgress;

  /// Islamic month name (e.g., "Sha'ban")
  final String islamicMonthName;

  /// Islamic year (e.g., 1447)
  final int islamicYear;

  /// Callback when a date is selected
  final ValueChanged<DateTime> onDateSelected;

  /// Callback when previous month is tapped
  final VoidCallback onPreviousMonth;

  /// Callback when next month is tapped
  final VoidCallback onNextMonth;

  /// Whether navigation to next month is allowed
  final bool canGoNext;

  /// Whether navigation to previous month is allowed
  final bool canGoPrevious;

  const JournalCalendar({
    super.key,
    required this.displayedMonth,
    required this.selectedDate,
    this.datesWithEntries = const {},
    this.monthlyProgress = const {},
    required this.islamicMonthName,
    required this.islamicYear,
    required this.onDateSelected,
    required this.onPreviousMonth,
    required this.onNextMonth,
    this.canGoNext = true,
    this.canGoPrevious = true,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        children: [
          // Month/Year header with navigation
          _CalendarHeader(
            islamicMonthName: islamicMonthName,
            islamicYear: islamicYear,
            onPreviousMonth: canGoPrevious ? onPreviousMonth : null,
            onNextMonth: canGoNext ? onNextMonth : null,
          ),
          gapH16,
          // Week day headers
          _WeekDayHeaders(),
          gapH8,
          // Calendar grid
          _CalendarGrid(
            displayedMonth: displayedMonth,
            selectedDate: selectedDate,
            datesWithEntries: datesWithEntries,
            monthlyProgress: monthlyProgress,
            onDateSelected: onDateSelected,
          ),
        ],
      ),
    );
  }
}

class _CalendarHeader extends StatelessWidget {
  final String islamicMonthName;
  final int islamicYear;
  final VoidCallback? onPreviousMonth;
  final VoidCallback? onNextMonth;

  const _CalendarHeader({
    required this.islamicMonthName,
    required this.islamicYear,
    this.onPreviousMonth,
    this.onNextMonth,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Previous month button
        GestureDetector(
          onTap: onPreviousMonth,
          child: Container(
            padding: padding8,
            child: Icon(
              Icons.chevron_left,
              color: onPreviousMonth != null
                  ? themeColor.textPrimaryColor
                  : themeColor.textSecondaryColor.withValues(alpha: 0.3),
              size: twentyFourPx,
            ),
          ),
        ),
        // Month and year
        Column(
          children: [
            Text(
              '$islamicMonthName $islamicYear AH',
              style: TextStyle(
                fontSize: context.titleMediumFontSize,
                fontWeight: FontWeight.w600,
                color: themeColor.textPrimaryColor,
              ),
            ),
          ],
        ),
        // Next month button
        GestureDetector(
          onTap: onNextMonth,
          child: Container(
            padding: padding8,
            child: Icon(
              Icons.chevron_right,
              color: onNextMonth != null
                  ? themeColor.textPrimaryColor
                  : themeColor.textSecondaryColor.withValues(alpha: 0.3),
              size: twentyFourPx,
            ),
          ),
        ),
      ],
    );
  }
}

class _WeekDayHeaders extends StatelessWidget {
  static const List<String> _weekDays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: _weekDays.map((day) {
        return SizedBox(
          width: fortyPx,
          child: Center(
            child: Text(
              day,
              style: TextStyle(
                fontSize: context.labelSmallFontSize,
                fontWeight: FontWeight.w600,
                color: themeColor.textSecondaryColor,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  final DateTime displayedMonth;
  final DateTime selectedDate;
  final Set<DateTime> datesWithEntries;
  final Map<int, DailyTrackerSummary> monthlyProgress;
  final ValueChanged<DateTime> onDateSelected;

  const _CalendarGrid({
    required this.displayedMonth,
    required this.selectedDate,
    required this.datesWithEntries,
    required this.monthlyProgress,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<List<DateTime?>> weeks = _getWeeksInMonth();

    return Column(
      children: weeks.map((week) {
        return Padding(
          padding: const EdgeInsets.only(bottom: fourPx),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: week.map((date) {
              if (date == null) {
                return const SizedBox(width: fortyPx, height: fortyPx);
              }
              final summary = monthlyProgress[date.day];
              final progress = summary != null
                  ? summary.completedCount / 5.0
                  : 0.0;
              return _DayCell(
                date: date,
                isSelected: _isSameDay(date, selectedDate),
                isToday: _isSameDay(date, DateTime.now()),
                hasEntry: _hasEntry(date),
                isCurrentMonth: date.month == displayedMonth.month,
                prayerProgress: progress,
                onTap: () => onDateSelected(date),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  List<List<DateTime?>> _getWeeksInMonth() {
    final List<List<DateTime?>> weeks = [];
    final DateTime firstDayOfMonth = DateTime(
      displayedMonth.year,
      displayedMonth.month,
      1,
    );
    final DateTime lastDayOfMonth = DateTime(
      displayedMonth.year,
      displayedMonth.month + 1,
      0,
    );

    // Start from the Sunday of the week containing the first day
    int startWeekday = firstDayOfMonth.weekday % 7;
    DateTime currentDate = firstDayOfMonth.subtract(
      Duration(days: startWeekday),
    );

    // Generate weeks until we pass the last day of the month
    while (currentDate.isBefore(lastDayOfMonth) ||
        currentDate.isAtSameMomentAs(lastDayOfMonth) ||
        (weeks.isNotEmpty && weeks.last.length < 7)) {
      List<DateTime?> week = [];
      for (int i = 0; i < 7; i++) {
        if (currentDate.month == displayedMonth.month) {
          week.add(currentDate);
        } else if (weeks.isEmpty ||
            (currentDate.isAfter(lastDayOfMonth) && weeks.length < 6)) {
          week.add(null);
        } else {
          week.add(null);
        }
        currentDate = currentDate.add(const Duration(days: 1));
      }
      weeks.add(week);

      // Stop if we've passed the month and have at least 5 weeks
      if (currentDate.month != displayedMonth.month && weeks.length >= 5) {
        break;
      }
    }

    return weeks;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _hasEntry(DateTime date) {
    return datesWithEntries.any((d) => _isSameDay(d, date));
  }
}

class _DayCell extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isToday;
  final bool hasEntry;
  final bool isCurrentMonth;
  final double prayerProgress;
  final VoidCallback onTap;

  const _DayCell({
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.hasEntry,
    required this.isCurrentMonth,
    required this.prayerProgress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: isCurrentMonth ? onTap : null,
      child: SizedBox(
        width: fortyPx,
        height: fortyPx,
        child: CustomPaint(
          painter: _DayProgressPainter(
            progress: isCurrentMonth ? prayerProgress : 0.0,
            backgroundColor: themeColor.primaryColor.withValues(alpha: 0.2),
            progressColor: themeColor.primaryColor,
            strokeWidth: threePx,
            isSelected: isSelected,
            selectedColor: AppColor.salahColorLight,
            isToday: isToday,
            todayBorderColor: themeColor.primaryColor.withValues(alpha: 0.5),
          ),
          child: Center(
            child: prayerProgress == 1.0 && isCurrentMonth
                ? Icon(
                    Icons.check,
                    size: fourteenPx,
                    color: themeColor.primaryColor,
                  )
                : Text(
                    date.day.toString(),
                    style: TextStyle(
                      fontSize: context.labelExtraSmallFontSize,
                      fontWeight: isSelected || isToday
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isSelected
                          ? AppColor.black
                          : isCurrentMonth
                          ? themeColor.textPrimaryColor
                          : themeColor.textSecondaryColor.withValues(
                              alpha: 0.4,
                            ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _DayProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;
  final bool isSelected;
  final Color selectedColor;
  final bool isToday;
  final Color todayBorderColor;

  _DayProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
    this.isSelected = false,
    required this.selectedColor,
    this.isToday = false,
    required this.todayBorderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw selected fill or today highlight
    if (isSelected) {
      final fillPaint = Paint()
        ..color = selectedColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, radius, fillPaint);
    } else if (isToday) {
      final todayPaint = Paint()
        ..color = todayBorderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;
      canvas.drawCircle(center, radius - 1, todayPaint);
    }

    // Draw background circle (progress track)
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      final sweepAngle = 2 * math.pi * progress;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DayProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.isSelected != isSelected ||
        oldDelegate.isToday != isToday;
  }
}
