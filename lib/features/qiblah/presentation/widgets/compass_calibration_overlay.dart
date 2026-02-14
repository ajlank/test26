import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';

class CompassCalibrationOverlay extends StatefulWidget {
  final VoidCallback onDismiss;

  const CompassCalibrationOverlay({super.key, required this.onDismiss});

  @override
  State<CompassCalibrationOverlay> createState() =>
      _CompassCalibrationOverlayState();
}

class _CompassCalibrationOverlayState extends State<CompassCalibrationOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withValues(alpha: 0.8),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return CustomPaint(
                  size: const Size(200, 200),
                  painter: _Figure8Painter(progress: _animation.value),
                );
              },
            ),
            gapH32,
            const Text(
              'Calibrate Your Compass',
              style: TextStyle(
                color: AppColor.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            gapH16,
            const Padding(
              padding: paddingH20,
              child: Text(
                'Move your phone in a figure-8 pattern several times to calibrate the compass sensor.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColor.grey300, fontSize: 16),
              ),
            ),
            const Spacer(),
            Padding(
              padding: paddingH20,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: widget.onDismiss,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColorLight100,
                    foregroundColor: AppColor.white,
                    padding: paddingV16,
                    shape: RoundedRectangleBorder(borderRadius: radius12),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            gapH16,
            TextButton(
              onPressed: widget.onDismiss,
              child: const Text(
                'Skip',
                style: TextStyle(color: AppColor.grey300, fontSize: 16),
              ),
            ),
            gapH32,
          ],
        ),
      ),
    );
  }
}

class _Figure8Painter extends CustomPainter {
  final double progress;

  _Figure8Painter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final pathPaint = Paint()
      ..color = AppColor.primaryColorLight50
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final a = size.width * 0.35;
    final b = size.height * 0.25;

    final figure8Path = _createFigure8Path(center, a, b);
    canvas.drawPath(figure8Path, pathPaint);

    final dotPaint = Paint()
      ..color = AppColor.primaryColorLight100
      ..style = PaintingStyle.fill;

    final glowPaint = Paint()
      ..color = AppColor.primaryColorLight100.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final t = progress * 2 * math.pi;
    final dotX = center.dx + a * math.sin(t);
    final dotY = center.dy + b * math.sin(2 * t) * 0.5;

    canvas.drawCircle(Offset(dotX, dotY), 15, glowPaint);
    canvas.drawCircle(Offset(dotX, dotY), 10, dotPaint);

    final phonePaint = Paint()
      ..color = AppColor.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(dotX, dotY), width: 20, height: 35),
      const Radius.circular(4),
    );
    canvas.drawRRect(phoneRect, phonePaint);
  }

  Path _createFigure8Path(Offset center, double a, double b) {
    final path = Path();
    const steps = 100;

    for (int i = 0; i <= steps; i++) {
      final t = i / steps * 2 * math.pi;
      final x = center.dx + a * math.sin(t);
      final y = center.dy + b * math.sin(2 * t) * 0.5;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _Figure8Painter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
