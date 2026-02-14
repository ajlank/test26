import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/calendar/presentation/widgets/hijri_calendar_widget.dart';
import 'package:one_ummah/features/calendar/presentation/widgets/islamic_events_section.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';

class IslamicCalendarPage extends StatefulWidget {
  const IslamicCalendarPage({super.key});

  @override
  State<IslamicCalendarPage> createState() => _IslamicCalendarPageState();
}

class _IslamicCalendarPageState extends State<IslamicCalendarPage> {
  late HijriCalendar _selectedHijriDate;
  late DateTime _selectedGregorianDate;

  @override
  void initState() {
    super.initState();
    _selectedGregorianDate = DateTime.now();
    _selectedHijriDate = HijriCalendar.now();
  }

  void _onDateSelected(DateTime gregorianDate, HijriCalendar hijriDate) {
    setState(() {
      _selectedGregorianDate = gregorianDate;
      _selectedHijriDate = hijriDate;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: l10n.islamicCalendar),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gapH16,

            // Date header section
            _buildDateHeader(context),

            gapH16,

            // Hijri Calendar Widget
            HijriCalendarWidget(
              selectedDate: _selectedGregorianDate,
              onDateSelected: _onDateSelected,
            ),

            gapH24,

            // Islamic Events Section
            IslamicEventsSection(selectedHijriDate: _selectedHijriDate),

            gapH24,
          ],
        ),
      ),
    );
  }

  Widget _buildDateHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: paddingH12,
      padding: EdgeInsets.all(twentyPx),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.primaryColorLight100, AppColor.primaryColorLight80],
        ),
        borderRadius: BorderRadius.circular(sixteenPx),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColorLight100.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Hijri Date (Primary)
          Text(
            '${_selectedHijriDate.hDay} ${_selectedHijriDate.longMonthName} ${_selectedHijriDate.hYear}',
            style: TextStyle(
              fontSize: context.headlineLargeFontSize,
              fontWeight: FontWeight.bold,
              color: AppColor.white,
            ),
          ),
          gapH8,
          // Arabic Hijri Date
          Text(
            '${_toArabicNumeral(_selectedHijriDate.hDay)} ${_selectedHijriDate.longMonthName} ${_toArabicNumeral(_selectedHijriDate.hYear)} هـ',
            style: TextStyle(
              fontSize: context.titleMediumFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.white.withValues(alpha: 0.9),
            ),
            textDirection: TextDirection.rtl,
          ),
          gapH12,
          // Divider
          Container(height: 1, color: AppColor.white.withValues(alpha: 0.3)),
          gapH12,
          // Gregorian Date (Secondary)
          Text(
            _formatGregorianDate(_selectedGregorianDate),
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }

  String _formatGregorianDate(DateTime date) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final weekDays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return '${weekDays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _toArabicNumeral(int number) {
    const arabicNumerals = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number
        .toString()
        .split('')
        .map((digit) => arabicNumerals[int.parse(digit)])
        .join('');
  }
}
