import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class CurrentPrayerStatusCard extends StatelessWidget {
  final String prayerName;
  final String prayerTime;
  final String nextPrayer;
  final String countdown;
  final int completedPrayers;
  final int totalPrayers;

  const CurrentPrayerStatusCard({
    super.key,
    required this.prayerName,
    required this.prayerTime,
    required this.nextPrayer,
    required this.countdown,
    required this.completedPrayers,
    required this.totalPrayers,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;

    return Container(
      padding: padding10,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColor.homeAppBarBgColor, // Dark (original)
            Color(0xFF66BB6A), // Light green
          ],
        ),
        borderRadius: radius16,
        border: Border.all(color: themeColor.borderColor, width: 1),
      ),
      child: Row(
        children: [
          // Left side: Current prayer info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: tenPx),
              child: _buildCurrentPrayerSection(context),
            ),
          ),
          gapW8,
          // Right side: Progress circle
          _buildProgressSection(context),
        ],
      ),
    );
  }

  Widget _buildCurrentPrayerSection(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Now label
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: tenPx,
            vertical: twoPx,
          ),
          decoration: BoxDecoration(
            color: themeColor.primaryColor10,
            borderRadius: radius6,
          ),
          child: Text(
            l10n.nowLabel,
            style: textTheme.bodySmall?.copyWith(
              color: themeColor.primaryColor,
              fontSize: context.labelExtraSmallFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        gapH4,
        // Prayer name with icon
        Row(
          children: [
            Text(
              prayerName,
              style: textTheme.titleMedium?.copyWith(
                color: AppColor.white,
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
            gapW4,
            _getPrayerIcon(prayerName),
          ],
        ),
        gapH2,
        // Prayer time
        Text(
          prayerTime.toLocalizedNumber(context),
          style: textTheme.headlineMedium?.copyWith(
            color: AppColor.white,
            fontSize: context.headlineMediumFontSize,
            fontWeight: FontWeight.w700,
          ),
        ),
        gapH4,
        // Next prayer countdown
        Text(
          l10n.nextPrayerIn(nextPrayer, countdown).toLocalizedNumber(context),
          style: textTheme.bodySmall?.copyWith(
            color: AppColor.white,
            fontSize: context.labelExtraSmallFontSize,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSection(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final progress = totalPrayers > 0 ? completedPrayers / totalPrayers : 0.0;

    return Padding(
      padding: const EdgeInsets.only(right: eightPx),
      child: SizedBox(
        width: 85,
        height: 85,
        child: CustomPaint(
          painter: _CircularProgressPainter(
            progress: progress,
            backgroundColor: themeColor.primaryColor20,
            progressColor: themeColor.primaryColor,
            strokeWidth: eightPx,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$completedPrayers/$totalPrayers'.toLocalizedNumber(context),
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColor.white,
                    fontSize: context.bodyMediumFontSize,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.prayed,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColor.white,
                    fontSize: context.labelExtraSmallFontSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getPrayerIcon(String prayerName) {
    String iconPath;
    switch (prayerName.toLowerCase()) {
      case 'fajr':
      case 'ফজর':
        iconPath = SvgPath.icColorFajr;
        break;
      case 'duha':
      case 'দুহা':
        iconPath = SvgPath.icColorDhuhr;
        break;
      case 'dhuhur':
      case 'dhuhr':
      case 'যোহর':
        iconPath = SvgPath.icColorDhuhr;
        break;
      case 'asr':
      case 'আসর':
        iconPath = SvgPath.icColorAsr;
        break;
      case 'maghrib':
      case 'মাগরিব':
        iconPath = SvgPath.icColorMaghrib;
        break;
      case 'isha':
      case 'ইশা':
        iconPath = SvgPath.icColorIsha;
        break;
      default:
        iconPath = SvgPath.icColorDhuhr;
    }
    return SvgImage(iconPath, width: eighteenPx, height: eighteenPx);
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;

  _CircularProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // Start from top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor;
  }
}
