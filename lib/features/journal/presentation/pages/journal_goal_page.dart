import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/journal/domain/entities/monthly_goal.dart';
import 'package:one_ummah/features/journal/domain/repositories/journal_repository.dart';
import 'package:one_ummah/features/journal/presentation/pages/journal_home_page.dart';

/// Journal goal setting page for onboarding.
///
/// Features:
/// - Green gradient background (matching app theme)
/// - Dynamic title with current Islamic month name
/// - Text input field with character counter (max 50)
/// - "Set this month's goal" button
/// - "Set my goal later" text button
class JournalGoalPage extends StatefulWidget {
  const JournalGoalPage({super.key});

  @override
  State<JournalGoalPage> createState() => _JournalGoalPageState();
}

class _JournalGoalPageState extends State<JournalGoalPage> {
  final TextEditingController _goalController = TextEditingController();
  static const int _maxCharacters = 50;

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  String _getCurrentIslamicMonthName() {
    try {
      final hijriDate = HijriCalendar.now();
      return _getHijriMonthName(hijriDate.hMonth);
    } catch (_) {
      // Fallback to Gregorian month if Hijri calendar fails
      return _getGregorianMonthName(DateTime.now().month);
    }
  }

  String _getHijriMonthName(int month) {
    const monthNames = [
      'Muharram',
      'Safar',
      'Rabi al-Awwal',
      'Rabi al-Thani',
      'Jumada al-Awwal',
      'Jumada al-Thani',
      'Rajab',
      'Sha\'ban',
      'Ramadan',
      'Shawwal',
      'Dhu al-Qi\'dah',
      'Dhu al-Hijjah',
    ];
    if (month >= 1 && month <= 12) {
      return monthNames[month - 1];
    }
    return 'this month';
  }

  String _getGregorianMonthName(int month) {
    const monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    if (month >= 1 && month <= 12) {
      return monthNames[month - 1];
    }
    return 'this month';
  }

  Future<void> _saveGoalAndNavigate() async {
    final goalText = _goalController.text.trim();
    if (goalText.isNotEmpty) {
      final now = DateTime.now();
      final goal = MonthlyGoal(
        id: '${now.year}_${now.month}',
        goal: goalText,
        month: now.month,
        year: now.year,
        createdAt: now,
      );
      await locate<JournalRepository>().saveMonthlyGoal(goal);
    }
    if (mounted) {
      context.navigatorPushReplacement(const JournalHomePage());
    }
  }

  Future<void> _skipAndNavigate() async {
    // Save an empty goal to mark onboarding as complete
    final now = DateTime.now();
    final goal = MonthlyGoal(
      id: '${now.year}_${now.month}',
      goal: '',
      month: now.month,
      year: now.year,
      createdAt: now,
    );
    await locate<JournalRepository>().saveMonthlyGoal(goal);
    if (mounted) {
      context.navigatorPushReplacement(const JournalHomePage());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final monthName = _getCurrentIslamicMonthName();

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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                gapH40,

                // Title
                Text(
                  'What do you want to achieve for $monthName?',
                  style: TextStyle(
                    fontSize: context.headlineLargeFontSize,
                    fontWeight: FontWeight.w700,
                    color: colors.buttonTextColor,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),

                gapH12,

                // Subtitle/tip
                Text(
                  'Tip: aim for the small wins!',
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    fontWeight: FontWeight.w400,
                    color: colors.buttonTextColor.withValues(alpha: 0.7),
                  ),
                ),

                gapH32,

                // Goal input field
                _buildGoalInputField(context, colors),

                const Spacer(),

                // Set goal button
                _buildSetGoalButton(context, colors),

                gapH16,

                // Set later button
                _buildSetLaterButton(context, colors),

                gapH32,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoalInputField(BuildContext context, AppThemeColor colors) {
    return Container(
      decoration: BoxDecoration(
        color: colors.buttonTextColor.withValues(alpha: 0.15),
        borderRadius: radius12,
        border: Border.all(
          color: colors.buttonTextColor.withValues(alpha: 0.3),
          width: onePx,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _goalController,
            maxLength: _maxCharacters,
            maxLines: 4,
            minLines: 4,
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              color: colors.titleColor,
            ),
            decoration: InputDecoration(
              hintText: 'e.g., Pray all 5 prayers on time',
              hintStyle: TextStyle(
                fontSize: context.bodyMediumFontSize,
                color: colors.titleColor.withValues(alpha: 0.5),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(sixteenPx),
              counterText: '', // Hide default counter
            ),
            onChanged: (_) => setState(() {}),
          ),
          // Character limit row
          Padding(
            padding: EdgeInsets.only(
              left: sixteenPx,
              right: sixteenPx,
              bottom: twelvePx,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Character limit',
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    color: colors.buttonTextColor.withValues(alpha: 0.7),
                  ),
                ),
                Text(
                  '${_goalController.text.length}/$_maxCharacters',
                  style: TextStyle(
                    fontSize: context.labelExtraSmallFontSize,
                    color: colors.buttonTextColor.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSetGoalButton(BuildContext context, AppThemeColor colors) {
    final hasText = _goalController.text.trim().isNotEmpty;

    return SizedBox(
      width: double.infinity,
      height: fiftySixPx,
      child: ElevatedButton(
        onPressed: hasText ? _saveGoalAndNavigate : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.buttonTextColor,
          foregroundColor: colors.primaryColor100,
          disabledBackgroundColor: colors.buttonTextColor.withValues(alpha: 0.5),
          disabledForegroundColor: colors.primaryColor100.withValues(alpha: 0.5),
          shape: RoundedRectangleBorder(borderRadius: radius12),
          elevation: 0,
        ),
        child: Text(
          'Set this month\'s goal',
          style: TextStyle(
            fontSize: context.buttonTextFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildSetLaterButton(BuildContext context, AppThemeColor colors) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: _skipAndNavigate,
        style: TextButton.styleFrom(
          foregroundColor: colors.buttonTextColor.withValues(alpha: 0.9),
          padding: EdgeInsets.symmetric(vertical: twelvePx),
        ),
        child: Text(
          'Set my goal later',
          style: TextStyle(
            fontSize: context.bodyMediumFontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
