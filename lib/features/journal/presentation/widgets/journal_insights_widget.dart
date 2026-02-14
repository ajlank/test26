import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/presentation/widgets/emotion_selector.dart';
import 'package:one_ummah/features/journal/presentation/widgets/sunnah_checklist.dart';

/// Journal insights widget that displays statistics and analytics
/// for journal entries including streaks, emotions, prayers, and more.
class JournalInsightsWidget extends StatefulWidget {
  /// List of journal entries to calculate statistics from
  final List<JournalEntry> entries;

  /// Current streak count
  final int streakCount;

  /// Monthly goal text
  final String? monthlyGoal;

  /// Callback when "Edit monthly goal" is tapped
  final VoidCallback? onEditGoalTap;

  /// Callback when info icon is tapped on streak card
  final VoidCallback? onStreakInfoTap;

  const JournalInsightsWidget({
    super.key,
    required this.entries,
    required this.streakCount,
    this.monthlyGoal,
    this.onEditGoalTap,
    this.onStreakInfoTap,
  });

  @override
  State<JournalInsightsWidget> createState() => _JournalInsightsWidgetState();
}

class _JournalInsightsWidgetState extends State<JournalInsightsWidget> {
  /// Selected time period filter: 0 = This Week, 1 = This Month
  int _selectedTimePeriod = 0;

  /// Get entries filtered by selected time period
  List<JournalEntry> get _filteredEntries {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (_selectedTimePeriod == 0) {
      // This Week - entries from the last 7 days
      final weekStart = today.subtract(const Duration(days: 6));
      return widget.entries.where((entry) {
        final entryDate = DateTime(
          entry.date.year,
          entry.date.month,
          entry.date.day,
        );
        return entryDate.isAfter(weekStart.subtract(const Duration(days: 1))) &&
            entryDate.isBefore(today.add(const Duration(days: 1)));
      }).toList();
    } else {
      // This Month - entries from current month
      return widget.entries.where((entry) {
        return entry.date.year == now.year && entry.date.month == now.month;
      }).toList();
    }
  }

  /// Calculate emotion counts from filtered entries
  Map<String, int> get _emotionCounts {
    final counts = <String, int>{};
    for (final entry in _filteredEntries) {
      for (final emotion in entry.emotions) {
        final id = emotion.name;
        counts[id] = (counts[id] ?? 0) + 1;
      }
    }
    return counts;
  }

  /// Calculate fasting days from filtered entries
  int get _fastingDays {
    return _filteredEntries.where((entry) => entry.didFast).length;
  }

  /// Calculate prayer counts from filtered entries
  Map<String, int> get _prayerCounts {
    final counts = <String, int>{
      'Fajr': 0,
      'Dhuhr': 0,
      'Asr': 0,
      'Maghrib': 0,
      'Isha': 0,
    };
    for (final entry in _filteredEntries) {
      for (final prayer in entry.completedPrayers) {
        final name = prayer.name;
        counts[name] = (counts[name] ?? 0) + 1;
      }
    }
    return counts;
  }

  /// Calculate sunnah counts from filtered entries
  Map<String, int> get _sunnahCounts {
    final counts = <String, int>{};
    // Get all sunnah items from default categories for labels
    final sunnahLabels = <String, String>{};
    for (final category in SunnahCategory.defaultCategories) {
      for (final item in category.items) {
        sunnahLabels[item.id] = item.label;
      }
    }

    for (final entry in _filteredEntries) {
      for (final sunnahId in entry.completedSunnah) {
        final label = sunnahLabels[sunnahId] ?? sunnahId;
        counts[label] = (counts[label] ?? 0) + 1;
      }
    }
    return counts;
  }

  /// Calculate sadaqah counts from filtered entries
  Map<String, int> get _sadaqahCounts {
    final counts = <String, int>{};
    for (final entry in _filteredEntries) {
      for (final sadaqahId in entry.completedSadaqah) {
        counts[sadaqahId] = (counts[sadaqahId] ?? 0) + 1;
      }
    }
    return counts;
  }

  @override
  Widget build(BuildContext context) {
    final emotionCounts = _emotionCounts;
    final prayerCounts = _prayerCounts;
    final sunnahCounts = _sunnahCounts;
    final sadaqahCounts = _sadaqahCounts;

    return SingleChildScrollView(
      padding: paddingH12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gapH16,
          // Monthly Goal Card
          if (widget.monthlyGoal != null && widget.monthlyGoal!.isNotEmpty)
            _MonthlyGoalCard(
              goalText: widget.monthlyGoal!,
              onEditTap: widget.onEditGoalTap,
            ),
          if (widget.monthlyGoal != null && widget.monthlyGoal!.isNotEmpty)
            gapH16,
          // Journal Streak Count Card
          _JournalStreakCard(
            currentStreak: widget.streakCount,
            onInfoTap: widget.onStreakInfoTap,
          ),
          gapH20Pixels,
          // Time Period Tabs
          _TimePeriodTabs(
            selectedIndex: _selectedTimePeriod,
            onTabChanged: (index) {
              setState(() {
                _selectedTimePeriod = index;
              });
            },
          ),
          gapH16,
          // Emotions Statistics
          if (emotionCounts.isNotEmpty)
            _EmotionsStatisticsCard(
              isThisWeek: _selectedTimePeriod == 0,
              emotionCounts: emotionCounts,
            ),
          if (emotionCounts.isNotEmpty) gapH16,
          // Fasting Statistics Card
          _FastingStatisticsCard(
            isThisWeek: _selectedTimePeriod == 0,
            daysFasted: _fastingDays,
          ),
          gapH16,
          // Prayers Statistics Card
          _PrayersStatisticsCard(
            isThisWeek: _selectedTimePeriod == 0,
            prayerCounts: prayerCounts,
          ),
          if (sunnahCounts.isNotEmpty) gapH16,
          // Sunnah Statistics Card
          if (sunnahCounts.isNotEmpty)
            _SunnahStatisticsCard(
              isThisWeek: _selectedTimePeriod == 0,
              sunnahCounts: sunnahCounts,
            ),
          if (sadaqahCounts.isNotEmpty) gapH16,
          // Sadaqah Statistics Card
          if (sadaqahCounts.isNotEmpty)
            _SadaqahStatisticsCard(
              isThisWeek: _selectedTimePeriod == 0,
              sadaqahCounts: sadaqahCounts,
            ),
          gapH32,
        ],
      ),
    );
  }
}

/// Monthly Goal Card showing the user's current goal
class _MonthlyGoalCard extends StatelessWidget {
  final String goalText;
  final VoidCallback? onEditTap;

  const _MonthlyGoalCard({
    required this.goalText,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Monthly Goal',
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w500,
              color: themeColor.textSecondaryColor,
            ),
          ),
          gapH8,
          Text(
            goalText,
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH12,
          GestureDetector(
            onTap: onEditTap,
            child: Text(
              'Edit monthly goal',
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w500,
                color: AppColor.primaryColorLight100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Journal Streak Card showing streak progress
class _JournalStreakCard extends StatelessWidget {
  final int currentStreak;
  final VoidCallback? onInfoTap;

  const _JournalStreakCard({
    required this.currentStreak,
    this.onInfoTap,
  });

  // Streak milestones
  static const List<int> milestones = [1, 3, 7, 21, 28, 40];

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row with info icon
          Row(
            children: [
              Text(
                'Journal streak count',
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.w600,
                  color: themeColor.textPrimaryColor,
                ),
              ),
              gapW8,
              GestureDetector(
                onTap: onInfoTap,
                child: Icon(
                  Icons.info_outline,
                  color: themeColor.textSecondaryColor,
                  size: eighteenPx,
                ),
              ),
            ],
          ),
          gapH20Pixels,
          // Streak progress indicator
          _StreakProgressIndicator(
            currentStreak: currentStreak,
            milestones: milestones,
          ),
        ],
      ),
    );
  }
}

/// Streak progress indicator with milestones
class _StreakProgressIndicator extends StatelessWidget {
  final int currentStreak;
  final List<int> milestones;

  const _StreakProgressIndicator({
    required this.currentStreak,
    required this.milestones,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Row(
      children: [
        // Fire icon at start
        Icon(
          Icons.local_fire_department,
          color: AppColor.warningColor,
          size: twentyFourPx,
        ),
        gapW8,
        // Milestone dots with lines
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: milestones.asMap().entries.map((entry) {
              final int index = entry.key;
              final int milestone = entry.value;
              final bool isReached = currentStreak >= milestone;
              final bool isLast = index == milestones.length - 1;

              return Expanded(
                child: Row(
                  children: [
                    // Milestone dot with number
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: twentyFourPx,
                          height: twentyFourPx,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isReached
                                ? AppColor.primaryColorLight100
                                : themeColor.borderColor,
                          ),
                          child: Center(
                            child: isReached
                                ? Icon(
                                    Icons.check,
                                    color: AppColor.white,
                                    size: fourteenPx,
                                  )
                                : null,
                          ),
                        ),
                        gapH4,
                        Text(
                          milestone.toString(),
                          style: TextStyle(
                            fontSize: context.labelExtraSmallFontSize,
                            fontWeight: FontWeight.w500,
                            color: isReached
                                ? AppColor.primaryColorLight100
                                : themeColor.textSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                    // Connecting line (except for last item)
                    if (!isLast)
                      Expanded(
                        child: Container(
                          height: twoPx,
                          margin: const EdgeInsets.only(bottom: twentyPx),
                          color: currentStreak >= milestones[index + 1]
                              ? AppColor.primaryColorLight100
                              : themeColor.borderColor,
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

/// Time period filter tabs
class _TimePeriodTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const _TimePeriodTabs({
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _FilterChip(
          label: 'This Week',
          isSelected: selectedIndex == 0,
          onTap: () => onTabChanged(0),
        ),
        gapW8,
        _FilterChip(
          label: 'This Month',
          isSelected: selectedIndex == 1,
          onTap: () => onTabChanged(1),
        ),
      ],
    );
  }
}

/// Filter chip for time period selection
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: twelvePx,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColor.primaryColorLight100
              : themeColor.cardBgColor,
          borderRadius: radius20,
          border: Border.all(
            color: isSelected
                ? AppColor.primaryColorLight100
                : themeColor.borderColor,
            width: onePx,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w500,
            color: isSelected ? AppColor.white : themeColor.textPrimaryColor,
          ),
        ),
      ),
    );
  }
}

/// Emotions statistics card
class _EmotionsStatisticsCard extends StatelessWidget {
  final bool isThisWeek;
  final Map<String, int> emotionCounts;

  const _EmotionsStatisticsCard({
    required this.isThisWeek,
    required this.emotionCounts,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final String period = isThisWeek ? 'this week' : 'this month';

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'The emotions felt most often $period',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH16,
          // Emotion badges with counts
          Wrap(
            spacing: eightPx,
            runSpacing: eightPx,
            children: Emotion.defaultEmotions.map((emotion) {
              final int count = emotionCounts[emotion.id] ?? 0;
              return _EmotionBadge(
                emotion: emotion,
                count: count,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Emotion badge showing emotion with count
class _EmotionBadge extends StatelessWidget {
  final Emotion emotion;
  final int count;

  const _EmotionBadge({
    required this.emotion,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: twelvePx,
        vertical: sixPx,
      ),
      decoration: BoxDecoration(
        color: emotion.backgroundColor,
        borderRadius: radius20,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            emotion.emoji,
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
            ),
          ),
          gapW6,
          Text(
            emotion.label,
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w500,
              color: AppColor.white,
            ),
          ),
          gapW6,
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: sixPx,
              vertical: twoPx,
            ),
            decoration: BoxDecoration(
              color: AppColor.white.withValues(alpha: 0.3),
              borderRadius: radius10,
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: context.labelExtraSmallFontSize,
                fontWeight: FontWeight.w600,
                color: AppColor.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fasting statistics card
class _FastingStatisticsCard extends StatelessWidget {
  final bool isThisWeek;
  final int daysFasted;

  const _FastingStatisticsCard({
    required this.isThisWeek,
    required this.daysFasted,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final String period = isThisWeek ? 'this week' : 'this month';

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fasting performed $period',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH16,
          // Large number display
          Center(
            child: Column(
              children: [
                Text(
                  daysFasted.toString(),
                  style: TextStyle(
                    fontSize: context.displaySmallFontSize,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryColorLight100,
                  ),
                ),
                gapH4,
                Text(
                  'Days fasted',
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    fontWeight: FontWeight.w500,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Prayers statistics card
class _PrayersStatisticsCard extends StatelessWidget {
  final bool isThisWeek;
  final Map<String, int> prayerCounts;

  const _PrayersStatisticsCard({
    required this.isThisWeek,
    required this.prayerCounts,
  });

  static const List<String> dailyPrayers = [
    'Fajr',
    'Zohor',
    'Asr',
    'Maghrib',
    'Isha',
  ];

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final String period = isThisWeek ? 'this week' : 'this month';

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Prayers performed $period',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH8,
          Text(
            'Daily Prayers',
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w500,
              color: themeColor.textSecondaryColor,
            ),
          ),
          gapH16,
          // Prayer circles row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: dailyPrayers.map((prayer) {
              final int count = prayerCounts[prayer] ?? 0;
              return _PrayerCircle(
                prayerName: prayer,
                count: count,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Prayer circle showing prayer name and count
class _PrayerCircle extends StatelessWidget {
  final String prayerName;
  final int count;

  const _PrayerCircle({
    required this.prayerName,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: fortyPx,
          height: fortyPx,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.primaryColorLight100.withValues(alpha: 0.1),
            border: Border.all(
              color: AppColor.primaryColorLight100,
              width: twoPx,
            ),
          ),
          child: Center(
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.bold,
                color: AppColor.primaryColorLight100,
              ),
            ),
          ),
        ),
        gapH6,
        Text(
          prayerName,
          style: TextStyle(
            fontSize: context.labelExtraSmallFontSize,
            fontWeight: FontWeight.w500,
            color: themeColor.textSecondaryColor,
          ),
        ),
      ],
    );
  }
}

/// Sunnah statistics card
class _SunnahStatisticsCard extends StatelessWidget {
  final bool isThisWeek;
  final Map<String, int> sunnahCounts;

  const _SunnahStatisticsCard({
    required this.isThisWeek,
    required this.sunnahCounts,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final String period = isThisWeek ? 'this week' : 'this month';

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sunnah performed $period',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH8,
          Text(
            'General Sunnah',
            style: TextStyle(
              fontSize: context.bodySmallFontSize,
              fontWeight: FontWeight.w500,
              color: themeColor.textSecondaryColor,
            ),
          ),
          gapH16,
          // Sunnah items grid
          ...sunnahCounts.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: eightPx),
              child: _StatisticsItem(
                label: entry.key,
                count: entry.value,
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// Sadaqah statistics card
class _SadaqahStatisticsCard extends StatelessWidget {
  final bool isThisWeek;
  final Map<String, int> sadaqahCounts;

  const _SadaqahStatisticsCard({
    required this.isThisWeek,
    required this.sadaqahCounts,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final String period = isThisWeek ? 'this week' : 'this month';
    final List<MapEntry<String, int>> entries = sadaqahCounts.entries.toList();

    return Container(
      width: double.infinity,
      padding: padding16,
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        borderRadius: radius16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sadaqah performed $period',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              fontWeight: FontWeight.w600,
              color: themeColor.textPrimaryColor,
            ),
          ),
          gapH16,
          // Sadaqah items in 3 column grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1.0,
              crossAxisSpacing: eightPx,
              mainAxisSpacing: eightPx,
            ),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return _SadaqahGridItem(
                label: entry.key,
                count: entry.value,
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Statistics item showing label and count
class _StatisticsItem extends StatelessWidget {
  final String label;
  final int count;

  const _StatisticsItem({
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      padding: padding12,
      decoration: BoxDecoration(
        color: themeColor.backgroundColor,
        borderRadius: radius10,
        border: Border.all(
          color: themeColor.borderColor,
          width: onePx,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w500,
                color: themeColor.textPrimaryColor,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: fourPx,
            ),
            decoration: BoxDecoration(
              color: AppColor.primaryColorLight100.withValues(alpha: 0.1),
              borderRadius: radius8,
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: context.bodySmallFontSize,
                fontWeight: FontWeight.w600,
                color: AppColor.primaryColorLight100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Sadaqah grid item for 3-column layout
class _SadaqahGridItem extends StatelessWidget {
  final String label;
  final int count;

  const _SadaqahGridItem({
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Container(
      padding: padding8,
      decoration: BoxDecoration(
        color: themeColor.backgroundColor,
        borderRadius: radius10,
        border: Border.all(
          color: themeColor.borderColor,
          width: onePx,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: thirtyTwoPx,
            height: thirtyTwoPx,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.primaryColorLight100.withValues(alpha: 0.1),
            ),
            child: Center(
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColorLight100,
                ),
              ),
            ),
          ),
          gapH6,
          Text(
            label,
            style: TextStyle(
              fontSize: context.labelExtraSmallFontSize,
              fontWeight: FontWeight.w500,
              color: themeColor.textPrimaryColor,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
