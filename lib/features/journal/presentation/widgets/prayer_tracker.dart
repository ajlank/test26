import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';

/// Represents different types of prayers for tracking
enum JournalPrayerType {
  fajr('Fajr'),
  dhuhr('Dhuhr'),
  asr('Asr'),
  maghrib('Maghrib'),
  isha('Isha'),
  tahajjud('Tahajjud'),
  witr('Witr');

  const JournalPrayerType(this.displayName);
  final String displayName;

  /// Returns only the five daily obligatory prayers
  static List<JournalPrayerType> get dailyPrayers => [
        JournalPrayerType.fajr,
        JournalPrayerType.dhuhr,
        JournalPrayerType.asr,
        JournalPrayerType.maghrib,
        JournalPrayerType.isha,
      ];

  /// Returns optional prayers (Tahajjud, Witr)
  static List<JournalPrayerType> get optionalPrayers => [
        JournalPrayerType.tahajjud,
        JournalPrayerType.witr,
      ];
}

/// A widget that displays prayer tracking for the journal
class PrayerTracker extends StatelessWidget {
  /// Set of completed prayer types
  final Set<JournalPrayerType> completedPrayers;

  /// Callback when a prayer is toggled
  final ValueChanged<JournalPrayerType> onPrayerToggle;

  /// Callback when info icon is tapped (for optional prayers)
  final ValueChanged<JournalPrayerType>? onInfoTap;

  const PrayerTracker({
    super.key,
    required this.completedPrayers,
    required this.onPrayerToggle,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Which prayers have you completed today?',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH16,
          // Daily prayers row (5 circular checkboxes)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: JournalPrayerType.dailyPrayers.map((prayer) {
              final bool isCompleted = completedPrayers.contains(prayer);
              return _PrayerCheckbox(
                label: prayer.displayName,
                isCompleted: isCompleted,
                onTap: () => onPrayerToggle(prayer),
              );
            }).toList(),
          ),
          gapH20Pixels,
          // Optional prayers section
          _OptionalPrayerItem(
            label: 'Tahajjud Prayers',
            isCompleted: completedPrayers.contains(JournalPrayerType.tahajjud),
            onTap: () => onPrayerToggle(JournalPrayerType.tahajjud),
            onInfoTap: onInfoTap != null
                ? () => onInfoTap!(JournalPrayerType.tahajjud)
                : null,
          ),
          gapH12,
          _OptionalPrayerItem(
            label: 'Witr Prayers',
            isCompleted: completedPrayers.contains(JournalPrayerType.witr),
            onTap: () => onPrayerToggle(JournalPrayerType.witr),
            onInfoTap: onInfoTap != null
                ? () => onInfoTap!(JournalPrayerType.witr)
                : null,
          ),
        ],
      ),
    );
  }
}

class _PrayerCheckbox extends StatelessWidget {
  final String label;
  final bool isCompleted;
  final VoidCallback onTap;

  const _PrayerCheckbox({
    required this.label,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: fortyPx,
            height: fortyPx,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted
                  ? AppColor.primaryColorLight100
                  : Colors.transparent,
              border: isCompleted
                  ? null
                  : Border.all(
                      color: themeColor.borderColor,
                      width: twoPx,
                    ),
            ),
            child: isCompleted
                ? const Icon(
                    Icons.check,
                    color: AppColor.white,
                    size: twentyFourPx,
                  )
                : null,
          ),
          gapH6,
          Text(
            label,
            style: TextStyle(
              fontSize: context.labelExtraSmallFontSize,
              fontWeight: FontWeight.w500,
              color: isCompleted
                  ? AppColor.primaryColorLight100
                  : themeColor.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionalPrayerItem extends StatelessWidget {
  final String label;
  final bool isCompleted;
  final VoidCallback onTap;
  final VoidCallback? onInfoTap;

  const _OptionalPrayerItem({
    required this.label,
    required this.isCompleted,
    required this.onTap,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding12,
        decoration: BoxDecoration(
          color: isCompleted
              ? AppColor.primaryColorLight100.withValues(alpha: 0.1)
              : themeColor.backgroundColor,
          borderRadius: radius12,
          border: Border.all(
            color: isCompleted
                ? AppColor.primaryColorLight100.withValues(alpha: 0.3)
                : themeColor.borderColor,
            width: onePx,
          ),
        ),
        child: Row(
          children: [
            // Checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: twentyFourPx,
              height: twentyFourPx,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? AppColor.primaryColorLight100
                    : Colors.transparent,
                border: isCompleted
                    ? null
                    : Border.all(
                        color: themeColor.subTitleColor,
                        width: twoPx,
                      ),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      color: AppColor.white,
                      size: sixteenPx,
                    )
                  : null,
            ),
            gapW12,
            // Label
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w500,
                  color: themeColor.textPrimaryColor,
                  decoration:
                      isCompleted ? TextDecoration.lineThrough : null,
                  decorationColor: themeColor.subTitleColor,
                ),
              ),
            ),
            // Info icon
            if (onInfoTap != null)
              GestureDetector(
                onTap: onInfoTap,
                child: Icon(
                  Icons.info_outline,
                  color: themeColor.primaryColor,
                  size: twentyPx,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
