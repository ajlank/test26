import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/hizb_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/juz_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/last_read_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/page_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'quran_home_ui_state.dart';

class QuranHomePresenter extends BasePresenter<QuranHomeUiState>
    with CommonPresenterMixin<QuranHomeUiState>, GetTickerProviderStateMixin {
  late TabController tabController;
  final TextEditingController searchTextController = TextEditingController();

  final SurahRepository _surahRepository = locate<SurahRepository>();
  final JuzRepository _juzRepository = locate<JuzRepository>();
  final PageRepository _pageRepository = locate<PageRepository>();
  final HizbRepository _hizbRepository = locate<HizbRepository>();
  final LastReadRepository _lastReadRepository = locate<LastReadRepository>();

  bool _isLastReadDismissed = false;

  /// Check if last read should be shown (exists and not dismissed)
  bool get showLastRead => currentUiState.hasLastRead && !_isLastReadDismissed;

  /// Dismiss the last read widget (hide only, don't clear data)
  void dismissLastRead() {
    _isLastReadDismissed = true;
    uiState.refresh();
  }

  @override
  final Obs<QuranHomeUiState> uiState = Obs<QuranHomeUiState>(
    QuranHomeUiState.initial(),
  );

  @override
  QuranHomeUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();

    tabController = TabController(length: 4, vsync: this);

    tabController.addListener(_onTabChanged);
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    if (isClosed) return;

    try {
      // Load last read synchronously first
      final lastRead = _lastReadRepository.getLastRead();

      final results = await Future.wait([
        _surahRepository.getAllSurahs(),
        _juzRepository.getAllJuz(),
        _pageRepository.getAllPages(),
        _hizbRepository.getAllHizbs(),
      ]);

      if (isClosed) return;

      final surahs = results[0] as List<SurahEntity>;
      final juzList = results[1] as List<JuzEntity>;
      final pages = results[2] as List<PageEntity>;
      final hizbs = results[3] as List<HizbEntity>;

      uiState.value = currentUiState.copyWith(
        surahs: surahs,
        allSurahs: surahs,
        juzList: juzList,
        allJuzList: juzList,
        pages: pages,
        allPages: pages,
        hizbs: hizbs,
        allHizbs: hizbs,
        lastRead: lastRead,
        isLoading: false,
        isDataLoaded: true,
      );
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load data',
      );
    }
  }

  void refreshLastRead() {
    if (isClosed) return;
    _isLastReadDismissed = false; // Reset dismiss state on refresh
    final lastRead = _lastReadRepository.getLastRead();
    uiState.value = currentUiState.copyWith(lastRead: lastRead);
  }

  SurahEntity? getSurahByNumber(int surahNumber) {
    try {
      return currentUiState.surahs.firstWhere((s) => s.serial == surahNumber);
    } catch (e) {
      return null;
    }
  }

  void _onTabChanged() {
    if (isClosed) return;
    if (tabController.indexIsChanging) return;

    final QuranTabType tabType = _getTabTypeFromIndex(tabController.index);
    uiState.value = currentUiState.copyWith(
      selectedTab: tabType,
      selectedTabIndex: tabController.index,
    );
  }

  void onTabChanged(int index) {
    if (isClosed) return;
    if (tabController.index != index) {
      tabController.animateTo(index);
    }
    final QuranTabType tabType = _getTabTypeFromIndex(index);
    uiState.value = currentUiState.copyWith(
      selectedTabIndex: index,
      selectedTab: tabType,
    );
  }

  QuranTabType _getTabTypeFromIndex(int index) {
    switch (index) {
      case 0:
        return QuranTabType.surah;
      case 1:
        return QuranTabType.juz;
      case 2:
        return QuranTabType.page;
      case 3:
        return QuranTabType.hizb;
      default:
        return QuranTabType.surah;
    }
  }

  Timer? _searchDebounce;

  void searchQuran(String value) {
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (isClosed) return;

      final String query = value.trim().toLowerCase();

      if (query.isEmpty) {
        uiState.value = currentUiState.copyWith(
          surahs: currentUiState.allSurahs,
          juzList: currentUiState.allJuzList,
          pages: currentUiState.allPages,
          hizbs: currentUiState.allHizbs,
        );
        return;
      }

      final String normalizedQuery = _translateBengaliToEnglish(query);

      // Filter surahs
      final List<SurahEntity> filteredSurahs = currentUiState.allSurahs.where((
        s,
      ) {
        return s.nameEn.toLowerCase().contains(query) ||
            s.nameBn.toLowerCase().contains(query) ||
            s.name.toLowerCase().contains(query) ||
            s.serial.toString().contains(normalizedQuery) ||
            s.meaning.toLowerCase().contains(query) ||
            s.meaningBn.toLowerCase().contains(query);
      }).toList();

      // Filter juz
      final List<JuzEntity> filteredJuzList = currentUiState.allJuzList.where((
        j,
      ) {
        return j.juzNumber.toString().contains(normalizedQuery);
      }).toList();

      // Filter pages
      final List<PageEntity> filteredPages = currentUiState.allPages.where((p) {
        return p.pageNumber.toString().contains(normalizedQuery) ||
            p.startSurahName.toLowerCase().contains(query);
      }).toList();

      // Filter hizbs
      final List<HizbEntity> filteredHizbs = currentUiState.allHizbs.where((h) {
        return h.hizbQuarter.toLowerCase().contains(query) ||
            h.startSurahName.toLowerCase().contains(query) ||
            h.endSurahName.toLowerCase().contains(query);
      }).toList();

      uiState.value = currentUiState.copyWith(
        surahs: filteredSurahs,
        juzList: filteredJuzList,
        pages: filteredPages,
        hizbs: filteredHizbs,
      );
    });
  }

  String _translateBengaliToEnglish(String input) {
    const Map<String, String> bnToEn = {
      '০': '0',
      '১': '1',
      '২': '2',
      '৩': '3',
      '৪': '4',
      '৫': '5',
      '৬': '6',
      '৭': '7',
      '৮': '8',
      '৯': '9',
    };
    String output = input;
    bnToEn.forEach((bn, en) => output = output.replaceAll(bn, en));
    return output;
  }

  bool isJuzExpanded(int juzNumber) {
    return currentUiState.expandedJuzIds.contains(juzNumber);
  }

  void toggleJuzExpansion(int juzNumber) {
    if (isClosed) return;
    final Set<int> expandedIds = Set<int>.from(currentUiState.expandedJuzIds);
    if (expandedIds.contains(juzNumber)) {
      expandedIds.remove(juzNumber);
    } else {
      expandedIds.add(juzNumber);
    }
    uiState.value = currentUiState.copyWith(expandedJuzIds: expandedIds);
  }

  @override
  void onClose() {
    tabController.removeListener(_onTabChanged);
    tabController.dispose();
    searchTextController.dispose();
    _searchDebounce?.cancel();
    super.onClose();
  }
}
