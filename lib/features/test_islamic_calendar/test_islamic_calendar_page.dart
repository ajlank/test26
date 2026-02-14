import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class TestIslamicCalendarPage extends StatelessWidget {
  const TestIslamicCalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const CustomAppBar(title: "Islamic Calendar"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gapH16,
            const _CalendarHeroCard(),
            gapH16,
            const _CalendarMainWidget(),
            gapH24,
            const _IslamicEventsSection(),
            gapH24,
          ],
        ),
      ),
    );
  }
}

class _CalendarHeroCard extends StatelessWidget {
  const _CalendarHeroCard();

  @override
  Widget build(BuildContext context) {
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
            "25 Sha'ban 1447",
            style: TextStyle(
              fontSize: context.headlineLargeFontSize,
              fontWeight: FontWeight.bold,
              color: AppColor.white,
            ),
          ),
          gapH8,
          // Arabic Hijri Date
          Text(
            "٢٥ Sha'ban ١٤٤٧ هـ",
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
            "Friday, 13 February 2026",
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
}

class _CalendarMainWidget extends StatelessWidget {
  const _CalendarMainWidget();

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
          // Header
          Padding(
            padding: EdgeInsets.all(sixteenPx),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.chevron_left,
                    color: AppColor.primaryColorLight100,
                    size: twentyFourPx,
                  ),
                ),
                Text(
                  "Sha'ban 1447 هـ",
                  style: TextStyle(
                    fontSize: context.titleMediumFontSize,
                    fontWeight: FontWeight.bold,
                    color: context.colors.textPrimaryColor,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.chevron_right,
                    color: AppColor.primaryColorLight100,
                    size: twentyFourPx,
                  ),
                ),
              ],
            ),
          ),
          // Weekday headers
          Padding(
            padding: paddingH12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"].map((
                day,
              ) {
                final isFriday = day == "Fri";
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
          ),
          const SizedBox(height: 8),
          // Dates Grid
          Padding(
            padding: paddingH12,
            child: GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1,
              children: _buildCalendarDays(context),
            ),
          ),
          gapH8,
        ],
      ),
    );
  }

  List<Widget> _buildCalendarDays(BuildContext context) {
    // Basic mock grid for Sha'ban 1447
    final List<Widget> dayWidgets = [];

    // Empty cells
    for (int i = 0; i < 2; i++) {
      dayWidgets.add(const SizedBox(width: 40, height: 40));
    }

    // Days 1 to 29
    for (int day = 1; day <= 29; day++) {
      final isSelected = day == 25;
      final isFriday =
          (day + 2) % 7 == 6; // Mocking Friday based on start offset
      dayWidgets.add(
        _buildDayCell(context, day, day + 19, false, isSelected, isFriday),
      );
    }

    return dayWidgets;
  }

  Widget _buildDayCell(
    BuildContext context,
    int day,
    int gregDay,
    bool isToday,
    bool isSelected,
    bool isFriday,
  ) {
    return Container(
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
          Text(
            (gregDay > 31 ? gregDay - 31 : gregDay).toString(),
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
    );
  }
}

class _IslamicEventsSection extends StatelessWidget {
  const _IslamicEventsSection();

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Padding(
      padding: paddingH12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            children: [
              SvgImage(
                SvgPath.icCalendarTic,
                width: twentyPx,
                height: twentyPx,
                color: AppColor.primaryColorLight100,
              ),
              gapW8,
              Text(
                "Islamic Events",
                style: TextStyle(
                  fontSize: context.titleLargeFontSize,
                  fontWeight: FontWeight.w700,
                  color: themeColor.textPrimaryColor,
                ),
              ),
            ],
          ),
          gapH16,
          _buildEventCard(
            context,
            "Beginning of Ramadan",
            "1 Ramadan",
            4,
            AppColor.primaryColorLight100,
            Icons.brightness_3,
          ),
          _buildEventCard(
            context,
            "Night of Power",
            "27 Ramadan",
            31,
            AppColor.primaryColorLight80,
            Icons.auto_awesome,
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(
    BuildContext context,
    String title,
    String date,
    int daysUntil,
    Color eventColor,
    IconData icon,
  ) {
    final themeColor = context.colors;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: twelvePx),
      padding: EdgeInsets.all(sixteenPx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(sixteenPx),
        border: Border.all(color: AppColor.primaryColorLight20, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: fortyFivePx,
            height: fortyFivePx,
            decoration: BoxDecoration(
              color: eventColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(twelvePx),
            ),
            child: Center(
              child: Icon(icon, color: eventColor, size: twentyTwoPx),
            ),
          ),
          gapW12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: context.titleMediumFontSize,
                    fontWeight: FontWeight.w600,
                    color: themeColor.textPrimaryColor,
                  ),
                ),
                gapH4,
                Text(
                  date,
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: sixPx,
            ),
            decoration: BoxDecoration(
              color: eventColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(twentyPx),
            ),
            child: Text(
              '$daysUntil Days',
              style: TextStyle(
                fontSize: context.labelSmallFontSize,
                fontWeight: FontWeight.w600,
                color: eventColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
