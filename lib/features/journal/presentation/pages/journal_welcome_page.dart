import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/journal/presentation/pages/journal_goal_page.dart';

/// Journal welcome/onboarding page.
///
/// Features:
/// - Dark gradient background
/// - Welcome title and decorative illustration
/// - Three feature points with checkmark icons
/// - Green "Next" button that navigates to goal setting page
class JournalWelcomePage extends StatelessWidget {
  const JournalWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colors.primaryColor80,
              colors.primaryColor90,
              colors.primaryColor100,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: twentyFourPx),
            child: Column(
              children: [
                gapH40,

                // Title
                Text(
                  'Welcome to Journal!',
                  style: TextStyle(
                    fontSize: context.headlineLargeFontSize,
                    fontWeight: FontWeight.w700,
                    color: colors.buttonTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),

                gapH40,

                // Decorative illustration placeholder
                _buildIllustration(colors),

                gapH40,

                // Feature points
                _buildFeaturePoints(context, colors),

                const Spacer(),

                // Next button
                _buildNextButton(context, colors),

                gapH32,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIllustration(AppThemeColor colors) {
    return Container(
      width: oneHundredFortyPx,
      height: oneHundredFortyPx,
      decoration: BoxDecoration(
        color: colors.buttonTextColor.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(
          color: colors.buttonTextColor.withValues(alpha: 0.3),
          width: twoPx,
        ),
      ),
      child: Icon(
        Icons.edit_note_rounded,
        size: seventyPx,
        color: colors.buttonTextColor,
      ),
    );
  }

  Widget _buildFeaturePoints(BuildContext context, AppThemeColor colors) {
    final features = [
      'Document your day and how you feel',
      'Track your prayers, fast, sunnah and sadaqah',
      'Stay motivated with streaks and progress milestones',
    ];

    return Column(
      children: features
          .map((feature) => _buildFeatureItem(context, feature, colors))
          .toList(),
    );
  }

  Widget _buildFeatureItem(
    BuildContext context,
    String text,
    AppThemeColor colors,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: sixteenPx),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: twentyFourPx,
            height: twentyFourPx,
            decoration: BoxDecoration(
              color: colors.buttonTextColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check,
              size: sixteenPx,
              color: colors.primaryColor100,
            ),
          ),
          gapW12,
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w500,
                color: colors.buttonTextColor.withValues(alpha: 0.9),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton(BuildContext context, AppThemeColor colors) {
    return SizedBox(
      width: double.infinity,
      height: fiftySixPx,
      child: ElevatedButton(
        onPressed: () => _navigateToGoalPage(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.buttonTextColor,
          foregroundColor: colors.primaryColor100,
          shape: RoundedRectangleBorder(borderRadius: radius12),
          elevation: 0,
        ),
        child: Text(
          'Next',
          style: TextStyle(
            fontSize: context.buttonTextFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _navigateToGoalPage(BuildContext context) {
    context.navigatorPush(const JournalGoalPage());
  }
}
