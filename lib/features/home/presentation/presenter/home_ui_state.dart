import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/core/domain/entities/daily_prayer_times.dart';
import 'package:one_ummah/features/home/domain/entities/daily_content_entity.dart';
import 'package:one_ummah/features/home/domain/entities/home_announcement_entity.dart';
import 'package:one_ummah/features/qiblah/domain/entities/qiblah_direction.dart';
import 'package:one_ummah/features/tracker/domain/entities/daily_tracker_summary.dart';

class HomeUiState extends BaseUiState {
  final Set<int> expandedSubCategoryIds;
  final bool isBannerExpanded;
  final DailyPrayerTimes? prayerTimes;
  final DailyTrackerSummary? trackerSummary;
  final List<DailyContentEntity> dailyContent;
  final bool isDailyContentLoading;
  final QiblahDirection? qiblahDirection;
  final HomeAnnouncementEntity? announcement;
  final int currentIndex;
  final bool isBackPressedOnce;

  const HomeUiState({
    required super.isLoading,
    super.userMessage,
    required this.expandedSubCategoryIds,
    this.isBannerExpanded = false,
    this.prayerTimes,
    this.trackerSummary,
    this.dailyContent = const [],
    this.isDailyContentLoading = false,
    this.qiblahDirection,
    this.announcement,
    this.currentIndex = 0,
    this.isBackPressedOnce = false,
  });

  factory HomeUiState.initial() {
    return const HomeUiState(
      isLoading: false,
      userMessage: null,
      expandedSubCategoryIds: {},
      isBannerExpanded: false,
      prayerTimes: null,
      trackerSummary: null,
      dailyContent: [],
      isDailyContentLoading: false,
      qiblahDirection: null,
      announcement: null,
      currentIndex: 0,
      isBackPressedOnce: false,
    );
  }

  @override
  HomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    Set<int>? expandedSubCategoryIds,
    bool? isBannerExpanded,
    DailyPrayerTimes? prayerTimes,
    DailyTrackerSummary? trackerSummary,
    List<DailyContentEntity>? dailyContent,
    bool? isDailyContentLoading,
    QiblahDirection? qiblahDirection,
    HomeAnnouncementEntity? announcement,
    int? currentIndex,
    bool? isBackPressedOnce,
  }) {
    return HomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      expandedSubCategoryIds:
          expandedSubCategoryIds ?? this.expandedSubCategoryIds,
      isBannerExpanded: isBannerExpanded ?? this.isBannerExpanded,
      prayerTimes: prayerTimes ?? this.prayerTimes,
      trackerSummary: trackerSummary ?? this.trackerSummary,
      dailyContent: dailyContent ?? this.dailyContent,
      isDailyContentLoading: isDailyContentLoading ?? this.isDailyContentLoading,
      qiblahDirection: qiblahDirection ?? this.qiblahDirection,
      announcement: announcement ?? this.announcement,
      currentIndex: currentIndex ?? this.currentIndex,
      isBackPressedOnce: isBackPressedOnce ?? this.isBackPressedOnce,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    expandedSubCategoryIds,
    isBannerExpanded,
    prayerTimes,
    trackerSummary,
    dailyContent,
    isDailyContentLoading,
    qiblahDirection,
    announcement,
    currentIndex,
    isBackPressedOnce,
  ];
}
