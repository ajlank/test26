import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/features/qiblah/presentation/theme/qiblah_compass_colors.dart';

class QiblahCompassWidget extends StatelessWidget {
  final double compassHeading;
  final double qiblahBearing;
  final bool isAligned;
  final double size;

  const QiblahCompassWidget({
    super.key,
    required this.compassHeading,
    required this.qiblahBearing,
    this.isAligned = false,
    this.size = 280,
  });

  @override
  Widget build(BuildContext context) {
    final qiblahOffset = qiblahBearing - compassHeading;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _CompassShadow(size: size),
          _CompassBase(size: size),
          _CompassRose(size: size * 0.85, rotation: -compassHeading),
          _QiblahIndicator(
            size: size * 0.75,
            rotation: qiblahOffset,
            isAligned: isAligned,
          ),
          _CompassCenter(size: size * 0.15),
          _CompassGlassOverlay(size: size * 0.9),
        ],
      ),
    );
  }
}

class _CompassShadow extends StatelessWidget {
  final double size;

  const _CompassShadow({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
    );
  }
}

class _CompassBase extends StatelessWidget {
  final double size;

  const _CompassBase({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            QiblahCompassColors.darkBrown,
            QiblahCompassColors.veryDarkBrown,
            QiblahCompassColors.nearlyBlack,
          ],
        ),
        border: Border.all(color: QiblahCompassColors.mediumBrown, width: 4),
        boxShadow: [
          BoxShadow(
            color: QiblahCompassColors.mediumBrown.withValues(alpha: 0.5),
            blurRadius: 2,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Container(
        margin: padding8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              QiblahCompassColors.darkerBrown,
              QiblahCompassColors.deepBrown,
            ],
          ),
          border: Border.all(color: QiblahCompassColors.lightBrown, width: 2),
        ),
      ),
    );
  }
}

class _CompassRose extends StatelessWidget {
  final double size;
  final double rotation;

  const _CompassRose({required this.size, required this.rotation});

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: rotation / 360,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _CompassRosePainter()),
      ),
    );
  }
}

class _CompassRosePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    _drawCompassCircle(canvas, center, radius);
    _drawDegreeMarks(canvas, center, radius);
    _drawCardinalDirections(canvas, center, radius);
    _drawInterCardinalDirections(canvas, center, radius);
  }

  void _drawCompassCircle(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = QiblahCompassColors.cream
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, paint);

    final borderPaint = Paint()
      ..color = QiblahCompassColors.beige
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, radius, borderPaint);
  }

  void _drawDegreeMarks(Canvas canvas, Offset center, double radius) {
    final majorPaint = Paint()
      ..color = QiblahCompassColors.veryDarkBrown
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final minorPaint = Paint()
      ..color = QiblahCompassColors.darkerBrown
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 360; i += 5) {
      final isMajor = i % 30 == 0;
      final isCardinal = i % 90 == 0;

      if (isCardinal) continue;

      final paint = isMajor ? majorPaint : minorPaint;
      final length = isMajor ? radius * 0.1 : radius * 0.05;

      final angle = i * math.pi / 180;
      final outer = Offset(
        center.dx + radius * 0.92 * math.cos(angle - math.pi / 2),
        center.dy + radius * 0.92 * math.sin(angle - math.pi / 2),
      );
      final inner = Offset(
        center.dx + (radius * 0.92 - length) * math.cos(angle - math.pi / 2),
        center.dy + (radius * 0.92 - length) * math.sin(angle - math.pi / 2),
      );

      canvas.drawLine(outer, inner, paint);
    }
  }

  void _drawCardinalDirections(Canvas canvas, Offset center, double radius) {
    final directions = ['N', 'E', 'S', 'W'];
    const colors = [
      QiblahCompassColors.red,
      QiblahCompassColors.veryDarkBrown,
      QiblahCompassColors.veryDarkBrown,
      QiblahCompassColors.veryDarkBrown,
    ];

    for (int i = 0; i < 4; i++) {
      final angle = i * 90 * math.pi / 180;
      final pos = Offset(
        center.dx + radius * 0.75 * math.cos(angle - math.pi / 2),
        center.dy + radius * 0.75 * math.sin(angle - math.pi / 2),
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: directions[i],
          style: TextStyle(
            color: colors[i],
            fontSize: radius * 0.18,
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

      final markPaint = Paint()
        ..color = colors[i]
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke;

      final outer = Offset(
        center.dx + radius * 0.92 * math.cos(angle - math.pi / 2),
        center.dy + radius * 0.92 * math.sin(angle - math.pi / 2),
      );
      final inner = Offset(
        center.dx + radius * 0.82 * math.cos(angle - math.pi / 2),
        center.dy + radius * 0.82 * math.sin(angle - math.pi / 2),
      );

      canvas.drawLine(outer, inner, markPaint);
    }
  }

  void _drawInterCardinalDirections(
    Canvas canvas,
    Offset center,
    double radius,
  ) {
    final directions = ['NE', 'SE', 'SW', 'NW'];

    for (int i = 0; i < 4; i++) {
      final angle = (45 + i * 90) * math.pi / 180;
      final pos = Offset(
        center.dx + radius * 0.75 * math.cos(angle - math.pi / 2),
        center.dy + radius * 0.75 * math.sin(angle - math.pi / 2),
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: directions[i],
          style: TextStyle(
            color: QiblahCompassColors.darkerBrown,
            fontSize: radius * 0.1,
            fontWeight: FontWeight.w600,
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
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _QiblahIndicator extends StatelessWidget {
  final double size;
  final double rotation;
  final bool isAligned;

  const _QiblahIndicator({
    required this.size,
    required this.rotation,
    required this.isAligned,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: rotation / 360,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _QiblahIndicatorPainter(isAligned: isAligned),
        ),
      ),
    );
  }
}

class _QiblahIndicatorPainter extends CustomPainter {
  final bool isAligned;

  _QiblahIndicatorPainter({required this.isAligned});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final color = isAligned
        ? AppColor.primaryColorLight100
        : QiblahCompassColors.gold;
    final glowColor = isAligned
        ? AppColor.primaryColorLight100.withValues(alpha: 0.5)
        : QiblahCompassColors.gold.withValues(alpha: 0.3);

    if (isAligned) {
      final glowPaint = Paint()
        ..color = glowColor
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

      final path = Path();
      path.moveTo(center.dx, center.dy - radius * 0.9);
      path.lineTo(center.dx - radius * 0.08, center.dy - radius * 0.6);
      path.lineTo(center.dx + radius * 0.08, center.dy - radius * 0.6);
      path.close();

      canvas.drawPath(path, glowPaint);
    }

    final arrowPaint = Paint()
      ..shader =
          LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [color, color.withValues(alpha: 0.8)],
          ).createShader(
            Rect.fromCenter(
              center: center,
              width: size.width,
              height: size.height,
            ),
          );

    final path = Path();
    path.moveTo(center.dx, center.dy - radius * 0.9);
    path.lineTo(center.dx - radius * 0.08, center.dy - radius * 0.6);
    path.lineTo(center.dx, center.dy - radius * 0.65);
    path.lineTo(center.dx + radius * 0.08, center.dy - radius * 0.6);
    path.close();

    canvas.drawPath(path, arrowPaint);

    final borderPaint = Paint()
      ..color = QiblahCompassColors.darkGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawPath(path, borderPaint);

    _drawKaabaIcon(canvas, center, radius * 0.12);
  }

  void _drawKaabaIcon(Canvas canvas, Offset center, double size) {
    final iconCenter = Offset(center.dx, center.dy - size * 7);

    final paint = Paint()
      ..color = QiblahCompassColors.darkGray
      ..style = PaintingStyle.fill;

    final rect = Rect.fromCenter(
      center: iconCenter,
      width: size * 1.5,
      height: size * 1.8,
    );
    canvas.drawRect(rect, paint);

    final goldPaint = Paint()
      ..color = QiblahCompassColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final bandY = iconCenter.dy + size * 0.3;
    canvas.drawLine(
      Offset(rect.left, bandY),
      Offset(rect.right, bandY),
      goldPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _QiblahIndicatorPainter oldDelegate) {
    return oldDelegate.isAligned != isAligned;
  }
}

class _CompassCenter extends StatelessWidget {
  final double size;

  const _CompassCenter({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [QiblahCompassColors.gold, QiblahCompassColors.darkGold],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}

class _CompassGlassOverlay extends StatelessWidget {
  final double size;

  const _CompassGlassOverlay({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.15),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withValues(alpha: 0.05),
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
    );
  }
}
