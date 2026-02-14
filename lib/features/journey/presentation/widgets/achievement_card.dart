import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/journey/domain/entities/streak_info.dart';

class AchievementCard extends StatelessWidget {
  final StreakInfo streakInfo;
  final String title;
  final String subtitle;
  final Widget icon;
  final VoidCallback? onShare;

  const AchievementCard({
    super.key,
    required this.streakInfo,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    final cardBgColor = const Color(0xFF1A3A32);
    final accentColor = const Color(0xFF7CED9B);

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: radius12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${streakInfo.currentStreak}-day',
                            style: TextStyle(
                              fontSize: context.bodyMediumFontSize,
                              fontWeight: FontWeight.w700,
                              color: accentColor,
                            ),
                          ),
                          TextSpan(
                            text: '\n$subtitle',
                            style: TextStyle(
                              fontSize: context.bodyMediumFontSize,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              gapW8,
              icon,
            ],
          ),
          gapH12,
          // Share button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onShare,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2A5A4A),
                foregroundColor: Colors.white,
                padding: paddingH12V8,
                shape: RoundedRectangleBorder(
                  borderRadius: radius8,
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.share, size: 16),
              label: Text(
                'Share',
                style: TextStyle(
                  fontSize: context.bodySmallFontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Flame icon widget for streak achievement
class FlameIcon extends StatelessWidget {
  final double size;

  const FlameIcon({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Color(0xFFFF6B35),
            Color(0xFFFFE066),
            Color(0xFF7CED9B),
          ],
        ),
        borderRadius: BorderRadius.circular(size / 4),
      ),
      child: Icon(
        Icons.local_fire_department,
        color: Colors.white,
        size: size * 0.6,
      ),
    );
  }
}

/// Prayer journey icon widget
class PrayerJourneyIcon extends StatelessWidget {
  final double size;

  const PrayerJourneyIcon({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF4CAF50),
        borderRadius: BorderRadius.circular(size / 4),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 4,
            top: 4,
            child: Container(
              width: size - 8,
              height: size - 8,
              decoration: BoxDecoration(
                color: const Color(0xFF7CED9B),
                borderRadius: BorderRadius.circular((size - 8) / 4),
              ),
            ),
          ),
          Center(
            child: Icon(
              Icons.calendar_today,
              color: Colors.white,
              size: size * 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
