import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/animation_constants.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/number_utility.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/widgets/animated_flip_counter.dart';

/// A Ramadan countdown widget for the home page with animated flip clock seconds.
class HomeRamadanCountdownWidget extends StatefulWidget {
  const HomeRamadanCountdownWidget({super.key});

  @override
  State<HomeRamadanCountdownWidget> createState() =>
      _HomeRamadanCountdownWidgetState();
}

class _HomeRamadanCountdownWidgetState
    extends State<HomeRamadanCountdownWidget> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;
  bool _isRamadan = false;
  bool _shouldShow = false;

  @override
  void initState() {
    super.initState();
    _calculateCountdown();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _calculateCountdown();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _calculateCountdown() {
    final now = DateTime.now();
    final hijri = HijriCalendar.now();

    // Check if currently Ramadan (Hijri month 9)
    _isRamadan = hijri.hMonth == 9;

    // Get Ramadan dates
    final ramadanStart = _getRamadanStartDate(hijri);
    final ramadanEnd = _getRamadanEndDate(hijri);

    // Calculate visibility (show 60 days before, hide 7 days after)
    final daysUntilStart = ramadanStart.difference(now).inDays;
    final daysSinceEnd = now.difference(ramadanEnd).inDays;
    _shouldShow = daysUntilStart <= 60 && daysSinceEnd <= 7;

    // Calculate remaining time
    if (_isRamadan) {
      // During Ramadan: countdown to end
      _remainingTime = ramadanEnd.difference(now);
    } else if (now.isBefore(ramadanStart)) {
      // Before Ramadan: countdown to start
      _remainingTime = ramadanStart.difference(now);
    } else {
      // After Ramadan: countdown to next year's Ramadan
      final nextRamadanStart = _getNextRamadanStartDate(hijri);
      _remainingTime = nextRamadanStart.difference(now);
    }

    if (_remainingTime.isNegative) {
      _remainingTime = Duration.zero;
    }

    if (mounted) {
      setState(() {});
    }
  }

  DateTime _getRamadanStartDate(HijriCalendar hijri) {
    int targetYear = hijri.hYear;

    // If we're past Ramadan this year, target next year
    if (hijri.hMonth > 9) {
      targetYear++;
    }

    return hijri.hijriToGregorian(targetYear, 9, 1);
  }

  DateTime _getRamadanEndDate(HijriCalendar hijri) {
    int targetYear = hijri.hYear;

    // If we're past Ramadan this year, target next year
    if (hijri.hMonth > 9) {
      targetYear++;
    }

    // Ramadan is typically 29 or 30 days, use start of Shawwal minus 1
    final shawwalStart = hijri.hijriToGregorian(targetYear, 10, 1);
    return shawwalStart.subtract(const Duration(days: 1));
  }

  DateTime _getNextRamadanStartDate(HijriCalendar hijri) {
    return hijri.hijriToGregorian(hijri.hYear + 1, 9, 1);
  }

  int? _getCurrentRamadanDay() {
    if (!_isRamadan) return null;
    return HijriCalendar.now().hDay;
  }

  @override
  Widget build(BuildContext context) {
    // Don't show if outside visibility window
    if (!_shouldShow) {
      return const SizedBox.shrink();
    }

    final TextTheme textTheme = context.textTheme;
    final AppLocalizations l10n = context.l10n;
    final themeColor = context.colors;
    final currentDay = _getCurrentRamadanDay();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(twentyPx),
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
          // Title
          Text(
            _isRamadan ? l10n.ramadanMubarak : l10n.ramadanCountdown,
            style: textTheme.titleLarge?.copyWith(
              color: themeColor.textPrimaryColor,
              fontWeight: FontWeight.bold,
              fontSize: context.headlineMediumFontSize,
            ),
          ),
          gapH8,
          Text(
            _isRamadan ? l10n.ramadanEndsIn : l10n.ramadanStartsIn,
            style: textTheme.bodyMedium?.copyWith(
              color: themeColor.textSecondaryColor,
              fontSize: context.bodyMediumFontSize,
            ),
          ),
          gapH20,

          // Countdown boxes with animated flip counter
          Row(
            children: [
              Expanded(
                child: _CountdownUnit(
                  value: _remainingTime.inDays,
                  label: l10n.days,
                ),
              ),
              gapW8,
              Expanded(
                child: _CountdownUnit(
                  value: _remainingTime.inHours % 24,
                  label: l10n.hours,
                ),
              ),
              gapW8,
              Expanded(
                child: _CountdownUnit(
                  value: _remainingTime.inMinutes % 60,
                  label: l10n.minutes,
                ),
              ),
              gapW8,
              Expanded(
                child: _CountdownUnit(
                  value: _remainingTime.inSeconds % 60,
                  label: l10n.seconds,
                ),
              ),
            ],
          ),

          // Show current day during Ramadan
          if (_isRamadan && currentDay != null) ...[
            gapH16,
            Text(
              '${l10n.day} ${currentDay.toLocalizedString(context)} ${l10n.ofRamadan}',
              style: textTheme.bodyLarge?.copyWith(
                color: themeColor.textPrimaryColor,
                fontWeight: FontWeight.w600,
                fontSize: context.bodyLargeFontSize,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Animated countdown unit with flip animation
class _CountdownUnit extends StatelessWidget {
  final int value;
  final String label;

  const _CountdownUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = context.textTheme;
    final themeColor = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: twelvePx),
      decoration: BoxDecoration(
        color: AppColor.primaryColorLight10,
        borderRadius: BorderRadius.circular(eightPx),
      ),
      child: Column(
        children: [
          AnimatedFlipCounter(
            value: value,
            wholeDigits: 2,
            duration: AnimationDurations.normal,
            curve: Curves.easeOut,
            textStyle: textTheme.headlineMedium?.copyWith(
              color: AppColor.primaryColorLight100,
              fontWeight: FontWeight.bold,
              fontSize: context.headlineLargeFontSize,
            ),
            digitBuilder: (digit) => NumberConverter.convertNumber(
              number: '$digit',
              locale: context.l10n.localeName,
            ),
          ),
          gapH4,
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: themeColor.textSecondaryColor,
              fontSize: context.labelExtraSmallFontSize,
            ),
          ),
        ],
      ),
    );
  }
}
