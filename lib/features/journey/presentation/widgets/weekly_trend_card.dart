import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/features/journey/domain/entities/weekly_trend.dart';

class WeeklyTrendCard extends StatelessWidget {
  final WeeklyTrend trend;
  final IconData icon;
  final Color iconColor;
  final Color accentColor;

  const WeeklyTrendCard({
    super.key,
    required this.trend,
    required this.icon,
    required this.iconColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final cardBgColor = const Color(0xFF1A3A32);
    final dotActiveColor = accentColor;
    final dotInactiveColor = Colors.white.withValues(alpha: 0.3);

    return Container(
      margin: paddingH12,
      padding: padding16,
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: radius12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon and title
          Row(
            children: [
              Container(
                padding: padding6,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.2),
                  borderRadius: radius6,
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 18,
                ),
              ),
              gapW10,
              Text(
                trend.type == TrendType.quranReading
                    ? 'Quran reading'
                    : 'Prayer tracking',
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w600,
                  color: iconColor,
                ),
              ),
            ],
          ),
          gapH12,
          // Summary and weekly dots
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: _extractValue(trend.summaryText),
                      style: TextStyle(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                    ),
                    TextSpan(
                      text: _extractLabel(trend.summaryText),
                      style: TextStyle(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              // Weekly dots
              Row(
                children: trend.dailyData.map((data) {
                  final isActive = data.value > 0;
                  final isToday = _isToday(data.date);
                  return Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: _buildDot(
                      isActive: isActive,
                      isToday: isToday,
                      activeColor: dotActiveColor,
                      inactiveColor: dotInactiveColor,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          // Motivational message if present
          if (trend.motivationalMessage != null) ...[
            gapH12,
            Container(
              padding: padding12,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: radius8,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: const Color(0xFFFFE066),
                    size: 18,
                  ),
                  gapW8,
                  Expanded(
                    child: Text(
                      trend.motivationalMessage!,
                      style: TextStyle(
                        fontSize: context.bodySmallFontSize,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDot({
    required bool isActive,
    required bool isToday,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive ? activeColor : inactiveColor,
        shape: BoxShape.circle,
        border: isToday
            ? Border.all(color: Colors.white, width: 1.5)
            : null,
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  String _extractValue(String text) {
    // Extract the number/value part from text like "0 mins read this week"
    final parts = text.split(' ');
    if (parts.isNotEmpty) {
      return parts[0];
    }
    return '';
  }

  String _extractLabel(String text) {
    // Extract everything after the number
    final parts = text.split(' ');
    if (parts.length > 1) {
      return ' ${parts.sublist(1).join(' ')}';
    }
    return '';
  }
}
