import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/onboarding/presentation/widgets/onboarding_motion.dart';

/// Screen 3 of onboarding - Database Loading Page.
///
/// Features a modern design matching the intro page with:
/// - Gradient background with pattern overlay
/// - Visual setup cluster with progress
/// - Animated entrance effects
/// - Progress indicator and messages
class DatabaseLoadingPage extends StatelessWidget {
  /// Whether this page is currently active (for animations).
  final bool isActive;

  /// Current progress value from 0.0 to 1.0.
  final double progress;

  /// Current progress message to display.
  final String progressMessage;

  /// Whether the loading is complete.
  final bool isComplete;

  /// Callback triggered when loading is complete.
  final VoidCallback? onComplete;

  const DatabaseLoadingPage({
    super.key,
    this.isActive = true,
    this.progress = 0.0,
    this.progressMessage = '',
    this.isComplete = false,
    this.onComplete,
  });

  // Gradient colors (matching intro page)
  static const Color _gradientStart = Color(0xFF3eb58b);
  static const Color _gradientEnd = AppColor.primaryColorLight100;

  @override
  Widget build(BuildContext context) {
    // Trigger onComplete callback when loading is done
    if (isComplete) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onComplete?.call();
      });
    }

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

                  // Setup visual cluster with progress
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 160),
                    fromDy: 42,
                    fromScale: 0.96,
                    child: _SetupCluster(progress: progress),
                  ),

                  gapH32,

                  // Text content section
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 240),
                    fromDy: 28,
                    fromScale: 0.98,
                    child: _TextContent(
                      context: context,
                      isComplete: isComplete,
                    ),
                  ),

                  gapH24,

                  // Progress message
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 300),
                    fromDy: 22,
                    fromScale: 0.98,
                    child: _ProgressMessage(message: progressMessage),
                  ),

                  const Spacer(),

                  // Pagination dots
                  OnboardingReveal(
                    play: isActive,
                    delay: const Duration(milliseconds: 360),
                    fromDy: 22,
                    fromScale: 0.99,
                    child: const _PaginationDots(currentIndex: 3, totalDots: 4),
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

/// Top "SETUP" badge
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
        'SETUP',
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

/// Setup visual cluster with progress indicator
class _SetupCluster extends StatelessWidget {
  final double progress;

  const _SetupCluster({required this.progress});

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
          // Left card - Database
          Positioned(
            left: thirtyPx,
            top: fortyPx,
            child: Transform.rotate(
              angle: -0.26,
              child: _IconCard(
                size: sideIconSize,
                icon: Icons.storage_rounded,
                backgroundColor: const Color(0xFF3498DB),
              ),
            ),
          ),

          // Right card - Download
          Positioned(
            right: thirtyPx,
            top: fortyPx,
            child: Transform.rotate(
              angle: 0.26,
              child: _IconCard(
                size: sideIconSize,
                icon: Icons.cloud_download_rounded,
                backgroundColor: const Color(0xFFE67E22),
              ),
            ),
          ),

          // Center card - Progress (Hero)
          Positioned(
            top: 0,
            child: _ProgressCard(size: mainIconSize, progress: progress),
          ),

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

/// Main progress card (hero element) with circular progress
class _ProgressCard extends StatelessWidget {
  final double size;
  final double progress;

  const _ProgressCard({required this.size, required this.progress});

  @override
  Widget build(BuildContext context) {
    final int percentage = (progress * 100).round();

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
          // Circular progress background
          SizedBox(
            width: size * 0.6,
            height: size * 0.6,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 6,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                Colors.white.withValues(alpha: 0.2),
              ),
            ),
          ),
          // Circular progress indicator
          SizedBox(
            width: size * 0.6,
            height: size * 0.6,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 6,
              backgroundColor: Colors.transparent,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              strokeCap: StrokeCap.round,
            ),
          ),
          // Percentage text
          Text(
            '$percentage%',
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white,
              fontSize: context.headlineMediumFontSize,
              fontWeight: FontWeight.bold,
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
  final bool isComplete;

  const _TextContent({required this.context, required this.isComplete});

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
                text: isComplete ? 'All Set &\n' : 'Setting Up\n',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: context.displaySmallFontSize,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              TextSpan(
                text: isComplete ? 'Ready!' : 'Your App',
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
            _FeatureTag(label: 'Quran Data', context: context),
            _FeatureTag(label: 'Hadith Data', context: context),
            _FeatureTag(label: 'Dua Data', context: context),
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

/// Progress message display
class _ProgressMessage extends StatelessWidget {
  final String message;

  const _ProgressMessage({required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.isEmpty) {
      return const SizedBox.shrink();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Container(
        key: ValueKey(message),
        padding: const EdgeInsets.symmetric(
          horizontal: sixteenPx,
          vertical: tenPx,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: radius12,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: Text(
          message,
          style: GoogleFonts.plusJakartaSans(
            color: Colors.white,
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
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

/// A stateful version of DatabaseLoadingPage that manages its own progress.
///
/// This can be used when you want the page to simulate or manage
/// progress internally without external state management.
class DatabaseLoadingPageStateful extends StatefulWidget {
  /// Whether this page is currently active (for animations).
  final bool isActive;

  /// Callback triggered when loading is complete.
  final VoidCallback? onComplete;

  /// Duration for the simulated loading (for demo purposes).
  final Duration? simulatedDuration;

  /// Custom progress stream to listen to.
  final Stream<DatabaseLoadingProgress>? progressStream;

  const DatabaseLoadingPageStateful({
    super.key,
    this.isActive = true,
    this.onComplete,
    this.simulatedDuration,
    this.progressStream,
  });

  @override
  State<DatabaseLoadingPageStateful> createState() =>
      _DatabaseLoadingPageStatefulState();
}

class _DatabaseLoadingPageStatefulState
    extends State<DatabaseLoadingPageStateful>
    with TickerProviderStateMixin {
  double _progress = 0.0;
  String _progressMessage = '';
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    if (widget.progressStream != null) {
      _listenToProgressStream();
    } else if (widget.simulatedDuration != null) {
      _startSimulatedProgress();
    }
  }

  void _listenToProgressStream() {
    widget.progressStream?.listen(
      (progress) {
        if (mounted) {
          setState(() {
            _progress = progress.value;
            _progressMessage = progress.message;
            _isComplete = progress.isComplete;
          });
        }
      },
      onDone: () {
        if (mounted) {
          setState(() {
            _progress = 1.0;
            _isComplete = true;
          });
        }
      },
    );
  }

  void _startSimulatedProgress() {
    final List<String> messages = [
      'Initializing...',
      'Loading Quran database...',
      'Loading Hadith collection...',
      'Loading Dua & Ruqyah...',
      'Preparing translations...',
      'Finalizing setup...',
    ];

    final int totalSteps = messages.length;
    final Duration stepDuration = Duration(
      milliseconds:
          (widget.simulatedDuration?.inMilliseconds ?? 3000) ~/ totalSteps,
    );

    _simulateStep(0, messages, stepDuration);
  }

  void _simulateStep(int step, List<String> messages, Duration stepDuration) {
    if (!mounted || step >= messages.length) {
      if (mounted) {
        setState(() {
          _progress = 1.0;
          _progressMessage = 'Complete!';
          _isComplete = true;
        });
      }
      return;
    }

    setState(() {
      _progress = (step + 1) / messages.length;
      _progressMessage = messages[step];
    });

    Future.delayed(stepDuration, () {
      _simulateStep(step + 1, messages, stepDuration);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DatabaseLoadingPage(
      isActive: widget.isActive,
      progress: _progress,
      progressMessage: _progressMessage,
      isComplete: _isComplete,
      onComplete: widget.onComplete,
    );
  }
}

/// Progress data class for database loading.
class DatabaseLoadingProgress {
  /// Progress value from 0.0 to 1.0.
  final double value;

  /// Current progress message.
  final String message;

  /// Whether loading is complete.
  final bool isComplete;

  const DatabaseLoadingProgress({
    required this.value,
    required this.message,
    this.isComplete = false,
  });

  factory DatabaseLoadingProgress.initial() {
    return const DatabaseLoadingProgress(
      value: 0.0,
      message: 'Initializing...',
    );
  }

  factory DatabaseLoadingProgress.complete() {
    return const DatabaseLoadingProgress(
      value: 1.0,
      message: 'Complete!',
      isComplete: true,
    );
  }
}
