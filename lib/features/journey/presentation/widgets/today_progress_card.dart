import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/journey/domain/entities/journey_stats.dart';
import 'package:one_ummah/features/journey/presentation/widgets/animated_circular_progress.dart';

class TodayProgressCard extends StatelessWidget {
  final JourneyStats stats;
  final bool animateProgress;

  const TodayProgressCard({
    super.key,
    required this.stats,
    this.animateProgress = true,
  });

  @override
  Widget build(BuildContext context) {
    // Colors matching the reference design
    final primaryGreen = const Color(0xFF7CED9B); // Outer ring - overall
    final secondaryYellow = const Color(0xFFFFE066); // Middle ring - prayers
    final tertiaryCyan = const Color(0xFF4DE8E0); // Inner ring - quran
    final cardBgColor = const Color(0xFF1A3A32); // Dark teal card background

    return Container(
      margin: paddingH12,
      padding: padding16,
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: radius16,
      ),
      child: Row(
        children: [
          // Circular Progress Chart
          AnimatedCircularProgress(
            overallProgress: animateProgress ? stats.overallProgress : 0,
            prayerProgress: animateProgress ? stats.prayerProgress : 0,
            quranProgress: animateProgress ? stats.quranProgress : 0,
            primaryColor: primaryGreen,
            secondaryColor: secondaryYellow,
            tertiaryColor: tertiaryCyan,
            backgroundColor: Colors.white,
            size: 100,
            strokeWidth: 8,
          ),
          gapW16,
          // Progress Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today's Progress",
                  style: TextStyle(
                    fontSize: context.headlineMediumFontSize,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                gapH12,
                // Prayer Stats
                _buildStatRow(
                  context,
                  label: 'Prayers',
                  value: '${stats.prayersCompleted}/${stats.totalPrayers} tracked',
                  color: secondaryYellow,
                ),
                gapH6,
                // Quran Stats
                _buildStatRow(
                  context,
                  label: 'Quran',
                  value: '${stats.quranMinutesRead}/${stats.quranMinutesGoal} mins read',
                  color: tertiaryCyan,
                ),
                gapH6,
                // Check-in Status
                _buildStatRow(
                  context,
                  label: 'Check in',
                  value: stats.dailyCheckInDone ? 'Done' : 'Pending',
                  color: primaryGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    BuildContext context, {
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
        gapW8,
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ),
      ],
    );
  }
}
