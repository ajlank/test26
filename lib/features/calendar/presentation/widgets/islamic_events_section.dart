import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class IslamicEventsSection extends StatelessWidget {
  final HijriCalendar selectedHijriDate;

  const IslamicEventsSection({super.key, required this.selectedHijriDate});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final themeColor = context.colors;
    final events = _getIslamicEvents();
    final upcomingEvents = _getUpcomingEvents(events);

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
                l10n.islamicEvents,
                style: TextStyle(
                  fontSize: context.titleLargeFontSize,
                  fontWeight: FontWeight.w700,
                  color: themeColor.textPrimaryColor,
                ),
              ),
            ],
          ),
          gapH16,

          // Events list
          if (upcomingEvents.isEmpty)
            _buildNoEventsCard(context)
          else
            ...upcomingEvents.map((event) => _buildEventCard(context, event)),
        ],
      ),
    );
  }

  Widget _buildNoEventsCard(BuildContext context) {
    final l10n = context.l10n;
    final themeColor = context.colors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(twentyPx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(twelvePx),
        border: Border.all(color: AppColor.primaryColorLight20, width: 1),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_available,
            size: fortyEightPx,
            color: AppColor.primaryColorLight50,
          ),
          gapH12,
          Text(
            l10n.noUpcomingEvents,
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              color: themeColor.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, IslamicEvent event) {
    final themeColor = context.colors;
    final daysUntil = _getDaysUntilEvent(event);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: twelvePx),
      padding: EdgeInsets.all(sixteenPx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: BorderRadius.circular(sixteenPx),
        border: Border.all(
          color: AppColor.primaryColorLight20,
          width: 0.5,
        ),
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
          // Event icon - refined
          Container(
            width: fortyFivePx,
            height: fortyFivePx,
            decoration: BoxDecoration(
              color: event.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(twelvePx),
            ),
            child: Center(
              child: Icon(event.icon, color: event.color, size: twentyTwoPx),
            ),
          ),
          gapW12,
          // Event details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getLocalizedEventName(context, event),
                  style: TextStyle(
                    fontSize: context.titleMediumFontSize,
                    fontWeight: FontWeight.w600,
                    color: themeColor.textPrimaryColor,
                  ),
                ),
                gapH4,
                Text(
                  '${event.day} ${_getHijriMonthName(event.month)}',
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          // Days badge - uses event color
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: sixPx,
            ),
            decoration: BoxDecoration(
              color: daysUntil == 0
                  ? event.color
                  : event.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(twentyPx),
            ),
            child: Text(
              daysUntil == 0
                  ? context.l10n.today
                  : '$daysUntil ${context.l10n.days}',
              style: TextStyle(
                fontSize: context.labelSmallFontSize,
                fontWeight: FontWeight.w600,
                color: daysUntil == 0 ? AppColor.white : event.color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<IslamicEvent> _getIslamicEvents() {
    return [
      // Muharram (Month 1)
      IslamicEvent(
        name: 'Islamic New Year',
        nameBn: 'ইসলামি নববর্ষ',
        month: 1,
        day: 1,
        icon: Icons.celebration,
        color: AppColor.primaryColorLight100,
      ),
      IslamicEvent(
        name: 'Day of Ashura',
        nameBn: 'আশুরা',
        month: 1,
        day: 10,
        icon: Icons.wb_sunny,
        color: AppColor.warningColor,
      ),
      // Rabi' al-Awwal (Month 3)
      IslamicEvent(
        name: 'Mawlid al-Nabi',
        nameBn: 'ঈদে মিলাদুন্নবী',
        month: 3,
        day: 12,
        icon: Icons.star,
        color: AppColor.primaryColorLight100,
      ),
      // Rajab (Month 7)
      IslamicEvent(
        name: 'Isra and Mi\'raj',
        nameBn: 'শবে মেরাজ',
        month: 7,
        day: 27,
        icon: Icons.nights_stay,
        color: AppColor.infoColor,
      ),
      // Sha'ban (Month 8)
      IslamicEvent(
        name: 'Shab-e-Barat',
        nameBn: 'শবে বরাত',
        month: 8,
        day: 15,
        icon: Icons.nightlight_round,
        color: AppColor.hadithHasanColor,
      ),
      // Ramadan (Month 9)
      IslamicEvent(
        name: 'Beginning of Ramadan',
        nameBn: 'রমাদান শুরু',
        month: 9,
        day: 1,
        icon: Icons.brightness_3,
        color: AppColor.primaryColorLight100,
      ),
      IslamicEvent(
        name: 'Laylat al-Qadr',
        nameBn: 'লাইলাতুল কদর',
        month: 9,
        day: 27,
        icon: Icons.auto_awesome,
        color: AppColor.primaryColorLight80,
      ),
      // Shawwal (Month 10)
      IslamicEvent(
        name: 'Eid al-Fitr',
        nameBn: 'ঈদুল ফিতর',
        month: 10,
        day: 1,
        icon: Icons.celebration,
        color: AppColor.successColor,
      ),
      // Dhu al-Hijjah (Month 12)
      IslamicEvent(
        name: 'Day of Arafah',
        nameBn: 'আরাফার দিন',
        month: 12,
        day: 9,
        icon: Icons.landscape,
        color: AppColor.warningColor,
      ),
      IslamicEvent(
        name: 'Eid al-Adha',
        nameBn: 'ঈদুল আযহা',
        month: 12,
        day: 10,
        icon: Icons.celebration,
        color: AppColor.successColor,
      ),
    ];
  }

  List<IslamicEvent> _getUpcomingEvents(List<IslamicEvent> allEvents) {
    final List<IslamicEvent> upcoming = [];

    for (final event in allEvents) {
      final daysUntil = _getDaysUntilEvent(event);
      // Show events within next 60 days
      if (daysUntil >= 0 && daysUntil <= 60) {
        upcoming.add(event);
      }
    }

    // Sort by days until event
    upcoming.sort(
      (a, b) => _getDaysUntilEvent(a).compareTo(_getDaysUntilEvent(b)),
    );

    // Return top 5 upcoming events
    return upcoming.take(5).toList();
  }

  int _getDaysUntilEvent(IslamicEvent event) {
    final now = DateTime.now();
    final hijri = HijriCalendar.now();

    // Determine target year
    int targetYear = hijri.hYear;
    if (event.month < hijri.hMonth ||
        (event.month == hijri.hMonth && event.day < hijri.hDay)) {
      targetYear++; // Event passed this year, use next year
    }

    // Convert to Gregorian for accurate day count
    final eventDate = hijri.hijriToGregorian(targetYear, event.month, event.day);
    final difference = eventDate.difference(now).inDays;

    return difference < 0 ? 0 : difference;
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

  String _getLocalizedEventName(BuildContext context, IslamicEvent event) {
    final isBangla = Localizations.localeOf(context).languageCode == 'bn';
    return isBangla ? event.nameBn : event.name;
  }
}

class IslamicEvent {
  final String name;
  final String nameBn;
  final int month;
  final int day;
  final IconData icon;
  final Color color;

  const IslamicEvent({
    required this.name,
    required this.nameBn,
    required this.month,
    required this.day,
    required this.icon,
    required this.color,
  });
}
