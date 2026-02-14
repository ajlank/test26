import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class PrayerProgressCard extends StatelessWidget {
  final int completedPrayers;
  final int totalPrayers;

  const PrayerProgressCard({
    super.key,
    required this.completedPrayers,
    required this.totalPrayers,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final progress = totalPrayers > 0 ? completedPrayers / totalPrayers : 0.0;

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
        border: Border.all(color: themeColor.borderColor, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: AspectRatio(
          aspectRatio: 1,
          child: CustomPaint(
            painter: _CircularProgressPainter(
              progress: progress,
              backgroundColor: themeColor.primaryColor20,
              progressColor: themeColor.primaryColor,
              strokeWidth: sixteenPx,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$completedPrayers/$totalPrayers',
                    style: textTheme.titleMedium?.copyWith(
                      color: themeColor.titleColor,
                      fontSize: context.headlineLargeFontSize,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    l10n.prayed,
                    style: textTheme.bodySmall?.copyWith(
                      color: themeColor.subTitleColor,
                      fontSize: context.labelExtraSmallFontSize,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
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
