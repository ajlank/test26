import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/home/presentation/widgets/circular_countdown_painter.dart';
import 'package:one_ummah/features/home/presentation/widgets/prayer_time_item.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomePrayerBanner extends StatelessWidget {
  final DailyPrayerTimes? prayerTimes;
  final ValueNotifier<Duration> countdownNotifier;
  final VoidCallback? onTap;

  const HomePrayerBanner({super.key, required this.prayerTimes, required this.countdownNotifier, this.onTap});

  /// Get localized prayer name from PrayerType
  String _getLocalizedPrayerName(AppLocalizations l10n, PrayerType? type) {
    if (type == null) return l10n.loading;
    return switch (type) {
      PrayerType.fajr => l10n.fajr,
      PrayerType.sunrise => l10n.sunrise,
      PrayerType.duha => l10n.duha,
      PrayerType.dhuhr => l10n.dhuhr,
      PrayerType.asr => l10n.asr,
      PrayerType.sunset => l10n.sunset,
      PrayerType.maghrib => l10n.maghrib,
      PrayerType.isha => l10n.isha,
    };
  }

  /// Check if current time is in the Duha time window (between sunrise and dhuhr)
  /// Returns: 0 = not in window, 1 = prohibited after sunrise, 2 = valid duha, 3 = prohibited before dhuhr
  int _getDuhaStatus(DailyPrayerTimes? prayerTimes) {
    if (prayerTimes == null) return 0;

    final now = DateTime.now();
    final sunriseStored = prayerTimes.sunrise.time;
    final dhuhrStored = prayerTimes.dhuhr.time;
    final duhaStartStored = prayerTimes.duhaStartTime;
    final duhaEndStored = prayerTimes.duhaEndTime;

    final sunriseTime = DateTime(
      now.year,
      now.month,
      now.day,
      sunriseStored.hour,
      sunriseStored.minute,
      sunriseStored.second,
    );
    final dhuhrTime = DateTime(now.year, now.month, now.day, dhuhrStored.hour, dhuhrStored.minute, dhuhrStored.second);
    final duhaStartTime = DateTime(
      now.year,
      now.month,
      now.day,
      duhaStartStored.hour,
      duhaStartStored.minute,
      duhaStartStored.second,
    );
    final duhaEndTime = DateTime(
      now.year,
      now.month,
      now.day,
      duhaEndStored.hour,
      duhaEndStored.minute,
      duhaEndStored.second,
    );

    if (now.isBefore(sunriseTime) || now.isAfter(dhuhrTime)) return 0;
    if (now.isBefore(duhaStartTime)) return 1; // prohibited after sunrise
    if (now.isBefore(duhaEndTime)) return 2; // valid duha time
    return 3; // prohibited before dhuhr
  }

  /// Build Iftar/Sahur countdown widget
  Widget _buildIftarSahurCountdown(BuildContext context, AppLocalizations l10n, DailyPrayerTimes? prayerTimes) {
    if (prayerTimes == null) {
      return const SizedBox.shrink();
    }

    final now = DateTime.now();

    // Get Maghrib (Iftar) time using local calculation
    final maghribTime = prayerTimes.maghrib.time;
    final iftarToday = DateTime(now.year, now.month, now.day, maghribTime.hour, maghribTime.minute, maghribTime.second);

    // Determine if we should show Iftar or Sahur countdown
    final bool showIftarCountdown = now.isBefore(iftarToday);

    Duration countdown;
    String label;

    if (showIftarCountdown) {
      // Before Maghrib - show Iftar countdown
      countdown = iftarToday.difference(now);
      label = l10n.iftar;
    } else {
      // After Maghrib - show Sahur countdown (tomorrow's suhoor end time)
      // Tomorrow's suhoor = tomorrow's fajr - 10 minutes
      final fajrTime = prayerTimes.fajr.time;
      final tomorrowFajr = DateTime(now.year, now.month, now.day + 1, fajrTime.hour, fajrTime.minute, fajrTime.second);
      final tomorrowSuhoorEnd = tomorrowFajr.subtract(const Duration(minutes: 10));
      countdown = tomorrowSuhoorEnd.difference(now);
      label = l10n.suhoor;
    }

    if (countdown.isNegative) {
      countdown = Duration.zero;
    }

    final hours = countdown.inHours;
    final minutes = countdown.inMinutes.remainder(60);

    return Container(
      padding: EdgeInsets.only(left: fourPx, right: twelvePx, top: fourPx, bottom: fourPx),
      decoration: BoxDecoration(
        color: AppColor.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(sixteenPx),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgImage(
            SvgPath.icTodaysDuaIcon,
            width: sixteenPx,
            height: sixteenPx,
            color: AppColor.white.withValues(alpha: 0.9),
          ),
          gapW6,
          Text(
            '$label ${l10n.afterCountdownTime('$hours:${minutes.toString().padLeft(2, '0')}').toLocalizedNumber(context)}',
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final nextPrayer = prayerTimes?.nextPrayerEntity;
    final currentPrayerType = prayerTimes?.currentPrayer;

    // Check if we're in Duha/Prohibited period
    final duhaStatus = _getDuhaStatus(prayerTimes);
    final isInDuhaWindow = duhaStatus > 0;
    final isProhibited = duhaStatus == 1 || duhaStatus == 3;

    // Determine yellow title text
    // Yellow shows CURRENT salah (or Duha/Prohibited during that window)
    String yellowTitleText;
    if (isInDuhaWindow) {
      if (isProhibited) {
        yellowTitleText = l10n.prohibitedTime;
      } else {
        yellowTitleText = l10n.duhaTime;
      }
    } else if (currentPrayerType != null) {
      yellowTitleText =
          '${_getLocalizedPrayerName(l10n, currentPrayerType)} ${(prayerTimes?.currentPrayerEntity?.timeOnly ?? '--:--').toLocalizedNumber(context)}';
    } else {
      // Before Fajr or edge cases - show next prayer
      yellowTitleText =
          '${_getLocalizedPrayerName(l10n, nextPrayer?.type)} ${(nextPrayer?.timeOnly ?? '--:--').toLocalizedNumber(context)}';
    }
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(sixteenPx),
          image: DecorationImage(image: AssetImage(SvgPath.icMosqueBg), fit: BoxFit.contain),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(sixteenPx),
            gradient: LinearGradient(
              colors: [
                AppColor.homeAppBarBgColor.withValues(alpha: 0.85),
                AppColor.homeAppBarBgColor.withValues(alpha: 0.90),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: twelvePx, right: eightPx, top: sixteenPx, bottom: sixteenPx),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getHijriDate(context),
                            style: TextStyle(
                              fontSize: context.bodyLargeFontSize,
                              fontWeight: FontWeight.w600,
                              color: AppColor.white,
                            ),
                          ),
                          gapH4,

                          Text(
                            _getGregorianDate(context),
                            style: TextStyle(
                              fontSize: context.bodySmallFontSize,
                              fontWeight: FontWeight.w400,
                              color: AppColor.white.withValues(alpha: 0.8),
                            ),
                          ),
                          gapH12,

                          Text(
                            yellowTitleText,
                            style: TextStyle(
                              fontSize: context.headlineMediumFontSize + 10,
                              fontWeight: FontWeight.w700,
                              color: context.colors.salahColor,
                            ),
                          ),
                          gapH8,
                          // Iftar/Sahur countdown
                          _buildIftarSahurCountdown(context, l10n, prayerTimes),
                        ],
                      ),
                    ),
                    // Right: Circular countdown
                    Padding(
                      padding: EdgeInsets.only(top: twelvePx, left: sixteenPx),
                      child: _CircularCountdownWidget(
                        prayerTimes: prayerTimes,
                        countdownNotifier: countdownNotifier,
                        l10n: l10n,
                        getLocalizedPrayerName: _getLocalizedPrayerName,
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom section with prayer times
              Container(
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(sixteenPx),
                    bottomRight: Radius.circular(sixteenPx),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                      prayerTimes?.mainPrayers.asMap().entries.map((entry) {
                        final index = entry.key;
                        final prayer = entry.value;
                        final isFirst = index == 0;
                        final isLast = index == prayerTimes!.mainPrayers.length - 1;
                        return PrayerTimeItem(
                          name: _getLocalizedPrayerName(l10n, prayer.type),
                          time: prayer.timeOnly,
                          isActive: prayer.type == currentPrayerType,
                          isFirst: isFirst,
                          isLast: isLast,
                        );
                      }).toList() ??
                      [
                        PrayerTimeItem(name: l10n.fajr, time: '--:--', isActive: false, isFirst: true),
                        PrayerTimeItem(name: l10n.dhuhr, time: '--:--', isActive: false),
                        PrayerTimeItem(name: l10n.asr, time: '--:--', isActive: false),
                        PrayerTimeItem(name: l10n.maghrib, time: '--:--', isActive: false),
                        PrayerTimeItem(name: l10n.isha, time: '--:--', isActive: false, isLast: true),
                      ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getHijriDate(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    // Using the Kuwaiti algorithm for Hijri date conversion
    final jd = _gregorianToJulian(now.year, now.month, now.day);
    final hijri = _julianToHijri(jd);
    final monthNames = [
      l10n.muharram,
      l10n.safar,
      l10n.rabiAlAwwal,
      l10n.rabiAlThani,
      l10n.jumadaAlAwwal,
      l10n.jumadaAlThani,
      l10n.rajab,
      l10n.shaban,
      l10n.ramadan,
      l10n.shawwal,
      l10n.dhuAlQidah,
      l10n.dhuAlHijjah,
    ];
    final day = hijri['day'].toString().toLocalizedNumber(context);
    return '${monthNames[hijri['month']! - 1]} $day';
  }

  String _getGregorianDate(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();

    // Get localized day name
    final dayNames = [
      l10n.mondayFull,
      l10n.tuesdayFull,
      l10n.wednesdayFull,
      l10n.thursdayFull,
      l10n.fridayFull,
      l10n.saturdayFull,
      l10n.sundayFull,
    ];
    final dayName = dayNames[now.weekday - 1];

    // Get localized month name
    final monthNames = [
      l10n.januaryFull,
      l10n.februaryFull,
      l10n.marchFull,
      l10n.aprilFull,
      l10n.mayFull,
      l10n.juneFull,
      l10n.julyFull,
      l10n.augustFull,
      l10n.septemberFull,
      l10n.octoberFull,
      l10n.novemberFull,
      l10n.decemberFull,
    ];
    final monthName = monthNames[now.month - 1];

    // Localize day and year numbers
    final day = now.day.toString().toLocalizedNumber(context);
    final year = now.year.toString().toLocalizedNumber(context);

    return '$dayName, $monthName $day $year';
  }

  int _gregorianToJulian(int year, int month, int day) {
    if (month <= 2) {
      year -= 1;
      month += 12;
    }
    final a = (year / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (year + 4716)).floor() + (30.6001 * (month + 1)).floor() + day + b - 1524;
  }

  Map<String, int> _julianToHijri(int jd) {
    final l = jd - 1948440 + 10632;
    final n = ((l - 1) / 10631).floor();
    final l2 = l - 10631 * n + 354;
    final j =
        ((10985 - l2) / 5316).floor() * ((50 * l2 / 17719).floor()) + (l2 / 5670).floor() * ((43 * l2 / 15238).floor());
    final l3 =
        l2 - ((30 - j) / 15).floor() * ((17719 * j / 50).floor()) - (j / 16).floor() * ((15238 * j / 43).floor()) + 29;
    final month = ((24 * l3 / 709).floor());
    final day = l3 - ((709 * month / 24).floor());
    final year = 30 * n + j - 30;
    return {'year': year, 'month': month, 'day': day};
  }
}

/// Circular countdown widget that calculates time locally
class _CircularCountdownWidget extends StatelessWidget {
  final DailyPrayerTimes? prayerTimes;
  final ValueListenable<Duration> countdownNotifier;
  final AppLocalizations l10n;
  final String Function(AppLocalizations, PrayerType?) getLocalizedPrayerName;

  const _CircularCountdownWidget({
    required this.prayerTimes,
    required this.countdownNotifier,
    required this.l10n,
    required this.getLocalizedPrayerName,
  });

  /// Calculate progress based on elapsed time since current prayer started
  double _calculateProgress() {
    final times = prayerTimes;
    if (times == null) {
      return 0.0;
    }

    final nextPrayerTime = times.nextPrayerEntity?.time;
    if (nextPrayerTime == null) {
      return 0.0;
    }

    final now = DateTime.now();

    // Check if we're in Duha time window (between sunrise and dhuhr)
    final sunriseStored = times.sunrise.time;
    final dhuhrStored = times.dhuhr.time;
    final todayDate = DateTime(now.year, now.month, now.day);
    final sunriseToday = DateTime(
      todayDate.year,
      todayDate.month,
      todayDate.day,
      sunriseStored.hour,
      sunriseStored.minute,
      sunriseStored.second,
    );
    final dhuhrToday = DateTime(
      todayDate.year,
      todayDate.month,
      todayDate.day,
      dhuhrStored.hour,
      dhuhrStored.minute,
      dhuhrStored.second,
    );

    // If we're in Duha window (sunrise to dhuhr), calculate progress from sunrise to dhuhr
    if (now.isAfter(sunriseToday) && now.isBefore(dhuhrToday)) {
      final totalDuration = dhuhrToday.difference(sunriseToday).inSeconds;
      final elapsedDuration = now.difference(sunriseToday).inSeconds;
      if (totalDuration <= 0) return 0.0;
      return (elapsedDuration / totalDuration).clamp(0.0, 1.0);
    }

    // Get the current prayer start time
    DateTime? currentPrayerTime;
    switch (times.currentPrayer) {
      case PrayerType.fajr:
        currentPrayerTime = times.fajr.time;
        break;
      case PrayerType.dhuhr:
        currentPrayerTime = times.dhuhr.time;
        break;
      case PrayerType.asr:
        currentPrayerTime = times.asr.time;
        break;
      case PrayerType.maghrib:
        currentPrayerTime = times.maghrib.time;
        break;
      case PrayerType.isha:
        currentPrayerTime = times.isha.time;
        break;
      default:
        // Before Fajr or sunrise/sunset - use previous day's Isha as reference
        currentPrayerTime = times.isha.time.subtract(const Duration(days: 1));
    }

    // Create DateTime objects for today using just time components
    final currentPrayerToday = DateTime(
      todayDate.year,
      todayDate.month,
      todayDate.day,
      currentPrayerTime.hour,
      currentPrayerTime.minute,
      currentPrayerTime.second,
    );

    // For next prayer, check if it's tomorrow (e.g., Fajr after Isha)
    DateTime nextPrayerToday;
    if (times.currentPrayer == PrayerType.isha) {
      // Next is Fajr tomorrow
      nextPrayerToday = DateTime(
        todayDate.year,
        todayDate.month,
        todayDate.day + 1,
        nextPrayerTime.hour,
        nextPrayerTime.minute,
        nextPrayerTime.second,
      );
    } else {
      nextPrayerToday = DateTime(
        todayDate.year,
        todayDate.month,
        todayDate.day,
        nextPrayerTime.hour,
        nextPrayerTime.minute,
        nextPrayerTime.second,
      );
    }

    final totalDuration = nextPrayerToday.difference(currentPrayerToday).inSeconds;
    final elapsedDuration = now.difference(currentPrayerToday).inSeconds;

    if (totalDuration <= 0) {
      return 0.0;
    }

    final progress = (elapsedDuration / totalDuration).clamp(0.0, 1.0);

    return progress;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Duration>(
      valueListenable: countdownNotifier,
      builder: (context, countdown, child) {
        final progress = _calculateProgress();

        final hours = countdown.inHours;
        final minutes = countdown.inMinutes.remainder(60);
        final seconds = countdown.inSeconds.remainder(60);
        final countdownText =
            '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

        // Always use white color for the circle
        const foregroundColor = AppColor.white;

        return CustomPaint(
          size: const Size(120, 120),
          painter: CircularCountdownPainter(
            progress: progress,
            backgroundColor: AppColor.white.withValues(alpha: 0.2),
            foregroundColor: foregroundColor,
          ),
          child: SizedBox(
            width: 120,
            height: 120,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  getLocalizedPrayerName(l10n, prayerTimes?.nextPrayerEntity?.type),
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppColor.white,
                  ),
                ),
                Text(
                  l10n.upcoming,
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    fontWeight: FontWeight.w400,
                    color: AppColor.white.withValues(alpha: 0.8),
                  ),
                ),
                gapH4,
                Text(
                  countdownText.toLocalizedNumber(context),
                  style: TextStyle(
                    fontSize: context.bodyLargeFontSize,
                    fontWeight: FontWeight.w700,
                    color: AppColor.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
