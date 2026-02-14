import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';
import 'package:one_ummah/features/qiblah/presentation/pages/qiblah_compass_page.dart';

class HomeQiblahCard extends StatelessWidget {
  final QiblahDirection? direction;
  final double? compassHeading;

  const HomeQiblahCard({super.key, this.direction, this.compassHeading});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.navigatorPush(const QiblahCompassPage()),
      child: Container(
        margin: const EdgeInsets.only(top: twelvePx),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [const Color(0xFF1A5F7A), const Color(0xFF159895)],
          ),
          borderRadius: radius16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _HeaderRow(),
            _QiblahContent(
              direction: direction,
              compassHeading: compassHeading,
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        fourteenPx,
        fourteenPx,
        fourteenPx,
        twelvePx,
      ),
      child: Row(
        children: [
          Container(
            padding: padding6,
            decoration: BoxDecoration(
              color: AppColor.white.withValues(alpha: 0.2),
              borderRadius: radius8,
            ),
            child: const Icon(
              Icons.explore,
              color: AppColor.white,
              size: twentyPx,
            ),
          ),
          gapW8,
          Text(
            'Qiblah Direction',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColor.white,
              fontSize: sixteenPx,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColor.white,
            size: sixteenPx,
          ),
        ],
      ),
    );
  }
}

class _QiblahContent extends StatelessWidget {
  final QiblahDirection? direction;
  final double? compassHeading;

  const _QiblahContent({this.direction, this.compassHeading});

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      margin: const EdgeInsets.fromLTRB(tenPx, 0, tenPx, tenPx),
      padding: padding14,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius12,
      ),
      child: Row(
        children: [
          _MiniCompass(
            bearing: direction?.bearingToKaaba ?? 0,
            heading: compassHeading ?? 0,
          ),
          gapW16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.explore_outlined,
                      color: AppColor.primaryColorLight100,
                      size: sixteenPx,
                    ),
                    gapW4,
                    Text(
                      'Bearing',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: themeColor.subTitleColor,
                        fontSize: twelvePx,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      direction != null
                          ? '${direction!.formattedBearing} ${direction!.cardinalDirection}'
                          : '--',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: themeColor.titleColor,
                        fontSize: fourteenPx,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                gapH8,
                Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      color: AppColor.primaryColorLight100,
                      size: sixteenPx,
                    ),
                    gapW4,
                    Text(
                      'Distance',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: themeColor.subTitleColor,
                        fontSize: twelvePx,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      direction?.formattedDistance ?? '--',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: themeColor.titleColor,
                        fontSize: fourteenPx,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniCompass extends StatelessWidget {
  final double bearing;
  final double heading;

  const _MiniCompass({required this.bearing, required this.heading});

  @override
  Widget build(BuildContext context) {
    final qiblahOffset = bearing - heading;

    return SizedBox(
      width: seventyPx,
      height: seventyPx,
      child: CustomPaint(
        painter: _MiniCompassPainter(
          rotation: -heading,
          qiblahOffset: qiblahOffset,
        ),
      ),
    );
  }
}

class _MiniCompassPainter extends CustomPainter {
  final double rotation;
  final double qiblahOffset;

  _MiniCompassPainter({required this.rotation, required this.qiblahOffset});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final bgPaint = Paint()
      ..color = const Color(0xFFF5E6D3)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, bgPaint);

    final borderPaint = Paint()
      ..color = const Color(0xFF8B7355)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(center, radius, borderPaint);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation * math.pi / 180);
    canvas.translate(-center.dx, -center.dy);

    final directions = ['N', 'E', 'S', 'W'];
    for (int i = 0; i < 4; i++) {
      final angle = i * 90 * math.pi / 180;
      final pos = Offset(
        center.dx + radius * 0.65 * math.cos(angle - math.pi / 2),
        center.dy + radius * 0.65 * math.sin(angle - math.pi / 2),
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: directions[i],
          style: TextStyle(
            color: i == 0 ? const Color(0xFFC62828) : const Color(0xFF2C1810),
            fontSize: radius * 0.28,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(pos.dx - textPainter.width / 2, pos.dy - textPainter.height / 2),
      );
    }

    canvas.restore();

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(qiblahOffset * math.pi / 180);
    canvas.translate(-center.dx, -center.dy);

    final arrowPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(center.dx, center.dy - radius * 0.75);
    path.lineTo(center.dx - radius * 0.12, center.dy - radius * 0.45);
    path.lineTo(center.dx + radius * 0.12, center.dy - radius * 0.45);
    path.close();

    canvas.drawPath(path, arrowPaint);

    canvas.restore();

    final centerPaint = Paint()
      ..color = const Color(0xFF8B6914)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.1, centerPaint);
  }

  @override
  bool shouldRepaint(covariant _MiniCompassPainter oldDelegate) {
    return oldDelegate.rotation != rotation ||
        oldDelegate.qiblahOffset != qiblahOffset;
  }
}
