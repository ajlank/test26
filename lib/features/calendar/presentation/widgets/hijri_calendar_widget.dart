import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

class HijriCalendarWidget extends StatefulWidget {
  final DateTime selectedDate;
  final void Function(DateTime gregorian, HijriCalendar hijri) onDateSelected;

  const HijriCalendarWidget({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<HijriCalendarWidget> createState() => _HijriCalendarWidgetState();
}

class _HijriCalendarWidgetState extends State<HijriCalendarWidget> {
  late int _displayedHijriMonth;
  late int _displayedHijriYear;
  late HijriCalendar _currentHijriDate;

  @override
  void initState() {
    super.initState();
    _currentHijriDate = HijriCalendar.fromDate(widget.selectedDate);
    _displayedHijriMonth = _currentHijriDate.hMonth;
    _displayedHijriYear = _currentHijriDate.hYear;
  }

  void _goToPreviousMonth() {
    setState(() {
      if (_displayedHijriMonth == 1) {
        _displayedHijriMonth = 12;
        _displayedHijriYear--;
      } else {
        _displayedHijriMonth--;
      }
    });
  }

  void _goToNextMonth() {
    setState(() {
      if (_displayedHijriMonth == 12) {
        _displayedHijriMonth = 1;
        _displayedHijriYear++;
      } else {
        _displayedHijriMonth++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Container(
      margin: paddingH12,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(sixteenPx),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Month navigation header
          _buildMonthHeader(context),

          // Weekday headers
          _buildWeekdayHeaders(context),

          // Calendar grid
          _buildCalendarGrid(context),

          gapH8,
        ],
      ),
    );
  }

  Widget _buildMonthHeader(BuildContext context) {
    final hijriMonthName = _getHijriMonthName(_displayedHijriMonth);

    return Padding(
      padding: EdgeInsets.all(sixteenPx),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _goToPreviousMonth,
            icon: Icon(
              Icons.chevron_left,
              color: AppColor.primaryColorLight100,
              size: twentyFourPx,
            ),
          ),
          Column(
            children: [
              Text(
                '$hijriMonthName $_displayedHijriYear هـ',
                style: TextStyle(
                  fontSize: context.titleMediumFontSize,
                  fontWeight: FontWeight.bold,
                  color: context.colors.textPrimaryColor,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: _goToNextMonth,
            icon: Icon(
              Icons.chevron_right,
              color: AppColor.primaryColorLight100,
              size: twentyFourPx,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekdayHeaders(BuildContext context) {
    final l10n = context.l10n;
    final weekDays = [
      l10n.sunShort,
      l10n.monShort,
      l10n.tueShort,
      l10n.wedShort,
      l10n.thuShort,
      l10n.friShort,
      l10n.satShort,
    ];

    return Padding(
      padding: paddingH12,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: weekDays.map((day) {
          final isFriday = day == l10n.friShort;
          return SizedBox(
            width: fortyPx,
            child: Text(
              day,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: context.labelSmallFontSize,
                fontWeight: FontWeight.w600,
                color: isFriday
                    ? AppColor.primaryColorLight100
                    : context.colors.textSecondaryColor,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCalendarGrid(BuildContext context) {
    final daysInMonth = _getDaysInHijriMonth(
      _displayedHijriMonth,
      _displayedHijriYear,
    );
    final firstDayWeekday = _getFirstDayOfMonthWeekday(
      _displayedHijriMonth,
      _displayedHijriYear,
    );

    final List<Widget> dayWidgets = [];

    // Add empty cells for days before the first day of the month
    for (int i = 0; i < firstDayWeekday; i++) {
      dayWidgets.add(const SizedBox(width: 40, height: 40));
    }

    // Add day cells
    final today = HijriCalendar.now();
    final selectedHijri = HijriCalendar.fromDate(widget.selectedDate);

    for (int day = 1; day <= daysInMonth; day++) {
      final isToday =
          day == today.hDay &&
          _displayedHijriMonth == today.hMonth &&
          _displayedHijriYear == today.hYear;

      final isSelected =
          day == selectedHijri.hDay &&
          _displayedHijriMonth == selectedHijri.hMonth &&
          _displayedHijriYear == selectedHijri.hYear;

      dayWidgets.add(_buildDayCell(context, day, isToday, isSelected));
    }

    return Padding(
      padding: paddingH12,
      child: GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1,
        children: dayWidgets,
      ),
    );
  }

  Widget _buildDayCell(
    BuildContext context,
    int day,
    bool isToday,
    bool isSelected,
  ) {
    // Calculate the corresponding Gregorian date
    final gregorian = HijriCalendar().hijriToGregorian(
      _displayedHijriYear,
      _displayedHijriMonth,
      day,
    );
    // Use fromDate to properly initialize all fields including longMonthName
    final hijri = HijriCalendar.fromDate(gregorian);

    // Determine if this day is Friday
    final isFriday = gregorian.weekday == 5;

    return GestureDetector(
      onTap: () {
        widget.onDateSelected(gregorian, hijri);
      },
      child: Container(
        margin: EdgeInsets.all(twoPx),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColor.primaryColorLight100
              : isToday
              ? AppColor.primaryColorLight10
              : Colors.transparent,
          borderRadius: BorderRadius.circular(eightPx),
          border: isToday && !isSelected
              ? Border.all(color: AppColor.primaryColorLight100, width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hijri date (main)
            Text(
              day.toString(),
              style: TextStyle(
                fontSize: context.bodyMediumFontSize,
                fontWeight: isToday || isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: isSelected
                    ? AppColor.white
                    : isToday
                    ? AppColor.primaryColorLight100
                    : isFriday
                    ? AppColor.errorColor
                    : context.colors.textPrimaryColor,
              ),
            ),
            // Gregorian date (smaller, below)
            Text(
              gregorian.day.toString(),
              style: TextStyle(
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: FontWeight.normal,
                color: isSelected
                    ? AppColor.white.withValues(alpha: 0.8)
                    : isFriday
                    ? AppColor.errorColor.withValues(alpha: 0.7)
                    : AppColor.primaryColorLight100.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getHijriMonthName(int month) {
    const months = [
      'Muharram',
      'Safar',
      'Rabi\' al-Awwal',
      'Rabi\' al-Thani',
      'Jumada al-Awwal',
      'Jumada al-Thani',
      'Rajab',
      'Sha\'ban',
      'Ramadan',
      'Shawwal',
      'Dhu al-Qi\'dah',
      'Dhu al-Hijjah',
    ];
    return months[month - 1];
  }

  int _getDaysInHijriMonth(int month, int year) {
    // Hijri months alternate between 30 and 29 days
    // with some exceptions for leap years
    if (month % 2 == 1) {
      return 30;
    } else if (month == 12) {
      // Dhu al-Hijjah has 30 days in leap years
      return _isHijriLeapYear(year) ? 30 : 29;
    }
    return 29;
  }

  bool _isHijriLeapYear(int year) {
    // Hijri leap years follow a 30-year cycle
    // Years 2, 5, 7, 10, 13, 16, 18, 21, 24, 26, 29 are leap years
    final leapYears = [2, 5, 7, 10, 13, 16, 18, 21, 24, 26, 29];
    return leapYears.contains(year % 30);
  }

  int _getFirstDayOfMonthWeekday(int month, int year) {
    final hijri = HijriCalendar()
      ..hYear = year
      ..hMonth = month
      ..hDay = 1;
    final gregorian = hijri.hijriToGregorian(year, month, 1);
    // Sunday = 0, Monday = 1, ... Saturday = 6
    return gregorian.weekday % 7;
  }
}
