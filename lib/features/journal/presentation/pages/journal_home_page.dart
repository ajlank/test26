import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/journal/domain/entities/journal_entry.dart';
import 'package:one_ummah/features/journal/domain/repositories/journal_repository.dart';
import 'package:one_ummah/features/journal/presentation/pages/journal_entry_page.dart';
import 'package:one_ummah/features/journal/presentation/widgets/journal_calendar.dart';
import 'package:one_ummah/features/journal/presentation/widgets/journal_insights_widget.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_tracker_statistics_usecase.dart';
import 'package:one_ummah/shared/components/tabs/custom_tab_bar/custom_tab_bar.dart';

/// Journal home page with Entries and Insights tabs.
///
/// Features:
/// - AppBar with back button and centered "Journal" title
/// - Tab bar with "Entries" and "Insights" tabs
/// - Entries tab: Calendar view with filter chips and entry management
/// - Insights tab: Placeholder for future insights feature
class JournalHomePage extends StatefulWidget {
  const JournalHomePage({super.key});

  @override
  State<JournalHomePage> createState() => _JournalHomePageState();
}

class _JournalHomePageState extends State<JournalHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Calendar state
  DateTime _displayedMonth = DateTime.now();
  DateTime _selectedDate = DateTime.now();

  // Filter state
  _EntryFilter _selectedFilter = _EntryFilter.thisDay;

  // Entries loaded from repository
  List<JournalEntry> _entries = [];
  Set<DateTime> _datesWithEntries = {};
  bool _isLoading = true;
  int _streakCount = 0;
  String? _monthlyGoal;

  // Prayer tracker progress for the displayed month
  Map<int, DailyTrackerSummary> _monthlyPrayerProgress = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadEntries();
    _loadPrayerProgress();
  }

  Future<void> _loadEntries() async {
    try {
      final repository = locate<JournalRepository>();
      final entries = await repository.getEntries();
      final streakCount = await repository.getStreakCount();
      final now = DateTime.now();
      final monthlyGoal = await repository.getMonthlyGoal(now.month, now.year);
      if (mounted) {
        setState(() {
          _entries = entries;
          _datesWithEntries = entries
              .map((e) => DateTime(e.date.year, e.date.month, e.date.day))
              .toSet();
          _streakCount = streakCount;
          _monthlyGoal = monthlyGoal?.goal;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadPrayerProgress() async {
    try {
      final useCase = locate<GetTrackerStatisticsUseCase>();
      final monthlyStats = await useCase.getMonthlyStats(
        _displayedMonth.year,
        _displayedMonth.month,
      );
      if (mounted) {
        setState(() {
          _monthlyPrayerProgress = monthlyStats;
        });
      }
    } catch (e) {
      // Silently fail - calendar will just show no progress
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
    return 'Unknown';
  }

  HijriCalendar _getHijriDateForGregorian(DateTime date) {
    return HijriCalendar.fromDate(date);
  }

  void _onDateSelected(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void _onPreviousMonth() {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month - 1,
        1,
      );
    });
    _loadPrayerProgress();
  }

  void _onNextMonth() {
    // Don't allow navigation to future months
    final now = DateTime.now();
    final nextMonth = DateTime(
      _displayedMonth.year,
      _displayedMonth.month + 1,
      1,
    );
    if (nextMonth.year < now.year ||
        (nextMonth.year == now.year && nextMonth.month <= now.month)) {
      setState(() {
        _displayedMonth = nextMonth;
      });
      _loadPrayerProgress();
    }
  }

  bool _canGoNext() {
    final now = DateTime.now();
    return _displayedMonth.year < now.year ||
        (_displayedMonth.year == now.year &&
            _displayedMonth.month < now.month);
  }

  bool _hasEntryForSelectedDate() {
    return _datesWithEntries.any(
      (d) =>
          d.year == _selectedDate.year &&
          d.month == _selectedDate.month &&
          d.day == _selectedDate.day,
    );
  }

  Future<void> _navigateToJournalEntry() async {
    await context.navigatorPush(JournalEntryPage(entryDate: _selectedDate));
    // Reload entries when returning from the entry page
    _loadEntries();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(context, themeColor),
      body: Column(
        children: [
          // Tab bar
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: twelvePx,
              vertical: twelvePx,
            ),
            child: _buildTabBar(context, themeColor),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildEntriesTab(context, themeColor),
                _buildInsightsTab(context, themeColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppThemeColor themeColor,
  ) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: EdgeInsets.only(left: twelvePx),
          child: Icon(
            Icons.arrow_back_ios,
            color: themeColor.textPrimaryColor,
            size: twentyFourPx,
          ),
        ),
      ),
      title: Text(
        'Journal',
        style: TextStyle(
          fontSize: context.titleLargeFontSize,
          fontWeight: FontWeight.w700,
          color: themeColor.textPrimaryColor,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildTabBar(BuildContext context, AppThemeColor themeColor) {
    return CustomTabBar(
      tabController: _tabController,
      backgroundColor: themeColor.cardBgColor,
      border: Border.all(color: themeColor.primaryColor10),
      selectedColor: themeColor.primaryColor,
      unselectedLabelColor: themeColor.textPrimaryColor,
      labelColor: themeColor.buttonTextColor,
      selectedFontSize: context.bodyMediumFontSize,
      unselectedFontSize: context.bodyMediumFontSize,
      tabs: const [
        Tab(text: 'Entries'),
        Tab(text: 'Insights'),
      ],
    );
  }

  Widget _buildEntriesTab(BuildContext context, AppThemeColor themeColor) {
    final hijriDate = _getHijriDateForGregorian(_displayedMonth);
    final islamicMonthName = _getHijriMonthName(hijriDate.hMonth);
    final islamicYear = hijriDate.hYear;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: twelvePx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Calendar widget
          JournalCalendar(
            displayedMonth: _displayedMonth,
            selectedDate: _selectedDate,
            datesWithEntries: _datesWithEntries,
            monthlyProgress: _monthlyPrayerProgress,
            islamicMonthName: islamicMonthName,
            islamicYear: islamicYear,
            onDateSelected: _onDateSelected,
            onPreviousMonth: _onPreviousMonth,
            onNextMonth: _onNextMonth,
            canGoNext: _canGoNext(),
            canGoPrevious: true,
          ),

          gapH16,

          // Filter chips
          _buildFilterChips(context, themeColor),

          gapH24,

          // Entry content or empty state
          if (_hasEntryForSelectedDate())
            _buildEntryContent(context, themeColor)
          else
            _buildEmptyState(context, themeColor),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context, AppThemeColor themeColor) {
    return Row(
      children: [
        _FilterChip(
          label: 'This Day',
          isSelected: _selectedFilter == _EntryFilter.thisDay,
          onTap: () {
            setState(() {
              _selectedFilter = _EntryFilter.thisDay;
            });
          },
          themeColor: themeColor,
        ),
        gapW8,
        _FilterChip(
          label: 'All Entries',
          isSelected: _selectedFilter == _EntryFilter.allEntries,
          onTap: () {
            setState(() {
              _selectedFilter = _EntryFilter.allEntries;
            });
          },
          themeColor: themeColor,
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, AppThemeColor themeColor) {
    return Column(
      children: [
        gapH32,
        Center(
          child: Text(
            'You have yet to add a journal entry for this day!',
            style: TextStyle(
              fontSize: context.bodyMediumFontSize,
              color: themeColor.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        gapH24,
        _buildAddEntryButton(context, themeColor),
      ],
    );
  }

  Widget _buildEntryContent(BuildContext context, AppThemeColor themeColor) {
    // Find entry for selected date
    final entry = _entries.firstWhere(
      (e) =>
          e.date.year == _selectedDate.year &&
          e.date.month == _selectedDate.month &&
          e.date.day == _selectedDate.day,
      orElse: () => JournalEntry.empty(
        id: JournalEntry.generateId(_selectedDate),
        date: _selectedDate,
      ),
    );

    if (!entry.hasContent) {
      return _buildEmptyState(context, themeColor);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Entry summary card
        Container(
          width: double.infinity,
          padding: padding16,
          decoration: BoxDecoration(
            color: themeColor.cardBgColor,
            borderRadius: radius16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Reflections
              if (entry.reflections != null && entry.reflections!.isNotEmpty) ...[
                Text(
                  'Reflections',
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    fontWeight: FontWeight.w500,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
                gapH8,
                Text(
                  entry.reflections!,
                  style: TextStyle(
                    fontSize: context.bodyMediumFontSize,
                    color: themeColor.textPrimaryColor,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                gapH16,
              ],
              // Emotions
              if (entry.emotions.isNotEmpty) ...[
                Text(
                  'Emotions',
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    fontWeight: FontWeight.w500,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
                gapH8,
                Wrap(
                  spacing: eightPx,
                  runSpacing: eightPx,
                  children: entry.emotions.map((emotion) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: twelvePx,
                        vertical: sixPx,
                      ),
                      decoration: BoxDecoration(
                        color: emotion.color.withValues(alpha: 0.2),
                        borderRadius: radius20,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(emotion.emoji),
                          gapW4,
                          Text(
                            emotion.label,
                            style: TextStyle(
                              fontSize: context.bodySmallFontSize,
                              color: themeColor.textPrimaryColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                gapH16,
              ],
              // Prayers completed
              if (entry.completedPrayers.isNotEmpty) ...[
                Text(
                  'Prayers: ${entry.completedPrayers.length}/5 completed',
                  style: TextStyle(
                    fontSize: context.bodySmallFontSize,
                    color: themeColor.textSecondaryColor,
                  ),
                ),
                gapH8,
              ],
              // Fasting
              if (entry.didFast) ...[
                Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColor.primaryColorLight100,
                      size: sixteenPx,
                    ),
                    gapW4,
                    Text(
                      'Fasted today',
                      style: TextStyle(
                        fontSize: context.bodySmallFontSize,
                        color: themeColor.textPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        gapH16,
        // Edit entry button
        SizedBox(
          width: double.infinity,
          height: fiftySixPx,
          child: OutlinedButton(
            onPressed: _navigateToJournalEntry,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColor.primaryColorLight100),
              shape: RoundedRectangleBorder(borderRadius: radius12),
            ),
            child: Text(
              'Edit entry',
              style: TextStyle(
                fontSize: context.buttonTextFontSize,
                fontWeight: FontWeight.w600,
                color: AppColor.primaryColorLight100,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddEntryButton(BuildContext context, AppThemeColor themeColor) {
    return SizedBox(
      width: double.infinity,
      height: fiftySixPx,
      child: ElevatedButton(
        onPressed: _navigateToJournalEntry,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColorLight100,
          foregroundColor: AppColor.white,
          shape: RoundedRectangleBorder(borderRadius: radius12),
          elevation: 0,
        ),
        child: Text(
          'Add today\'s entry',
          style: TextStyle(
            fontSize: context.buttonTextFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildInsightsTab(BuildContext context, AppThemeColor themeColor) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_entries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.insights_rounded,
              size: eightyPx,
              color: themeColor.primaryColor.withValues(alpha: 0.5),
            ),
            gapH16,
            Text(
              'No entries yet',
              style: TextStyle(
                fontSize: context.headlineMediumFontSize,
                fontWeight: FontWeight.w600,
                color: themeColor.textPrimaryColor,
              ),
            ),
            gapH8,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: fortyPx),
              child: Text(
                'Start adding journal entries to see your insights and track your spiritual journey.',
                style: TextStyle(
                  fontSize: context.bodyMediumFontSize,
                  color: themeColor.textSecondaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      );
    }

    return JournalInsightsWidget(
      entries: _entries,
      streakCount: _streakCount,
      monthlyGoal: _monthlyGoal,
    );
  }
}

/// Filter options for journal entries
enum _EntryFilter {
  thisDay,
  allEntries,
}

/// A filter chip widget for selecting entry filters
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final AppThemeColor themeColor;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: twelvePx,
          vertical: eightPx,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? themeColor.primaryColor
              : themeColor.cardBgColor,
          borderRadius: radius50,
          border: Border.all(
            color: isSelected
                ? themeColor.primaryColor
                : themeColor.primaryColor10,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: context.bodySmallFontSize,
            fontWeight: FontWeight.w500,
            color: isSelected
                ? themeColor.buttonTextColor
                : themeColor.textPrimaryColor,
          ),
        ),
      ),
    );
  }
}
