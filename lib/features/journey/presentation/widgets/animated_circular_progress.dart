import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A multi-ring animated circular progress chart
class AnimatedCircularProgress extends StatefulWidget {
  final double overallProgress;
  final double prayerProgress;
  final double quranProgress;
  final Color primaryColor;
  final Color secondaryColor;
  final Color tertiaryColor;
  final Color backgroundColor;
  final double size;
  final double strokeWidth;
  final Duration animationDuration;
  final Widget? child;

  const AnimatedCircularProgress({
    super.key,
    required this.overallProgress,
    required this.prayerProgress,
    required this.quranProgress,
    required this.primaryColor,
    required this.secondaryColor,
    required this.tertiaryColor,
    required this.backgroundColor,
    this.size = 120,
    this.strokeWidth = 8,
    this.animationDuration = const Duration(milliseconds: 1500),
    this.child,
  });

  @override
  State<AnimatedCircularProgress> createState() => _AnimatedCircularProgressState();
}

class _AnimatedCircularProgressState extends State<AnimatedCircularProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _overallAnimation;
  late Animation<double> _prayerAnimation;
  late Animation<double> _quranAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    _setupAnimations();
    _controller.forward();
  }

  void _setupAnimations() {
    // Staggered animations for each ring
    _overallAnimation = Tween<double>(
      begin: 0,
      end: widget.overallProgress,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
    ));

    _prayerAnimation = Tween<double>(
      begin: 0,
      end: widget.prayerProgress,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 0.85, curve: Curves.easeOutCubic),
    ));

    _quranAnimation = Tween<double>(
      begin: 0,
      end: widget.quranProgress,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 1.0, curve: Curves.easeOutCubic),
    ));
  }

  @override
  void didUpdateWidget(AnimatedCircularProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.overallProgress != widget.overallProgress ||
        oldWidget.prayerProgress != widget.prayerProgress ||
        oldWidget.quranProgress != widget.quranProgress) {
      _setupAnimations();
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: CustomPaint(
            painter: _MultiRingProgressPainter(
              overallProgress: _overallAnimation.value,
              prayerProgress: _prayerAnimation.value,
              quranProgress: _quranAnimation.value,
              primaryColor: widget.primaryColor,
              secondaryColor: widget.secondaryColor,
              tertiaryColor: widget.tertiaryColor,
              backgroundColor: widget.backgroundColor,
              strokeWidth: widget.strokeWidth,
            ),
            child: Center(child: widget.child),
          ),
        );
      },
    );
  }
}

class _MultiRingProgressPainter extends CustomPainter {
  final double overallProgress;
  final double prayerProgress;
  final double quranProgress;
  final Color primaryColor;
  final Color secondaryColor;
  final Color tertiaryColor;
  final Color backgroundColor;
  final double strokeWidth;

  _MultiRingProgressPainter({
    required this.overallProgress,
    required this.prayerProgress,
    required this.quranProgress,
    required this.primaryColor,
    required this.secondaryColor,
    required this.tertiaryColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = (size.width - strokeWidth) / 2;

    // Spacing between rings
    final ringSpacing = strokeWidth + 4;

    // Draw outer ring (overall progress) - Green
    _drawRing(
      canvas,
      center,
      baseRadius,
      overallProgress,
      primaryColor,
      backgroundColor.withValues(alpha: 0.3),
    );

    // Draw middle ring (prayer progress) - Yellow/Gold
    _drawRing(
      canvas,
      center,
      baseRadius - ringSpacing,
      prayerProgress,
      secondaryColor,
      backgroundColor.withValues(alpha: 0.2),
    );

    // Draw inner ring (quran progress) - Cyan
    _drawRing(
      canvas,
      center,
      baseRadius - (ringSpacing * 2),
      quranProgress,
      tertiaryColor,
      backgroundColor.withValues(alpha: 0.15),
    );
  }

  void _drawRing(
    Canvas canvas,
    Offset center,
    double radius,
    double progress,
    Color progressColor,
    Color bgColor,
  ) {
    // Draw background ring
    final backgroundPaint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      final sweepAngle = 2 * math.pi * progress.clamp(0.0, 1.0);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2, // Start from top
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MultiRingProgressPainter oldDelegate) {
    return oldDelegate.overallProgress != overallProgress ||
        oldDelegate.prayerProgress != prayerProgress ||
        oldDelegate.quranProgress != quranProgress ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.tertiaryColor != tertiaryColor;
  }
}
