import 'package:flutter/material.dart';
import 'dart:math' as math;

class AppColors {
  static const Color background = Color(0xFFF1FAF5);
  static const Color primaryGreen = Color(0xFF00C569);
  static const Color textDark = Color(0xFF1F2937);
  static const Color textGray = Color(0xFF6B7280);
  static const Color iconBg = Color(0xFFE4F7ED);
  static const Color compassDashed = Color(0xFFDAEFDE);
  static const Color white = Colors.white;
}

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              // Header Title
              const SizedBox(height: 20),
              const Text(
                'Qibla Direction in Dubai',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 40),
              // Compass Section
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final size = constraints.maxWidth;
                          final radius = size * 0.42;

                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              // Dashed outer circle and cardinal directions
                              CustomPaint(
                                size: Size(size, size),
                                painter: CompassBackgroundPainter(),
                              ),
                              // Inner Compass Circle
                              Container(
                                width: size * 0.55,
                                height: size * 0.55,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 20,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                              ),
                              // Compass Needle
                              Transform.rotate(
                                angle: 255 * (math.pi / 180),
                                child: CompassNeedle(size: size * 0.55),
                              ),
                              // Kaaba Icon at Top (North position)
                              Positioned(
                                top: (size / 2) - radius - 16,
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF23313D),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.mosque,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // Info Details Section
              _buildInfoRow(
                icon: Icons.near_me_outlined,
                label: 'Compass Heading',
                value: '255° N',
              ),
              const SizedBox(height: 20),
              _buildInfoRow(
                isTextIcon: true,
                textIcon: 'wsw',
                label: 'Cardinal Direction',
                value: 'West-Southwest',
              ),
              const SizedBox(height: 20),
              _buildInfoRow(
                icon: Icons.location_on_outlined,
                label: 'Geographical Coordinates',
                value: '25.2048° N, 55.2708° E',
              ),
              const SizedBox(height: 32),
              // Google Maps Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.open_in_new, size: 20),
                      SizedBox(width: 10),
                      Text(
                        'Open in Google Maps',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    IconData? icon,
    bool isTextIcon = false,
    String? textIcon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: const BoxDecoration(
            color: AppColors.iconBg,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isTextIcon
                ? Text(
                    textIcon!.toLowerCase(),
                    style: const TextStyle(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  )
                : Icon(icon, color: AppColors.primaryGreen, size: 26),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textGray,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Unused widget removed.

// Custom Painter for the Dashed Circle and Cardinal Letters
class CompassBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.5;
    final paint = Paint()
      ..color = AppColors.compassDashed
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    // Draw dashed circle
    const double dashWidth = 5;
    const double dashSpace = 5;
    double currentAngle = 0;
    while (currentAngle < 2 * math.pi) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        currentAngle,
        dashWidth / radius,
        false,
        paint,
      );
      currentAngle += (dashWidth + dashSpace) / radius;
    }
    // Cardinal Letters Style
    const textStyle = TextStyle(
      color: Color(0xFF9CA3AF), // Lighter gray to match screenshot
      fontSize: 12,
      fontWeight: FontWeight.bold,
    );
    // Adjust text position to be slightly inner
    final textRadius = radius - 13;

    // Note: 'N' is replaced by the Kaaba icon in the main Stack
    _drawText(
      canvas,
      "S",
      Offset(center.dx, center.dy + textRadius),
      textStyle,
    );
    _drawText(
      canvas,
      "E",
      Offset(center.dx + textRadius, center.dy),
      textStyle,
    );
    _drawText(
      canvas,
      "W",
      Offset(center.dx - textRadius, center.dy),
      textStyle,
    );
  }

  void _drawText(Canvas canvas, String text, Offset position, TextStyle style) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(
      canvas,
      position - Offset(textPainter.width / 2, textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CompassNeedle extends StatelessWidget {
  final double size;
  const CompassNeedle({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final needleLength = size * 0.7;
    return SizedBox(
      width: 12,
      height: needleLength,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Needle Body (Gray Part)
          Positioned(
            top: 0,
            child: Container(
              width: 8,
              height: needleLength / 2,
              decoration: const BoxDecoration(
                color: Color(0xFFD1D5DB),
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              ),
            ),
          ),
          // Needle Body (Green Part)
          Positioned(
            bottom: 0,
            child: Container(
              width: 8,
              height: needleLength / 2,
              decoration: const BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(10),
                ),
              ),
            ),
          ),
          // Center Knob
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFD1D5DB), width: 3),
            ),
          ),
        ],
      ),
    );
  }
}
