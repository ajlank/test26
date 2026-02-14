import 'dart:async';

import 'package:flutter/material.dart';

import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class RamadanCountdownWidget extends StatefulWidget {
  const RamadanCountdownWidget({super.key});

  @override
  State<RamadanCountdownWidget> createState() => _RamadanCountdownWidgetState();
}

class _RamadanCountdownWidgetState extends State<RamadanCountdownWidget> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;
  bool _isRamadan = false;

  // Ramadan 2025 dates (approximate - based on lunar calendar)
  // Ramadan 1446 AH starts approximately March 1, 2025
  static final DateTime _ramadanStart = DateTime(2025, 3, 1);
  static final DateTime _ramadanEnd = DateTime(2025, 3, 30);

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

    if (now.isBefore(_ramadanStart)) {
      // Before Ramadan - countdown to Ramadan
      _isRamadan = false;
      _remainingTime = _ramadanStart.difference(now);
    } else if (now.isAfter(_ramadanEnd)) {
      // After Ramadan - countdown to next Ramadan (approximate)
      _isRamadan = false;
      final nextRamadan = DateTime(_ramadanStart.year + 1, 2, 19);
      _remainingTime = nextRamadan.difference(now);
    } else {
      // During Ramadan
      _isRamadan = true;
      _remainingTime = _ramadanEnd.difference(now);
    }

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = context.textTheme;
    final AppLocalizations l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(twentyPx),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.homeAppBarBgColor,
            AppColor.homeAppBarBgColor.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: radius16,
      ),
      child: Column(
        children: [
          // Title
          Text(
            _isRamadan ? l10n.ramadanMubarak : l10n.ramadanCountdown,
            style: textTheme.titleLarge?.copyWith(
              color: AppColor.white,
              fontWeight: FontWeight.bold,
              fontSize: context.headlineMediumFontSize,
            ),
          ),
          gapH8,
          Text(
            _isRamadan ? l10n.ramadanEndsIn : l10n.ramadanStartsIn,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColor.white.withValues(alpha: 0.8),
              fontSize: context.bodyMediumFontSize,
            ),
          ),
          gapH20,
          // Countdown boxes
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CountdownBox(
                value: _remainingTime.inDays.toString().padLeft(2, '0'),
                label: l10n.days,
              ),
              gapW12,
              _CountdownBox(
                value: (_remainingTime.inHours % 24).toString().padLeft(2, '0'),
                label: l10n.hours,
              ),
              gapW12,
              _CountdownBox(
                value: (_remainingTime.inMinutes % 60).toString().padLeft(
                  2,
                  '0',
                ),
                label: l10n.minutes,
              ),
              gapW12,
              _CountdownBox(
                value: (_remainingTime.inSeconds % 60).toString().padLeft(
                  2,
                  '0',
                ),
                label: l10n.seconds,
              ),
            ],
          ),
          if (_isRamadan) ...[
            gapH16,
            Text(
              '${l10n.day} ${DateTime.now().difference(_ramadanStart).inDays + 1} ${l10n.ofRamadan}',
              style: textTheme.bodyLarge?.copyWith(
                color: AppColor.white,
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

class _CountdownBox extends StatelessWidget {
  final String value;
  final String label;

  const _CountdownBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = context.textTheme;

    return Container(
      width: sixtyPx,
      padding: const EdgeInsets.symmetric(vertical: twelvePx),
      decoration: BoxDecoration(
        color: AppColor.white.withValues(alpha: 0.2),
        borderRadius: radius12,
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.headlineMedium?.copyWith(
              color: AppColor.white,
              fontWeight: FontWeight.bold,
              fontSize: context.headlineLargeFontSize,
            ),
          ),
          gapH4,
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: AppColor.white.withValues(alpha: 0.8),
              fontSize: context.labelExtraSmallFontSize,
            ),
          ),
        ],
      ),
    );
  }
}
