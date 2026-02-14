import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/enums/quran_display_mode.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';

class QuranDetailsUiState extends BaseUiState {
  static const Object _unset = Object();

  final QuranDisplayMode displayMode;
  final int currentPageIndex;

  /// Only used for the very first render of a newly opened details page.
  /// Once consumed, this should be reset to `null` to avoid re-scrolling on rebuilds.
  final int? initialScrollIndex;
  final SurahEntity? surah;
  final JuzEntity? juz;
  final PageEntity? page;
  final HizbEntity? hizb;
  final List<SurahEntity> allSurahs;
  final List<JuzEntity> allJuzs;
  final List<PageEntity> allPages;
  final List<HizbEntity> allHizbs;
  final List<AyahEntity> ayahs;
  final Map<int, SurahEntity> surahsMap;
  final bool showWordByWordTranslation;
  final bool isSettingsOpen;
  final bool isAutoScrollActive;
  final bool isAutoScrolling;
  final double autoScrollSpeed;

  const QuranDetailsUiState({
    super.isLoading = false,
    super.userMessage,
    this.displayMode = QuranDisplayMode.surah,
    this.currentPageIndex = 0,
    this.initialScrollIndex,
    this.surah,
    this.juz,
    this.page,
    this.hizb,
    this.allSurahs = const [],
    this.allJuzs = const [],
    this.allPages = const [],
    this.allHizbs = const [],
    this.ayahs = const [],
    this.surahsMap = const {},
    this.showWordByWordTranslation = false,
    this.isSettingsOpen = false,
    this.isAutoScrollActive = false,
    this.isAutoScrolling = false,
    this.autoScrollSpeed = 1.0,
  });

  @override
  QuranDetailsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    QuranDisplayMode? displayMode,
    int? currentPageIndex,
    Object? initialScrollIndex = _unset,
    SurahEntity? surah,
    JuzEntity? juz,
    PageEntity? page,
    HizbEntity? hizb,
    List<SurahEntity>? allSurahs,
    List<JuzEntity>? allJuzs,
    List<PageEntity>? allPages,
    List<HizbEntity>? allHizbs,
    List<AyahEntity>? ayahs,
    Map<int, SurahEntity>? surahsMap,
    bool? showWordByWordTranslation,
    bool? isSettingsOpen,
    bool? isAutoScrollActive,
    bool? isAutoScrolling,
    double? autoScrollSpeed,
  }) {
    return QuranDetailsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      displayMode: displayMode ?? this.displayMode,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      initialScrollIndex: identical(initialScrollIndex, _unset)
          ? this.initialScrollIndex
          : initialScrollIndex as int?,
      surah: surah ?? this.surah,
      juz: juz ?? this.juz,
      page: page ?? this.page,
      hizb: hizb ?? this.hizb,
      allSurahs: allSurahs ?? this.allSurahs,
      allJuzs: allJuzs ?? this.allJuzs,
      allPages: allPages ?? this.allPages,
      allHizbs: allHizbs ?? this.allHizbs,
      ayahs: ayahs ?? this.ayahs,
      surahsMap: surahsMap ?? this.surahsMap,
      showWordByWordTranslation:
          showWordByWordTranslation ?? this.showWordByWordTranslation,
      isSettingsOpen: isSettingsOpen ?? this.isSettingsOpen,
      isAutoScrollActive: isAutoScrollActive ?? this.isAutoScrollActive,
      isAutoScrolling: isAutoScrolling ?? this.isAutoScrolling,
      autoScrollSpeed: autoScrollSpeed ?? this.autoScrollSpeed,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    displayMode,
    currentPageIndex,
    initialScrollIndex,
    surah,
    juz,
    page,
    hizb,
    allSurahs,
    allJuzs,
    allPages,
    allHizbs,
    ayahs,
    surahsMap,
    showWordByWordTranslation,
    isSettingsOpen,
    isAutoScrollActive,
    isAutoScrolling,
    autoScrollSpeed,
  ];

  String getTitle(BuildContext context) {
    final l10n = context.l10n;
    if (surah != null) {
      return QuranUtils.getTranslatedSurahName(
        surahNumber: surah!.serial,
        context: context,
      );
    }
    if (juz != null) {
      return '${l10n.juz} ${juz!.juzNumber.toLocalizedString(context)}';
    }
    if (page != null) {
      return '${l10n.page} ${page!.pageNumber.toLocalizedString(context)}';
    }
    if (hizb != null) {
      return '${l10n.hizb} ${hizb!.hizbQuarter.toLocalizedNumber(context)}';
    }
    return l10n.quran;
  }

  String? getSubtitle() {
    if (surah != null) return '${surah!.name} • ${surah!.totalAyah} Ayahs';
    if (juz != null) return '${juz!.surahNumbers.length} Surahs';
    if (page != null) return page!.startSurahName;
    if (hizb != null) return hizb!.rangeDisplay;
    return null;
  }

  int get totalItemCount {
    switch (displayMode) {
      case QuranDisplayMode.surah:
        return allSurahs.length;
      case QuranDisplayMode.juz:
        return allJuzs.length;
      case QuranDisplayMode.page:
        return allPages.length;
      case QuranDisplayMode.hizb:
        return allHizbs.length;
    }
  }

  bool get canGoNext => currentPageIndex < totalItemCount - 1;
  bool get canGoPrevious => currentPageIndex > 0;
}
