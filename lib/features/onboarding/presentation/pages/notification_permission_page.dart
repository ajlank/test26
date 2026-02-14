import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/onboarding/presentation/widgets/onboarding_motion.dart';

/// Notification permission request screen for onboarding (Screen 1).
///
/// Features a modern design matching the intro page with:
/// - Gradient background with pattern overlay
/// - Visual notification cluster
/// - Animated entrance effects
/// - Feature tags and call-to-action buttons
class NotificationPermissionPage extends StatelessWidget {
  final bool isActive;

  /// Callback when the "Allow Notifications" button is pressed
  final VoidCallback onNext;

  /// Callback when the "Maybe Later" option is pressed
  final VoidCallback? onSkip;

  const NotificationPermissionPage({
    super.key,
    required this.isActive,
    required this.onNext,
    this.onSkip,
  });

  // Gradient colors (matching intro page)
  static const Color _gradientStart = Color(0xFF3eb58b);
  static const Color _gradientEnd = AppColor.primaryColorLight100;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_gradientStart, _gradientEnd],
        ),
      ),
      child: Stack(
        children: [
          // Pattern overlay
          const _PatternOverlay(),

          // Skip button (top-right)
          Positioned(
            top: MediaQuery.of(context).padding.top + sixteenPx,
            right: sixteenPx,
            child: OnboardingReveal(
              play: isActive,
              delay: const Duration(milliseconds: 60),
              fromDy: -12,
              fromScale: 0.99,
              child: TextButton(
                onPressed: onSkip ?? onNext,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: twelvePx,
                    vertical: twoPx,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(borderRadius: radius6),
                ),
                child: Text(
                  'Skip',
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: twentyFourPx),
              child: Column(
                children: [
                  const Spacer(),

                  // Top badge
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 100),
                    fromDy: 18,
                    fromScale: 0.98,
                    child: const _TopBadge(),
                  ),

                  gapH16,

                  // Notification visual cluster
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 160),
                    fromDy: 42,
                    fromScale: 0.96,
                    child: const _NotificationCluster(),
                  ),

                  gapH32,

                  // Text content section
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 240),
                    fromDy: 28,
                    fromScale: 0.98,
                    child: _TextContent(context: context),
                  ),

                  const Spacer(),

                  // Buttons section
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 320),
                    fromDy: 22,
                    fromScale: 0.99,
                    child: _ButtonsSection(
                      onAllowPermissions: onNext,
                      onMaybeLater: onSkip ?? onNext,
                    ),
                  ),

                  gapH24,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle dotted pattern overlay
class _PatternOverlay extends StatelessWidget {
  const _PatternOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(child: CustomPaint(painter: _DotPatternPainter()));
  }
}

/// Custom painter for dotted pattern
class _DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill;

    const spacing = 20.0;
    const dotRadius = 0.5;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Top "NOTIFICATIONS" badge
class _TopBadge extends StatelessWidget {
  const _TopBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twentyPx,
        vertical: eightPx,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: radius50,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Text(
        'NOTIFICATIONS',
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.8),
          fontSize: context.bodySmallFontSize,
          fontWeight: FontWeight.bold,
          letterSpacing: 2.5,
        ),
      ),
    );
  }
}

/// Notification visual cluster with bell icons and decorative elements
class _NotificationCluster extends StatelessWidget {
  const _NotificationCluster();

  @override
  Widget build(BuildContext context) {
    final screenWidth = context.screenWidth;
    final mainIconSize = screenWidth * 0.32;
    final sideIconSize = screenWidth * 0.2;

    return SizedBox(
      height: mainIconSize + sixtyPx,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Left card - Location
          Positioned(
            left: thirtyPx,
            top: fortyPx,
            child: Transform.rotate(
              angle: -0.26,
              child: _IconCard(
                size: sideIconSize,
                icon: Icons.location_on_rounded,
                backgroundColor: const Color(0xFF5B9BD5),
              ),
            ),
          ),

          // Right card - Calendar
          Positioned(
            right: thirtyPx,
            top: fortyPx,
            child: Transform.rotate(
              angle: 0.26,
              child: _IconCard(
                size: sideIconSize,
                icon: Icons.calendar_month_rounded,
                backgroundColor: const Color(0xFFE67E22),
              ),
            ),
          ),

          // Center card - Notification Bell (Hero)
          Positioned(top: 0, child: _NotificationBellCard(size: mainIconSize)),

          // Central app logo badge
          Positioned(
            bottom: 0,
            child: Container(
              width: eightyPx,
              height: eightyPx,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: radius20,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: twentyPx,
                    offset: const Offset(0, tenPx),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: radius20,
                child: Image.asset(
                  'assets/images/app_logo.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Decorative stars
          Positioned(
            top: tenPx,
            right: fiftyPx,
            child: Text(
              '✦',
              style: TextStyle(
                color: Colors.yellow.shade300,
                fontSize: twentyFourPx,
              ),
            ),
          ),
          Positioned(
            bottom: sixtyPx,
            left: fortyPx,
            child: Text(
              '✦',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.4),
                fontSize: eighteenPx,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Icon card widget for side elements
class _IconCard extends StatelessWidget {
  final double size;
  final IconData icon;
  final Color backgroundColor;

  const _IconCard({
    required this.size,
    required this.icon,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 1.2,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(twentyPx),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: fifteenPx,
            offset: const Offset(0, eightPx),
          ),
        ],
      ),
      child: Icon(icon, size: size * 0.45, color: Colors.white),
    );
  }
}

/// Main notification bell card (hero element)
class _NotificationBellCard extends StatelessWidget {
  final double size;

  const _NotificationBellCard({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 1.2,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4ECDC4), Color(0xFF44B09E)],
        ),
        borderRadius: BorderRadius.circular(twentyEightPx),
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: twentyPx,
            offset: const Offset(0, tenPx),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Bell icon
          Icon(
            Icons.notifications_rounded,
            size: size * 0.5,
            color: Colors.white,
          ),

          // Notification badge
          Positioned(
            top: size * 0.18,
            right: size * 0.2,
            child: Container(
              width: twentyFourPx,
              height: twentyFourPx,
              decoration: BoxDecoration(
                color: AppColor.errorColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.errorColor.withValues(alpha: 0.4),
                    blurRadius: eightPx,
                    offset: const Offset(0, twoPx),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '3',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: context.labelExtraSmallFontSize,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Text content section with title and feature tags
class _TextContent extends StatelessWidget {
  final BuildContext context;

  const _TextContent({required this.context});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Main title
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Never Miss\n',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: context.displaySmallFontSize,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              TextSpan(
                text: 'Prayer Time',
                style: GoogleFonts.playfairDisplay(
                  color: Colors.white,
                  fontSize: context.displaySmallFontSize,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),

        gapH20,

        // Feature tags
        Wrap(
          spacing: eightPx,
          runSpacing: eightPx,
          alignment: WrapAlignment.center,
          children: [
            _FeatureTag(label: 'Prayer Alerts', context: context),
            _FeatureTag(label: 'Daily Reminders', context: context),
          ],
        ),
      ],
    );
  }
}

/// Individual feature tag chip
class _FeatureTag extends StatelessWidget {
  final String label;
  final BuildContext context;

  const _FeatureTag({required this.label, required this.context});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: sixPx,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: radius12,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          color: Colors.white,
          fontSize: context.labelExtraSmallFontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}


/// Pagination dots indicator
class _PaginationDots extends StatelessWidget {
  final int currentIndex;
  final int totalDots;

  const _PaginationDots({required this.currentIndex, required this.totalDots});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalDots,
        (index) => Container(
          width: eightPx,
          height: eightPx,
          margin: const EdgeInsets.symmetric(horizontal: fourPx),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index == currentIndex
                ? Colors.white
                : Colors.white.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }
}

/// Buttons section with primary action and secondary option
class _ButtonsSection extends StatelessWidget {
  final VoidCallback onAllowPermissions;
  final VoidCallback onMaybeLater;

  const _ButtonsSection({
    required this.onAllowPermissions,
    required this.onMaybeLater,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Pagination dots (page 2 of 3)
        const _PaginationDots(currentIndex: 1, totalDots: 3),

        gapH16,

        // Allow Notifications button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onAllowPermissions,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColor.primaryColorLight100,
              padding: const EdgeInsets.symmetric(vertical: twentyPx),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(twentyTwoPx),
              ),
              elevation: 8,
              shadowColor: Colors.black.withValues(alpha: 0.2),
            ),
            child: Text(
              'Allow Notifications',
              style: TextStyle(
                fontSize: context.bodyLargeFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        gapH12,

        // Maybe Later button (styled like "I have an account")
        SizedBox(
          width: double.infinity,
          child: TextButton(
            onPressed: onMaybeLater,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              padding: const EdgeInsets.symmetric(vertical: eighteenPx),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(twentyTwoPx),
              ),
            ),
            child: Text(
              'Maybe Later',
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
