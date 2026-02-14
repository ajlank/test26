import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class RamadanCalendarWidget extends StatelessWidget {
  const RamadanCalendarWidget({super.key});

  // Ramadan 2025 dates (approximate)
  static final DateTime _ramadanStart = DateTime(2025, 3, 1);
  static const int _ramadanDays = 30;

  // Sample Suhoor and Iftar times (these would ideally come from prayer times service)
  static const List<Map<String, String>> _fastingTimes = [
    {'suhoor': '4:45 AM', 'iftar': '6:12 PM'},
    {'suhoor': '4:44 AM', 'iftar': '6:13 PM'},
    {'suhoor': '4:43 AM', 'iftar': '6:14 PM'},
    {'suhoor': '4:42 AM', 'iftar': '6:15 PM'},
    {'suhoor': '4:41 AM', 'iftar': '6:16 PM'},
    {'suhoor': '4:40 AM', 'iftar': '6:17 PM'},
    {'suhoor': '4:39 AM', 'iftar': '6:18 PM'},
    {'suhoor': '4:38 AM', 'iftar': '6:19 PM'},
    {'suhoor': '4:37 AM', 'iftar': '6:20 PM'},
    {'suhoor': '4:36 AM', 'iftar': '6:21 PM'},
    {'suhoor': '4:35 AM', 'iftar': '6:22 PM'},
    {'suhoor': '4:34 AM', 'iftar': '6:23 PM'},
    {'suhoor': '4:33 AM', 'iftar': '6:24 PM'},
    {'suhoor': '4:32 AM', 'iftar': '6:25 PM'},
    {'suhoor': '4:31 AM', 'iftar': '6:26 PM'},
    {'suhoor': '4:30 AM', 'iftar': '6:27 PM'},
    {'suhoor': '4:29 AM', 'iftar': '6:28 PM'},
    {'suhoor': '4:28 AM', 'iftar': '6:29 PM'},
    {'suhoor': '4:27 AM', 'iftar': '6:30 PM'},
    {'suhoor': '4:26 AM', 'iftar': '6:31 PM'},
    {'suhoor': '4:25 AM', 'iftar': '6:32 PM'},
    {'suhoor': '4:24 AM', 'iftar': '6:33 PM'},
    {'suhoor': '4:23 AM', 'iftar': '6:34 PM'},
    {'suhoor': '4:22 AM', 'iftar': '6:35 PM'},
    {'suhoor': '4:21 AM', 'iftar': '6:36 PM'},
    {'suhoor': '4:20 AM', 'iftar': '6:37 PM'},
    {'suhoor': '4:19 AM', 'iftar': '6:38 PM'},
    {'suhoor': '4:18 AM', 'iftar': '6:39 PM'},
    {'suhoor': '4:17 AM', 'iftar': '6:40 PM'},
    {'suhoor': '4:16 AM', 'iftar': '6:41 PM'},
  ];

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final AppLocalizations l10n = context.l10n;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(sixteenPx),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_month_rounded,
                  color: AppColor.homeAppBarBgColor,
                  size: twentyFourPx,
                ),
                gapW12,
                Text(
                  l10n.ramadanCalendar,
                  style: textTheme.titleMedium?.copyWith(
                    color: themeColor.textPrimaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: context.titleMediumFontSize,
                  ),
                ),
              ],
            ),
          ),
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: twelvePx,
            ),
            decoration: BoxDecoration(
              color: AppColor.homeAppBarBgColor.withValues(alpha: 0.1),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    l10n.day,
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    l10n.date,
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    l10n.suhoor,
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    l10n.iftar,
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.textSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: context.labelSmallFontSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          // Calendar List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _ramadanDays,
            itemBuilder: (context, index) {
              final date = _ramadanStart.add(Duration(days: index));
              final isToday = _isSameDay(date, DateTime.now());
              final isPast = date.isBefore(DateTime.now()) && !isToday;
              final times = _fastingTimes[index];

              return _CalendarRow(
                dayNumber: index + 1,
                date: date,
                suhoorTime: times['suhoor']!,
                iftarTime: times['iftar']!,
                isToday: isToday,
                isPast: isPast,
              );
            },
          ),
          gapH8,
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

class _CalendarRow extends StatelessWidget {
  final int dayNumber;
  final DateTime date;
  final String suhoorTime;
  final String iftarTime;
  final bool isToday;
  final bool isPast;

  const _CalendarRow({
    required this.dayNumber,
    required this.date,
    required this.suhoorTime,
    required this.iftarTime,
    required this.isToday,
    required this.isPast,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final TextTheme textTheme = context.textTheme;
    final dateStr = DateFormat('MMM d, E').format(date);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: twelvePx,
      ),
      decoration: BoxDecoration(
        color: isToday
            ? AppColor.homeAppBarBgColor.withValues(alpha: 0.15)
            : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: themeColor.textSecondaryColor.withValues(alpha: 0.1),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // Day Number
          Expanded(
            flex: 1,
            child: Container(
              width: thirtyTwoPx,
              height: thirtyTwoPx,
              decoration: BoxDecoration(
                color: isToday
                    ? AppColor.homeAppBarBgColor
                    : isPast
                    ? themeColor.textSecondaryColor.withValues(alpha: 0.2)
                    : AppColor.homeAppBarBgColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                dayNumber.toString(),
                style: textTheme.bodySmall?.copyWith(
                  color: isToday
                      ? AppColor.white
                      : isPast
                      ? themeColor.textPrimaryColor.withValues(alpha: 0.6)
                      : AppColor.homeAppBarBgColor,
                  fontWeight: FontWeight.bold,
                  fontSize: context.labelSmallFontSize,
                ),
              ),
            ),
          ),
          // Date
          Expanded(
            flex: 2,
            child: Text(
              dateStr,
              style: textTheme.bodySmall?.copyWith(
                color: isPast
                    ? themeColor.textPrimaryColor.withValues(alpha: 0.7)
                    : themeColor.textPrimaryColor,
                fontSize: context.labelExtraSmallFontSize,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Suhoor Time
          Expanded(
            flex: 2,
            child: Text(
              suhoorTime,
              style: textTheme.bodyMedium?.copyWith(
                color: isPast
                    ? themeColor.textPrimaryColor.withValues(alpha: 0.7)
                    : themeColor.textPrimaryColor,
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                fontSize: context.bodySmallFontSize,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Iftar Time
          Expanded(
            flex: 2,
            child: Text(
              iftarTime,
              style: textTheme.bodyMedium?.copyWith(
                color: isPast
                    ? themeColor.textPrimaryColor.withValues(alpha: 0.7)
                    : themeColor.textPrimaryColor,
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                fontSize: context.bodySmallFontSize,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
