import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/last_read_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

enum QuranTabType { surah, juz, page, hizb }

class QuranHomeUiState extends BaseUiState {
  final int selectedTabIndex;
  final QuranTabType selectedTab;
  final LastReadEntity? lastRead;
  final Set<int> expandedJuzIds;
  final List<SurahEntity> surahs;
  final List<JuzEntity> juzList;
  final List<PageEntity> pages;
  final List<HizbEntity> hizbs;

  final List<SurahEntity> allSurahs;
  final List<JuzEntity> allJuzList;
  final List<PageEntity> allPages;
  final List<HizbEntity> allHizbs;

  final bool isDataLoaded;

  const QuranHomeUiState({
    super.isLoading = false,
    super.userMessage,
    this.selectedTabIndex = 0,
    this.selectedTab = QuranTabType.surah,
    this.lastRead,
    this.expandedJuzIds = const {},
    this.surahs = const [],
    this.juzList = const [],
    this.pages = const [],
    this.hizbs = const [],
    this.allSurahs = const [],
    this.allJuzList = const [],
    this.allPages = const [],
    this.allHizbs = const [],
    this.isDataLoaded = false,
  });

  factory QuranHomeUiState.initial() {
    return const QuranHomeUiState(isLoading: true);
  }

  bool get hasLastRead => lastRead != null;

  @override
  QuranHomeUiState copyWith({
    bool? isLoading,
    String? userMessage,
    int? selectedTabIndex,
    QuranTabType? selectedTab,
    LastReadEntity? lastRead,
    Set<int>? expandedJuzIds,
    List<SurahEntity>? surahs,
    List<JuzEntity>? juzList,
    List<PageEntity>? pages,
    List<HizbEntity>? hizbs,
    List<SurahEntity>? allSurahs,
    List<JuzEntity>? allJuzList,
    List<PageEntity>? allPages,
    List<HizbEntity>? allHizbs,
    bool? isDataLoaded,
  }) {
    return QuranHomeUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      selectedTab: selectedTab ?? this.selectedTab,
      lastRead: lastRead ?? this.lastRead,
      expandedJuzIds: expandedJuzIds ?? this.expandedJuzIds,
      surahs: surahs ?? this.surahs,
      juzList: juzList ?? this.juzList,
      pages: pages ?? this.pages,
      hizbs: hizbs ?? this.hizbs,
      allSurahs: allSurahs ?? this.allSurahs,
      allJuzList: allJuzList ?? this.allJuzList,
      allPages: allPages ?? this.allPages,
      allHizbs: allHizbs ?? this.allHizbs,
      isDataLoaded: isDataLoaded ?? this.isDataLoaded,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    selectedTabIndex,
    selectedTab,
    lastRead,
    expandedJuzIds,
    surahs,
    juzList,
    pages,
    hizbs,
    allSurahs,
    allJuzList,
    allPages,
    allHizbs,
    isDataLoaded,
  ];
}
