import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/constants/animation_constants.dart';
import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/core/domain/entities/prayer_time_entity.dart';
import 'package:one_ummah/core/domain/extensions/prayer_type_extension.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/prayer_time/presentation/pages/prayer_time_page.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

class HomeSalahTracker extends StatelessWidget {
  final DailyTrackerSummary? trackerSummary;
  final DailyPrayerTimes? prayerTimes;
  final Function(PrayerType)? onTogglePrayer;
  final bool Function(PrayerType)? canTrackPrayer;

  const HomeSalahTracker({
    super.key,
    this.trackerSummary,
    this.prayerTimes,
    this.onTogglePrayer,
    this.canTrackPrayer,
  });

  List<_PrayerData> _buildPrayerData(BuildContext context) {
    final l10n = context.l10n;
    final prayers = <_PrayerData>[];

    // Map PrayerType to localized names
    String getLocalizedPrayerName(PrayerType type) {
      return switch (type) {
        PrayerType.fajr => l10n.fajr,
        PrayerType.sunrise => l10n.sunrise,
        PrayerType.duha => l10n.duha,
        PrayerType.dhuhr => l10n.dhuhr,
        PrayerType.asr => l10n.asr,
        PrayerType.sunset => l10n.sunset,
        PrayerType.maghrib => l10n.maghrib,
        PrayerType.isha => l10n.isha,
      };
    }

    for (final type in DailyTrackerSummary.mainPrayers) {
      final isCompleted = trackerSummary?.isCompleted(type) ?? false;
      final time = prayerTimes != null
          ? type.getTimeOnlyFrom(prayerTimes!)
          : null;
      final canTrack = canTrackPrayer?.call(type) ?? false;

      prayers.add(
        _PrayerData(
          type: type,
          name: getLocalizedPrayerName(type),
          time: time ?? '--:--',
          isCompleted: isCompleted,
          isEnabled: canTrack,
        ),
      );
    }

    return prayers;
  }

  /// Returns the count of consecutively completed prayers starting from Fajr.
  /// The track line only shows for sequential completions from the beginning.
  /// Example: If Fajr & Dhuhr are completed but not Asr, returns 2.
  /// If only Asr is completed (not Fajr/Dhuhr), returns 0.
  int _getSequentialCompletedCount(BuildContext context) {
    final prayers = _buildPrayerData(context);
    int count = 0;
    for (final prayer in prayers) {
      if (prayer.isCompleted) {
        count++;
      } else {
        break; // Stop counting at first non-completed prayer
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final prayers = _buildPrayerData(context);
    final completedCount = _getSequentialCompletedCount(context);

    return Padding(
      padding: paddingH12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgImage(SvgPath.icClockTime, width: twentyPx, height: twentyPx),
              gapW8,
              Text(
                l10n.salahTrackerTitle,
                style: TextStyle(
                  fontSize: context.titleLargeFontSize,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textPrimaryColorLight,
                ),
              ),
            ],
          ),
          gapH16,
          GestureDetector(
            onTap: () => context.navigatorPush(const PrayerTimePage()),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: eighteenPx,
              ),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(sixteenPx),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      // Each prayer item takes equal width
                      final itemWidth = constraints.maxWidth / prayers.length;
                      // Line starts from center of first item to center of last item
                      final lineStartOffset = itemWidth / 2;
                      final lineWidth = constraints.maxWidth - itemWidth;
                      return Stack(
                        children: [
                          // Continuous line connecting all circles
                          Positioned(
                            top: 18,
                            left: lineStartOffset,
                            right: lineStartOffset,
                            child: SizedBox(
                              height: 3,
                              child: CustomPaint(
                                size: Size(lineWidth, 3),
                                painter: _SalahLinePainter(
                                  completedCount: completedCount,
                                  totalCount: prayers.length,
                                  activeColor: AppColor.homeAppBarBgColor,
                                  inactiveColor: AppColor.homeAppBarBgColor
                                      .withValues(alpha: 0.1),
                                ),
                              ),
                            ),
                          ),
                          // Prayer items on top
                          Row(
                            children: prayers.map((prayer) {
                              return Expanded(
                                child: _PrayerTimeItem(
                                  name: prayer.name,
                                  time: prayer.time,
                                  isCompleted: prayer.isCompleted,
                                  isEnabled: prayer.isEnabled,
                                  onTap:
                                      onTogglePrayer != null && prayer.isEnabled
                                      ? () => onTogglePrayer!(prayer.type)
                                      : null,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrayerTimeItem extends StatelessWidget {
  final String name;
  final String time;
  final bool isCompleted;
  final bool isEnabled;
  final VoidCallback? onTap;

  const _PrayerTimeItem({
    required this.name,
    required this.time,
    required this.isCompleted,
    required this.isEnabled,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circle indicator - always solid background to cover the line
          AnimatedContainer(
            duration: AnimationDurations.quick,
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted ? AppColor.homeAppBarBgColor : AppColor.white,
              border: isCompleted
                  ? Border.all(
                      color: AppColor.homeAppBarBgColor.withValues(alpha: 0.3),
                      width: 2,
                    )
                  : Border.all(
                      color: isEnabled
                          ? AppColor.homeAppBarBgColor
                          : AppColor.homeAppBarBgColor.withValues(alpha: 0.3),
                      width: isEnabled ? 2.5 : 2,
                    ),
            ),
            child: isCompleted
                ? const Icon(Icons.check, color: AppColor.white, size: 20)
                : !isEnabled
                ? Center(
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.homeAppBarBgColor.withValues(
                          alpha: 0.15,
                        ),
                      ),
                    ),
                  )
                : null,
          ),
          gapH8,
          // Prayer name
          Text(
            name,
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w600,
              color: isEnabled
                  ? AppColor.textPrimaryColorLight
                  : AppColor.textSecondaryColorLight,
            ),
          ),
          SizedBox(height: fourPx),
          // Prayer time
          Text(
            time.toLocalizedNumber(context),
            style: TextStyle(
              fontSize: context.labelSmallFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.textSecondaryColorLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _SalahLinePainter extends CustomPainter {
  final int completedCount;
  final int totalCount;
  final Color activeColor;
  final Color inactiveColor;

  _SalahLinePainter({
    required this.completedCount,
    required this.totalCount,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    // Calculate segment width (4 segments for 5 prayers)
    final segmentWidth = size.width / (totalCount - 1);

    // Draw segments
    for (int i = 0; i < totalCount - 1; i++) {
      // Segment i connects prayer at index i to prayer at index i+1.
      // It's active only if BOTH prayers are completed sequentially from start.
      // So segment i is active when (i+1) < completedCount, i.e., i < completedCount - 1
      final isSegmentActive = i < completedCount - 1;
      paint.color = isSegmentActive ? activeColor : inactiveColor;

      final startX = segmentWidth * i;
      final endX = segmentWidth * (i + 1);

      canvas.drawLine(Offset(startX, 0), Offset(endX, 0), paint);
    }
  }

  @override
  bool shouldRepaint(_SalahLinePainter oldDelegate) {
    return oldDelegate.completedCount != completedCount;
  }
}

class _PrayerData {
  final PrayerType type;
  final String name;
  final String time;
  final bool isCompleted;
  final bool isEnabled;

  const _PrayerData({
    required this.type,
    required this.name,
    required this.time,
    required this.isCompleted,
    required this.isEnabled,
  });
}
