import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/onboarding/presentation/widgets/onboarding_motion.dart';

/// Language data model for the selection items.
class LanguageOption {
  final String code;
  final String name;
  final String nativeName;

  const LanguageOption({
    required this.code,
    required this.name,
    required this.nativeName,
  });
}

/// Screen 2 of onboarding - Language Selection Page.
///
/// Features a modern design matching the intro page with:
/// - Gradient background with pattern overlay
/// - Visual language cluster
/// - Animated entrance effects
/// - Language selection cards
class LanguageSelectionPage extends StatefulWidget {
  /// Whether this page is currently active (for animations).
  final bool isActive;

  /// Callback triggered when the user selects a language and continues.
  final void Function(String languageCode)? onLanguageSelected;

  /// Callback when the "Skip" button is pressed.
  final VoidCallback? onSkip;

  /// Initial selected language code (default: 'en').
  final String initialLanguageCode;

  const LanguageSelectionPage({
    super.key,
    this.isActive = true,
    this.onLanguageSelected,
    this.onSkip,
    this.initialLanguageCode = 'en',
  });

  @override
  State<LanguageSelectionPage> createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
  late String _selectedLanguageCode;

  /// Available language options.
  static const List<LanguageOption> _languages = [
    LanguageOption(code: 'en', name: 'English', nativeName: 'English'),
    LanguageOption(
      code: 'bn',
      name: 'Bengali',
      nativeName: '\u09AC\u09BE\u0982\u09B2\u09BE',
    ),
  ];

  // Gradient colors (matching intro page)
  static const Color _gradientStart = Color(0xFF3eb58b);
  static const Color _gradientEnd = AppColor.primaryColorLight100;

  @override
  void initState() {
    super.initState();
    _selectedLanguageCode = widget.initialLanguageCode;
  }

  void _onLanguageSelected(String languageCode) {
    if (_selectedLanguageCode != languageCode) {
      setState(() {
        _selectedLanguageCode = languageCode;
      });
    }
  }

  void _onContinue() {
    widget.onLanguageSelected?.call(_selectedLanguageCode);
  }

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
              play: widget.isActive,
              delay: const Duration(milliseconds: 60),
              fromDy: -12,
              fromScale: 0.99,
              child: TextButton(
                onPressed: widget.onSkip ?? _onContinue,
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
                    play: widget.isActive,
                    delay: const Duration(milliseconds: 100),
                    fromDy: 18,
                    fromScale: 0.98,
                    child: const _TopBadge(),
                  ),

                  gapH16,

                  // Language visual cluster
                  OnboardingReveal(
                    play: widget.isActive,
                    delay: const Duration(milliseconds: 160),
                    fromDy: 42,
                    fromScale: 0.96,
                    child: const _LanguageCluster(),
                  ),

                  gapH32,

                  // Text content section
                  OnboardingReveal(
                    play: widget.isActive,
                    delay: const Duration(milliseconds: 240),
                    fromDy: 28,
                    fromScale: 0.98,
                    child: _TextContent(context: context),
                  ),

                  gapH24,

                  // Language selection cards
                  OnboardingReveal(
                    play: widget.isActive,
                    delay: const Duration(milliseconds: 300),
                    fromDy: 22,
                    fromScale: 0.98,
                    child: _buildLanguageCards(),
                  ),

                  const Spacer(),

                  // Buttons section
                  OnboardingReveal(
                    play: widget.isActive,
                    delay: const Duration(milliseconds: 360),
                    fromDy: 22,
                    fromScale: 0.99,
                    child: _ButtonsSection(
                      onContinue: _onContinue,
                      buttonText: _getContinueButtonText(),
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

  Widget _buildLanguageCards() {
    return Column(
      children: _languages.map((language) {
        final bool isSelected = _selectedLanguageCode == language.code;
        return Padding(
          padding: const EdgeInsets.only(bottom: twelvePx),
          child: _LanguageCard(
            languageName: language.nativeName,
            subtitle: language.code == 'bn' ? language.name : null,
            isSelected: isSelected,
            onTap: () => _onLanguageSelected(language.code),
          ),
        );
      }).toList(),
    );
  }

  String _getContinueButtonText() {
    if (_selectedLanguageCode == 'bn') {
      return '\u09AA\u09B0\u09AC\u09B0\u09CD\u09A4\u09C0';
    }
    return 'Continue';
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

/// Top "LANGUAGE" badge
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
        'LANGUAGE',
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

/// Language visual cluster with globe and language icons
class _LanguageCluster extends StatelessWidget {
  const _LanguageCluster();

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
          // Left card - Text/Font
          Positioned(
            left: thirtyPx,
            top: fortyPx,
            child: Transform.rotate(
              angle: -0.26,
              child: _IconCard(
                size: sideIconSize,
                icon: Icons.text_fields_rounded,
                backgroundColor: const Color(0xFF9B59B6),
              ),
            ),
          ),

          // Right card - Translate
          Positioned(
            right: thirtyPx,
            top: fortyPx,
            child: Transform.rotate(
              angle: 0.26,
              child: _IconCard(
                size: sideIconSize,
                icon: Icons.translate_rounded,
                backgroundColor: const Color(0xFFE67E22),
              ),
            ),
          ),

          // Center card - Globe (Hero)
          Positioned(top: 0, child: _GlobeCard(size: mainIconSize)),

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

/// Main globe card (hero element)
class _GlobeCard extends StatelessWidget {
  final double size;

  const _GlobeCard({required this.size});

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
      child: Icon(
        Icons.language_rounded,
        size: size * 0.5,
        color: Colors.white,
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
                text: 'Choose Your\n',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: context.displaySmallFontSize,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              TextSpan(
                text: 'Language',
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
            _FeatureTag(label: 'English', context: context),
            _FeatureTag(label: 'বাংলা', context: context),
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

/// Language selection card with white styling
class _LanguageCard extends StatelessWidget {
  final String languageName;
  final String? subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageCard({
    required this.languageName,
    this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius12,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: paddingH16V12,
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white
                : Colors.white.withValues(alpha: 0.15),
            borderRadius: radius12,
            border: Border.all(
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.3),
              width: isSelected ? twoPx : onePx,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      languageName,
                      style: GoogleFonts.plusJakartaSans(
                        color: isSelected
                            ? AppColor.primaryColorLight100
                            : Colors.white,
                        fontSize: context.titleMediumFontSize,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                    if (subtitle != null) ...[
                      gapH4,
                      Text(
                        subtitle!,
                        style: GoogleFonts.plusJakartaSans(
                          color: isSelected
                              ? AppColor.primaryColorLight100
                                  .withValues(alpha: 0.7)
                              : Colors.white.withValues(alpha: 0.7),
                          fontSize: context.bodySmallFontSize,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              gapW12,
              _buildSelectionIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionIndicator() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: twentyFourPx,
      height: twentyFourPx,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? AppColor.primaryColorLight100 : Colors.transparent,
        border: Border.all(
          color: isSelected
              ? AppColor.primaryColorLight100
              : Colors.white.withValues(alpha: 0.5),
          width: isSelected ? 0 : twoPx,
        ),
      ),
      child: isSelected
          ? const Icon(Icons.check, size: sixteenPx, color: Colors.white)
          : null,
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

/// Buttons section with primary action
class _ButtonsSection extends StatelessWidget {
  final VoidCallback onContinue;
  final String buttonText;

  const _ButtonsSection({
    required this.onContinue,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Pagination dots (page 3 of 4)
        const _PaginationDots(currentIndex: 2, totalDots: 4),

        gapH16,

        // Continue button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onContinue,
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
              buttonText,
              style: TextStyle(
                fontSize: context.bodyLargeFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
