import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_screen.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/test_drawer/test_drawer.dart';
import 'package:one_ummah/features/test_home/features_screen.dart';

import 'package:one_ummah/shared/components/app_bars/custom_app_bar/custom_app_bar.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class TestHome extends StatelessWidget {
  const TestHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      drawer: const TestDrawer(),
      appBar: CustomAppBar(
        title: '',
        isRoot: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        showBorder: false,
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: SvgImage(
                  SvgPath.icThreeBarMenu,
                  color: context.colors.textPrimaryColor,
                  width: 34,
                  height: 34,
                ),
              ),
            );
          },
        ),
        actions: [_LocationSelectorButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            _SalahTimeCard(),
            const SizedBox(height: 16),
            // const NotificationBannerCard(),
            const SizedBox(height: 20),
            const FeaturesSection(),
          ],
        ),
      ),
    );
  }
}

class _LocationSelectorButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(twentyPx),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgImage(SvgPath.icLocationPin, width: 16, height: 16),
          const SizedBox(width: 4),
          Text(
            'Dhaka, Bangladesh',
            style: TextStyle(
              fontSize: context.labelSmallFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.textPrimaryColorLight,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.keyboard_arrow_down,
            size: 16,
            color: AppColor.textPrimaryColorLight,
          ),
        ],
      ),
    );
  }
}

class _SalahTimeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        image: const DecorationImage(
          image: AssetImage('assets/images/mosque_pattern_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(
            colors: [
              const Color(0xFF1B7A5E).withValues(alpha: 0.85),
              const Color(0xFF1B7A5E).withValues(alpha: 0.90),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(children: [_CardTopSection(), _PrayerTimesRow()]),
      ),
    );
  }
}

class _CardTopSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 8, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _DateAndPrayerInfo()),
          _CountdownCircle(),
        ],
      ),
    );
  }
}

class _DateAndPrayerInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Sha'ban 13",
          style: TextStyle(
            fontSize: context.bodyLargeFontSize,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Sunday, February 1 2026',
          style: TextStyle(
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Dhuhr 12:12',
          style: TextStyle(
            fontSize: context.headlineMediumFontSize + 10,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFFFC727),
          ),
        ),
        const SizedBox(height: 8),
        _IftarCountdownBadge(),
      ],
    );
  }
}

class _IftarCountdownBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 6, right: 10, bottom: 4, left: 3.5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgImage(
            SvgPath.icTodaysDuaIcon,
            width: 16,
            height: 16,
            color: Colors.white.withValues(alpha: 0.9),
          ),
          const SizedBox(width: 6),
          Text(
            'Iftar after 2:49 mins',
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountdownCircle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, left: 16),
      child: SizedBox(
        width: 120,
        height: 120,
        child: Stack(
          children: [
            CustomPaint(
              size: const Size(120, 120),
              painter: _CountdownRingPainter(
                progressValue: 0.4,
                trackColor: Colors.white.withValues(alpha: 0.2),
                progressColor: Colors.white,
                strokeWidth: 8,
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Asr',
                    style: TextStyle(
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Upcoming',
                    style: TextStyle(
                      fontSize: context.labelExtraSmallFontSize,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '00:24:27',
                    style: TextStyle(
                      fontSize: context.bodyLargeFontSize,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountdownRingPainter extends CustomPainter {
  final double progressValue;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  _CountdownRingPainter({
    required this.progressValue,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerPoint = Offset(size.width / 2, size.height / 2);
    final circleRadius = (size.width - strokeWidth) / 2;

    // Background track
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(centerPoint, circleRadius, trackPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const startingAngle = -90.0 * (3.14159265359 / 180.0);
    final sweepingAngle = 360.0 * progressValue * (3.14159265359 / 180.0);

    canvas.drawArc(
      Rect.fromCircle(center: centerPoint, radius: circleRadius),
      startingAngle,
      sweepingAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CountdownRingPainter oldDelegate) =>
      oldDelegate.progressValue != progressValue;
}

class _TrianglePointer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(24, 12),
      painter: _TrianglePainter(color: const Color(0xFF1B7A5E)),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;

  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2 - 12, 0) // Top left
      ..lineTo(size.width / 2 + 12, 0) // Top right
      ..lineTo(size.width / 2, size.height) // Bottom center (point)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TrianglePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _PrayerTimesRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          _SinglePrayerTime(
            prayerName: 'Fajr',
            prayerTime: '05:21',
            isCurrentPrayer: false,
            isFirstItem: true,
          ),

          _SinglePrayerTime(
            prayerName: 'Dhuhr',
            prayerTime: '12:12',
            isCurrentPrayer: true,
          ),
          _SinglePrayerTime(
            prayerName: 'Asr',
            prayerTime: '03:22',
            isCurrentPrayer: false,
          ),
          _SinglePrayerTime(
            prayerName: 'Maghrib',
            prayerTime: '05:44',
            isCurrentPrayer: false,
          ),
          _SinglePrayerTime(
            prayerName: 'Isha',
            prayerTime: '07:02',
            isCurrentPrayer: false,
            isLastItem: true,
          ),
        ],
      ),
    );
  }
}

class _SinglePrayerTime extends StatelessWidget {
  final String prayerName;
  final String prayerTime;
  final bool isCurrentPrayer;
  final bool isFirstItem;
  final bool isLastItem;

  const _SinglePrayerTime({
    required this.prayerName,
    required this.prayerTime,
    required this.isCurrentPrayer,
    this.isFirstItem = false,
    this.isLastItem = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            width: 80,
            decoration: BoxDecoration(
              color: isCurrentPrayer
                  ? const Color(0xFF1B7A5E).withValues(alpha: 0.1)
                  : Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: isFirstItem
                    ? const Radius.circular(16)
                    : Radius.zero,
                bottomRight: isLastItem
                    ? const Radius.circular(16)
                    : Radius.zero,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  prayerName,
                  style: TextStyle(
                    fontSize: context.labelSmallFontSize,
                    fontWeight: isCurrentPrayer
                        ? FontWeight.w600
                        : FontWeight.w500,
                    color: isCurrentPrayer
                        ? Colors.black
                        : AppColor.textPrimaryColorLight.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  prayerTime,
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    fontWeight: FontWeight.w600,
                    color: isCurrentPrayer
                        ? const Color(0xFF1B7A5E)
                        : AppColor.textPrimaryColorLight,
                  ),
                ),
              ],
            ),
          ),
          if (isCurrentPrayer)
            Positioned(bottom: 55, child: _TrianglePointer()),
        ],
      ),
    );
  }
}

class _FinancialAssistanceCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // color: const Color(0xFFDCE9E4), // full card background
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                SvgImage(
                  SvgPath.icBell,
                  color: const Color(0xFF1B7A5E),
                  width: 20,
                ),
                const SizedBox(width: 8),
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD93025),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'আর্থিক সহায়তার আহ্বান',
                    style: TextStyle(
                      fontSize: context.bodyMediumFontSize,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1B7A5E),
                    ),
                  ),
                ),
                Icon(
                  Icons.close,
                  size: 20,
                  color: const Color(0xFF1B7A5E).withOpacity(0.6),
                ),
              ],
            ),
          ),

          // Body text
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: context.bodySmallFontSize,
                  color: Colors.black87,
                  height: 1.4,
                  fontFamily: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.fontFamily,
                ),
                children: const [
                  TextSpan(text: 'আসসালামু আলাইকুম, সম্মানিত ভাই/বোন,\n'),
                  TextSpan(
                    text: 'দেশের চলমান পরিস্থিতির কারণে আর্থিক সংকটে রয়েছে\n',
                  ),
                  TextSpan(text: "IRD'র সমস্ত দী... "),
                  TextSpan(
                    text: 'আরো দেখুন',
                    style: TextStyle(
                      color: Color(0xFF1B7A5E),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
