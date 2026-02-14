import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/quran_details/data/repositories/ayah_repository.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'package:one_ummah/features/quran/quran_details/domain/enums/quran_display_mode.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/quran_details_ui_state.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/hizb_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/juz_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/page_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/last_read_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/last_read_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/hizb_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/juz_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/page_entity.dart';
import 'package:one_ummah/features/quran/quran_home/domain/entities/surah_entity.dart';
import 'package:one_ummah/shared/external_libs/fancy_scaffold/fancy_scaffold_export.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';

class CachedPageData {
  final List<AyahEntity> ayahs;
  final Map<int, SurahEntity> surahsMap;
  final SurahEntity? surah;
  final JuzEntity? juz;
  final PageEntity? page;
  final HizbEntity? hizb;

  const CachedPageData({
    required this.ayahs,
    required this.surahsMap,
    this.surah,
    this.juz,
    this.page,
    this.hizb,
  });
}

class QuranDetailsPresenter extends BasePresenter<QuranDetailsUiState>
    with CommonPresenterMixin<QuranDetailsUiState> {
  @override
  final Obs<QuranDetailsUiState> uiState = Obs(const QuranDetailsUiState());

  @override
  QuranDetailsUiState get currentUiState => uiState.value;

  final ScrollController scrollController = ScrollController();
  late final ItemScrollController itemScrollController = ItemScrollController(
    scrollController: scrollController,
  );
  final ItemPositionsListener itemPositionsListener =
      ItemPositionsListener.create();
  final FloatingWidgetController floatingWidgetController =
      FloatingWidgetController();
  PageController? _pageController;
  late final AyahRepository _ayahRepository;
  late final QuranCollectionRepository _collectionRepository;
  late final SurahRepository _surahRepository;
  late final JuzRepository _juzRepository;
  late final PageRepository _pageRepository;
  late final HizbRepository _hizbRepository;
  late final LastReadRepository _lastReadRepository;

  Timer? _autoScrollTimer;
  Timer? _lastReadDebounceTimer;
  double _currentScrollSpeed = 1.0;
  static const double _defaultScrollSpeed = 1.0;
  DateTime _lastScrollUpdate = DateTime.now();
  static const Duration _scrollThrottleDuration = Duration(milliseconds: 100);

  final Map<int, CachedPageData> _pageCache = {};
  static const int _maxCacheSize = 9;
  final Set<int> _preloadingPages = {};
  final Set<int> _loadingTranslations = {};
  final Set<int> _loadingWordByWord = {};
  Map<int, SurahEntity>? _globalSurahsMap;

  PageController get pageController {
    _pageController ??= PageController();
    return _pageController!;
  }

  CachedPageData? getCachedPage(int index) => _pageCache[index];

  QuranDetailsPresenter() {
    _ayahRepository = locate<AyahRepository>();
    _collectionRepository = locate<QuranCollectionRepository>();
    _surahRepository = locate<SurahRepository>();
    _juzRepository = locate<JuzRepository>();
    _pageRepository = locate<PageRepository>();
    _hizbRepository = locate<HizbRepository>();
    _lastReadRepository = locate<LastReadRepository>();
  }

  int? _initialSurahNumber;
  int? _initialAyahNumber;

  Future<void> initialize({
    SurahEntity? surah,
    JuzEntity? juz,
    PageEntity? page,
    HizbEntity? hizb,
    int? initialSurahNumber,
    int? initialAyahNumber,
  }) async {
    _initialSurahNumber = initialSurahNumber;
    _initialAyahNumber = initialAyahNumber;
    final displayMode = _getDisplayMode(surah, juz, page, hizb);

    uiState.value = QuranDetailsUiState(
      isLoading: true,
      displayMode: displayMode,
      surah: surah,
      juz: juz,
      page: page,
      hizb: hizb,
    );

    try {
      final results = await Future.wait([
        _loadAllLists(displayMode),
        _loadAyahs(surah: surah, juz: juz, page: page, hizb: hizb),
        _loadGlobalSurahsMap(),
      ]);

      final lists = results[0] as Map<String, List<dynamic>>;
      var ayahs = results[1] as List<AyahEntity>;
      _globalSurahsMap = results[2] as Map<int, SurahEntity>;

      final initialIndex = _getInitialIndex(
        displayMode,
        surah,
        juz,
        page,
        hizb,
        lists,
      );
      _pageController = PageController(initialPage: initialIndex);

      final surahsMap = _buildSurahsMapSync(juz: juz, ayahs: ayahs);

      final initialScrollIndex = _computeInitialScrollIndex(ayahs);

      // For last-read navigation we want to avoid a post-render "jump" caused by
      // late-loading translations that change item heights.
      if (_initialAyahNumber != null) {
        ayahs = await _applyTranslationsToAyahs(ayahs);
      }

      _cachePageData(
        initialIndex,
        CachedPageData(
          ayahs: ayahs,
          surahsMap: surahsMap,
          surah: surah,
          juz: juz,
          page: page,
          hizb: hizb,
        ),
      );

      uiState.value = currentUiState.copyWith(
        isLoading: false,
        currentPageIndex: initialIndex,
        initialScrollIndex: initialScrollIndex,
        allSurahs: lists['surahs'] as List<SurahEntity>,
        allJuzs: lists['juzs'] as List<JuzEntity>,
        allPages: lists['pages'] as List<PageEntity>,
        allHizbs: lists['hizbs'] as List<HizbEntity>,
        ayahs: ayahs,
        surahsMap: surahsMap,
      );

      // Clear the initial scroll hint after the first frame so it doesn't
      // re-apply if the list widget is recreated later.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (isClosed) return;
        if (currentUiState.initialScrollIndex != null) {
          uiState.value = currentUiState.copyWith(initialScrollIndex: null);
        }
      });

      // Save last read position - use initialAyahNumber if provided
      AyahEntity? lastReadAyah;
      if (_initialAyahNumber != null && ayahs.isNotEmpty) {
        lastReadAyah = ayahs.firstWhere(
          (a) => a.ayahNumber == _initialAyahNumber,
          orElse: () => ayahs.first,
        );
      } else if (ayahs.isNotEmpty) {
        lastReadAyah = ayahs.first;
      }
      _saveLastRead(surah, lastReadAyah);

      // Add scroll listener to update last read as user scrolls
      _setupScrollListener();

      // Defer heavy operations to avoid blocking initial render
      Future.delayed(const Duration(milliseconds: 300), () {
        if (isClosed) return;
        // Apply collection flags after UI renders
        refreshCollectionFlags();
      });

      Future.delayed(const Duration(milliseconds: 600), () {
        if (isClosed) return;
        _preloadAdjacentPages(initialIndex);
        _loadTranslationsInBackground(initialIndex);
      });
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load ayahs: $e',
      );
    }
  }

  int? _computeInitialScrollIndex(List<AyahEntity> ayahs) {
    if (ayahs.isEmpty) return null;

    if (_initialSurahNumber != null) {
      final idx = ayahs.indexWhere((a) => a.surahNumber == _initialSurahNumber);
      return idx >= 0 ? idx : null;
    }

    if (_initialAyahNumber != null) {
      final idx = ayahs.indexWhere((a) => a.ayahNumber == _initialAyahNumber);
      return idx >= 0 ? idx : null;
    }

    return null;
  }

  Future<List<AyahEntity>> _applyTranslationsToAyahs(
    List<AyahEntity> ayahs,
  ) async {
    if (ayahs.isEmpty) return ayahs;

    // If translations were already processed for this list, avoid reprocessing.
    final alreadyProcessed = ayahs.every((a) => a.translation.isEmpty);
    if (alreadyProcessed) return ayahs;

    try {
      final ayahKeys = ayahs
          .map((a) => (surahId: a.surahNumber, ayahId: a.ayahNumber))
          .toList();
      final translationsMap = await _ayahRepository
          .getTranslationsForAyahsBatch(ayahKeys);

      return ayahs.map((ayah) {
        final key = '${ayah.surahNumber}_${ayah.ayahNumber}';
        final translations = translationsMap[key] ?? [];
        return ayah.copyWith(
          translation: '',
          additionalTranslations: translations,
        );
      }).toList();
    } catch (_) {
      return ayahs;
    }
  }

  Future<Map<int, SurahEntity>> _loadGlobalSurahsMap() async {
    if (_globalSurahsMap != null) return _globalSurahsMap!;
    final surahs = await _surahRepository.getAllSurahs();
    return {for (final s in surahs) s.serial: s};
  }

  Map<int, SurahEntity> _buildSurahsMapSync({
    JuzEntity? juz,
    required List<AyahEntity> ayahs,
  }) {
    if (juz != null) {
      return {for (final s in juz.surahs) s.serial: s};
    }
    if (_globalSurahsMap == null) return {};
    final surahNumbers = ayahs.map((a) => a.surahNumber).toSet();
    return {
      for (final num in surahNumbers)
        if (_globalSurahsMap!.containsKey(num)) num: _globalSurahsMap![num]!,
    };
  }

  void _cachePageData(int index, CachedPageData data) {
    if (_pageCache.length >= _maxCacheSize) {
      final currentIdx = currentUiState.currentPageIndex;
      final keysToRemove = _pageCache.keys
          .where((k) => (k - currentIdx).abs() > 3)
          .toList();
      if (keysToRemove.isNotEmpty) {
        _pageCache.remove(keysToRemove.first);
      }
    }
    _pageCache[index] = data;
  }

  void _preloadAdjacentPages(int currentIndex) {
    final totalItems = currentUiState.totalItemCount;
    final pagesToPreload = <int>[];

    for (int offset = 1; offset <= 2; offset++) {
      final previous = currentIndex - offset;
      final next = currentIndex + offset;
      if (previous >= 0) pagesToPreload.add(previous);
      if (next < totalItems) pagesToPreload.add(next);
    }

    for (final idx in pagesToPreload) {
      if (!_pageCache.containsKey(idx) && !_preloadingPages.contains(idx)) {
        _preloadPage(idx);
      }
    }
  }

  Future<void> _preloadPage(int index) async {
    if (_preloadingPages.contains(index) || _pageCache.containsKey(index)) {
      return;
    }
    _preloadingPages.add(index);

    try {
      final mode = currentUiState.displayMode;
      final entityData = _getEntityForIndex(index, mode);

      final ayahs = await _loadAyahs(
        surah: entityData['surah'] as SurahEntity?,
        juz: entityData['juz'] as JuzEntity?,
        page: entityData['page'] as PageEntity?,
        hizb: entityData['hizb'] as HizbEntity?,
        applyFlags: true,
      );

      final surahsMap = _buildSurahsMapSync(
        juz: entityData['juz'] as JuzEntity?,
        ayahs: ayahs,
      );

      _cachePageData(
        index,
        CachedPageData(
          ayahs: ayahs,
          surahsMap: surahsMap,
          surah: entityData['surah'] as SurahEntity?,
          juz: entityData['juz'] as JuzEntity?,
          page: entityData['page'] as PageEntity?,
          hizb: entityData['hizb'] as HizbEntity?,
        ),
      );
    } finally {
      _preloadingPages.remove(index);
    }
  }

  Map<String, dynamic> _getEntityForIndex(int index, QuranDisplayMode mode) {
    switch (mode) {
      case QuranDisplayMode.surah:
        return {
          'surah': currentUiState.allSurahs[index],
          'juz': null,
          'page': null,
          'hizb': null,
        };
      case QuranDisplayMode.juz:
        return {
          'surah': null,
          'juz': currentUiState.allJuzs[index],
          'page': null,
          'hizb': null,
        };
      case QuranDisplayMode.page:
        return {
          'surah': null,
          'juz': null,
          'page': currentUiState.allPages[index],
          'hizb': null,
        };
      case QuranDisplayMode.hizb:
        return {
          'surah': null,
          'juz': null,
          'page': null,
          'hizb': currentUiState.allHizbs[index],
        };
    }
  }

  void _saveLastRead(SurahEntity? surah, AyahEntity? ayah) {
    if (surah == null || ayah == null) return;

    final lastRead = LastReadEntity(
      surahNumber: surah.serial,
      ayahNumber: ayah.ayahNumber,
      surahName: surah.nameEn,
      surahArabic: surah.serial.toString().padLeft(3, '0'),
    );

    _lastReadRepository.saveLastRead(lastRead);
  }

  void _setupScrollListener() {
    itemPositionsListener.itemPositions.addListener(_onScrollPositionChanged);
  }

  int? _lastSavedAyahNumber;

  void _onScrollPositionChanged() {
    final now = DateTime.now();
    if (now.difference(_lastScrollUpdate) < _scrollThrottleDuration) return;
    _lastScrollUpdate = now;

    final positions = itemPositionsListener.itemPositions.value;
    if (positions.isEmpty) return;

    final ayahs = currentUiState.ayahs;
    if (ayahs.isEmpty) return;

    final sortedPositions = positions.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    for (final position in sortedPositions) {
      final index = position.index;
      if (index >= 0 && index < ayahs.length) {
        final ayah = ayahs[index];

        if (_lastSavedAyahNumber != ayah.ayahNumber) {
          _lastSavedAyahNumber = ayah.ayahNumber;
          _updateLastReadDebounced(ayah);
        }
        break;
      }
    }
  }

  void _updateLastReadDebounced(AyahEntity ayah) {
    _lastReadDebounceTimer?.cancel();
    _lastReadDebounceTimer = Timer(const Duration(milliseconds: 500), () {
      _updateLastReadFromAyah(ayah);
    });
  }

  void _updateLastReadFromAyah(AyahEntity ayah) {
    // Get surah from current state or surahsMap
    SurahEntity? surah = currentUiState.surah;
    surah ??= currentUiState.surahsMap[ayah.surahNumber];
    surah ??= _globalSurahsMap?[ayah.surahNumber];

    if (surah == null) return;

    final lastRead = LastReadEntity(
      surahNumber: surah.serial,
      ayahNumber: ayah.ayahNumber,
      surahName: surah.nameEn,
      surahArabic: surah.serial.toString().padLeft(3, '0'),
    );

    _lastReadRepository.saveLastRead(lastRead);
  }

  void updateLastRead(AyahEntity ayah) {
    _updateLastReadFromAyah(ayah);
  }

  QuranDisplayMode _getDisplayMode(
    SurahEntity? surah,
    JuzEntity? juz,
    PageEntity? page,
    HizbEntity? hizb,
  ) {
    if (surah != null) return QuranDisplayMode.surah;
    if (juz != null) return QuranDisplayMode.juz;
    if (page != null) return QuranDisplayMode.page;
    return QuranDisplayMode.hizb;
  }

  Future<Map<String, List<dynamic>>> _loadAllLists(
    QuranDisplayMode mode,
  ) async {
    switch (mode) {
      case QuranDisplayMode.surah:
        final surahs = await _surahRepository.getAllSurahs();
        return {
          'surahs': surahs,
          'juzs': <JuzEntity>[],
          'pages': <PageEntity>[],
          'hizbs': <HizbEntity>[],
        };
      case QuranDisplayMode.juz:
        final juzs = await _juzRepository.getAllJuz();
        return {
          'surahs': <SurahEntity>[],
          'juzs': juzs,
          'pages': <PageEntity>[],
          'hizbs': <HizbEntity>[],
        };
      case QuranDisplayMode.page:
        final pages = await _pageRepository.getAllPages();
        return {
          'surahs': <SurahEntity>[],
          'juzs': <JuzEntity>[],
          'pages': pages,
          'hizbs': <HizbEntity>[],
        };
      case QuranDisplayMode.hizb:
        final hizbs = await _hizbRepository.getAllHizbs();
        return {
          'surahs': <SurahEntity>[],
          'juzs': <JuzEntity>[],
          'pages': <PageEntity>[],
          'hizbs': hizbs,
        };
    }
  }

  int _getInitialIndex(
    QuranDisplayMode mode,
    SurahEntity? surah,
    JuzEntity? juz,
    PageEntity? page,
    HizbEntity? hizb,
    Map<String, List<dynamic>> lists,
  ) {
    switch (mode) {
      case QuranDisplayMode.surah:
        if (surah == null) return 0;
        final surahs = lists['surahs'] as List<SurahEntity>;
        return surahs
            .indexWhere((s) => s.serial == surah.serial)
            .clamp(0, surahs.length - 1);
      case QuranDisplayMode.juz:
        if (juz == null) return 0;
        final juzs = lists['juzs'] as List<JuzEntity>;
        return juzs
            .indexWhere((j) => j.juzNumber == juz.juzNumber)
            .clamp(0, juzs.length - 1);
      case QuranDisplayMode.page:
        if (page == null) return 0;
        final pages = lists['pages'] as List<PageEntity>;
        return pages
            .indexWhere((p) => p.pageNumber == page.pageNumber)
            .clamp(0, pages.length - 1);
      case QuranDisplayMode.hizb:
        if (hizb == null) return 0;
        final hizbs = lists['hizbs'] as List<HizbEntity>;
        return hizbs
            .indexWhere((h) => h.hizbQuarter == hizb.hizbQuarter)
            .clamp(0, hizbs.length - 1);
    }
  }

  Future<void> onPageChanged(int index) async {
    if (index == currentUiState.currentPageIndex) return;

    final cached = _pageCache[index];
    if (cached != null) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        currentPageIndex: index,
        surah: cached.surah,
        juz: cached.juz,
        page: cached.page,
        hizb: cached.hizb,
        ayahs: cached.ayahs,
        surahsMap: cached.surahsMap,
      );
      _preloadAdjacentPages(index);
      _loadTranslationsInBackground(index);
      return;
    }

    uiState.value = currentUiState.copyWith(currentPageIndex: index);

    _loadPageData(index);
  }

  Future<void> _loadPageData(int index) async {
    if (_pageCache.containsKey(index)) return;

    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final mode = currentUiState.displayMode;
      final entityData = _getEntityForIndex(index, mode);

      final ayahs = await _loadAyahs(
        surah: entityData['surah'] as SurahEntity?,
        juz: entityData['juz'] as JuzEntity?,
        page: entityData['page'] as PageEntity?,
        hizb: entityData['hizb'] as HizbEntity?,
        applyFlags: true,
      );

      final surahsMap = _buildSurahsMapSync(
        juz: entityData['juz'] as JuzEntity?,
        ayahs: ayahs,
      );

      _cachePageData(
        index,
        CachedPageData(
          ayahs: ayahs,
          surahsMap: surahsMap,
          surah: entityData['surah'] as SurahEntity?,
          juz: entityData['juz'] as JuzEntity?,
          page: entityData['page'] as PageEntity?,
          hizb: entityData['hizb'] as HizbEntity?,
        ),
      );

      if (currentUiState.currentPageIndex == index) {
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          surah: entityData['surah'] as SurahEntity?,
          juz: entityData['juz'] as JuzEntity?,
          page: entityData['page'] as PageEntity?,
          hizb: entityData['hizb'] as HizbEntity?,
          ayahs: ayahs,
          surahsMap: surahsMap,
        );
      }

      _preloadAdjacentPages(index);
      _loadTranslationsInBackground(index);
    } catch (e) {
      if (currentUiState.currentPageIndex == index) {
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          userMessage: 'Failed to load ayahs: $e',
        );
      }
    }
  }

  Future<List<AyahEntity>> _loadAyahs({
    SurahEntity? surah,
    JuzEntity? juz,
    PageEntity? page,
    HizbEntity? hizb,
    bool applyFlags = false,
  }) async {
    List<AyahEntity> ayahs;
    if (surah != null) {
      ayahs = await _ayahRepository.getAyahsBySurah(surah.serial);
    } else if (juz != null) {
      ayahs = await _ayahRepository.getAyahsByJuz(juz.juzNumber);
    } else if (page != null) {
      ayahs = await _ayahRepository.getAyahsByPage(page.pageNumber);
    } else if (hizb != null) {
      ayahs = await _ayahRepository.getAyahsByHizb(hizb);
    } else {
      ayahs = [];
    }
    return applyFlags ? _applyCollectionFlags(ayahs) : ayahs;
  }

  Future<List<AyahEntity>> _applyCollectionFlags(List<AyahEntity> ayahs) async {
    if (ayahs.isEmpty) return ayahs;

    final bookmarks = await _collectionRepository.getAllBookmarkAssignments();
    final pins = await _collectionRepository.getAllPinAssignments();

    String keyFor(AyahEntity a) => '${a.surahNumber}:${a.ayahNumber}';

    return ayahs
        .map((a) {
          final key = keyFor(a);
          final folderIds = bookmarks[key] ?? [];
          final isBookmarked = folderIds.isNotEmpty;
          final bookmarkFolderCount = folderIds.length;
          final isPinned = pins.containsKey(key);
          if (a.isBookmarked == isBookmarked &&
              a.isPinned == isPinned &&
              a.bookmarkFolderCount == bookmarkFolderCount) {
            return a;
          }
          return a.copyWith(
            isBookmarked: isBookmarked,
            isPinned: isPinned,
            bookmarkFolderCount: bookmarkFolderCount,
          );
        })
        .toList(growable: false);
  }

  Future<void> refreshCollectionFlags() async {
    final updated = await _applyCollectionFlags(currentUiState.ayahs);
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(ayahs: updated);

    final idx = currentUiState.currentPageIndex;
    final cached = _pageCache[idx];
    if (cached != null) {
      _pageCache[idx] = CachedPageData(
        ayahs: updated,
        surahsMap: cached.surahsMap,
        surah: cached.surah,
        juz: cached.juz,
        page: cached.page,
        hizb: cached.hizb,
      );
    }
  }

  void toggleWordByWordView() {
    final newValue = !currentUiState.showWordByWordTranslation;
    uiState.value = currentUiState.copyWith(
      showWordByWordTranslation: newValue,
    );

    if (newValue) {
      loadWordByWordForCurrentPage();
    }
  }

  void toggleSettings() {
    final newState = !currentUiState.isSettingsOpen;

    // Lock scroll listener when drawer is open to prevent interference
    floatingWidgetController.lockNotificationListener = newState;

    uiState.value = currentUiState.copyWith(isSettingsOpen: newState);
  }

  void navigateToAyah(int index) {
    _retryScrollToDisplayIndex(index);
  }

  /// Scrolls to the specified ayah for audio playback sync.
  /// Returns true if the ayah was found and scrolled to.
  bool scrollToPlayingAyah({
    required int surahNumber,
    required int ayahNumber,
  }) {
    final displayIndex = _getDisplayIndexForAyah(
      surahNumber: surahNumber,
      ayahNumber: ayahNumber,
    );
    if (displayIndex == null) return false;

    _retryScrollToDisplayIndex(displayIndex);
    return true;
  }

  int? _getDisplayIndexForAyah({
    required int surahNumber,
    required int ayahNumber,
  }) {
    final ayahs = currentUiState.ayahs;
    if (ayahs.isEmpty) return null;
    final idx = ayahs.indexWhere(
      (a) => a.surahNumber == surahNumber && a.ayahNumber == ayahNumber,
    );
    return idx >= 0 ? idx : null;
  }

  void _retryScrollToDisplayIndex(int displayIndex, {int retries = 5}) {
    if (isClosed) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isClosed) return;

      if (itemScrollController.isAttached) {
        try {
          itemScrollController.scrollTo(
            index: displayIndex,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeInOut,
            alignment: 0.0,
          );
          return;
        } catch (_) {
          // Retry below.
        }
      }

      if (retries <= 0) return;
      Future.delayed(const Duration(milliseconds: 100), () {
        _retryScrollToDisplayIndex(displayIndex, retries: retries - 1);
      });
    });
  }

  void toggleAutoScroll() {
    if (currentUiState.isAutoScrollActive) {
      stopAutoScroll();
    } else {
      _currentScrollSpeed = _defaultScrollSpeed;
      uiState.value = currentUiState.copyWith(
        isAutoScrollActive: true,
        isAutoScrolling: false,
        autoScrollSpeed: _defaultScrollSpeed,
      );
      startAutoScroll();
    }
  }

  void startAutoScroll() {
    _autoScrollTimer?.cancel();

    _performScroll();

    _autoScrollTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (!currentUiState.isAutoScrollActive ||
          !currentUiState.isAutoScrolling) {
        return;
      }
      _performScroll();
    });

    uiState.value = currentUiState.copyWith(isAutoScrolling: true);
  }

  void pauseAutoScroll() {
    _autoScrollTimer?.cancel();
    uiState.value = currentUiState.copyWith(isAutoScrolling: false);
  }

  void resumeAutoScroll() {
    if (!currentUiState.isAutoScrollActive) return;
    startAutoScroll();
  }

  void changeAutoScrollSpeed(double delta) {
    final newSpeed = (currentUiState.autoScrollSpeed + delta).clamp(1.0, 10.0);
    _currentScrollSpeed = newSpeed;
    uiState.value = currentUiState.copyWith(autoScrollSpeed: newSpeed);
  }

  void scrollUpBy100Pixels() {
    if (!currentUiState.isAutoScrolling) return;

    final offset = scrollController.offset;
    scrollController.animateTo(
      offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _performScroll() {
    if (!itemScrollController.isAttached) return;

    final positions = itemPositionsListener.itemPositions.value;
    if (positions.isEmpty) return;

    final firstPosition = positions.first;
    final lastIndex = positions.last.index;
    final maxIndex = currentUiState.ayahs.length - 1;

    // Stop autoscroll when reaching the end
    if (lastIndex >= maxIndex) {
      stopAutoScroll();
      return;
    }

    // Calculate scroll speed - same as Quran Majeed
    final scrollSpeed = _currentScrollSpeed / 20;

    // Scroll by subtracting from current position to move forward (down)
    itemScrollController.scrollTo(
      index: firstPosition.index,
      duration: const Duration(seconds: 2),
      curve: Curves.linear,
      alignment: firstPosition.itemLeadingEdge - scrollSpeed,
    );
  }

  void stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;

    // Restore scroll position to stop any ongoing animation
    if (itemScrollController.isAttached) {
      final positions = itemPositionsListener.itemPositions.value;
      if (positions.isNotEmpty) {
        itemScrollController.jumpTo(
          index: positions.first.index,
          alignment: positions.first.itemLeadingEdge,
        );
      }
    }

    _currentScrollSpeed = _defaultScrollSpeed;
    uiState.value = currentUiState.copyWith(
      isAutoScrollActive: false,
      isAutoScrolling: false,
    );
  }

  Future<void> _loadTranslationsInBackground(int pageIndex) async {
    if (_loadingTranslations.contains(pageIndex)) {
      return;
    }
    _loadingTranslations.add(pageIndex);

    try {
      final cached = _pageCache[pageIndex];
      if (cached == null || cached.ayahs.isEmpty) {
        return;
      }

      // If we've already processed translations for this page, don't do it again.
      // Check if additionalTranslations is NOT empty - that means we've already loaded translations.
      // Previously this checked translation.isEmpty which was wrong - translation gets set to empty
      // after processing, so after a refresh (which clears additionalTranslations but keeps
      // translation empty), the check would incorrectly think we've already processed.
      final alreadyProcessed = cached.ayahs.every((a) => a.additionalTranslations.isNotEmpty);

      if (alreadyProcessed) {
        return;
      }

      final ayahKeys = cached.ayahs
          .map((a) => (surahId: a.surahNumber, ayahId: a.ayahNumber))
          .toList();

      final translationsMap = await _ayahRepository
          .getTranslationsForAyahsBatch(ayahKeys);

      final ayahsWithTranslations = cached.ayahs.map((ayah) {
        final key = '${ayah.surahNumber}_${ayah.ayahNumber}';
        final translations = translationsMap[key] ?? [];

        // We set primary translation to empty string to avoid the hardcoded "Sahih International"
        // and put all desired translations in additionalTranslations to get correct names/labels.
        // This ensures unselected translations (like Sahih International) are hidden.
        return ayah.copyWith(
          translation: '',
          additionalTranslations: translations,
        );
      }).toList();

      final updatedCache = CachedPageData(
        ayahs: ayahsWithTranslations,
        surahsMap: cached.surahsMap,
        surah: cached.surah,
        juz: cached.juz,
        page: cached.page,
        hizb: cached.hizb,
      );

      _pageCache[pageIndex] = updatedCache;

      if (currentUiState.currentPageIndex == pageIndex) {
        uiState.value = currentUiState.copyWith(ayahs: ayahsWithTranslations);
      }
    } finally {
      _loadingTranslations.remove(pageIndex);
    }
  }

  Future<void> loadWordByWordForCurrentPage({
    String language = 'English',
  }) async {
    final int pageIndex = currentUiState.currentPageIndex;
    if (_loadingWordByWord.contains(pageIndex)) return;
    _loadingWordByWord.add(pageIndex);

    try {
      final cached = _pageCache[pageIndex];
      if (cached == null) return;

      final hasMissing = cached.ayahs.any((a) => a.wordByWordData.isEmpty);
      if (!hasMissing) return;

      final ayahsWithWords = await Future.wait(
        cached.ayahs.map((ayah) async {
          if (ayah.wordByWordData.isNotEmpty) return ayah;

          final words = await _ayahRepository.getWordsForAyah(
            surahId: ayah.surahNumber,
            ayahId: ayah.ayahNumber,
            language: language,
          );
          return ayah.copyWith(wordByWordData: words);
        }),
      );

      final updatedCache = CachedPageData(
        ayahs: ayahsWithWords,
        surahsMap: cached.surahsMap,
        surah: cached.surah,
        juz: cached.juz,
        page: cached.page,
        hizb: cached.hizb,
      );

      _pageCache[pageIndex] = updatedCache;

      if (currentUiState.currentPageIndex == pageIndex) {
        uiState.value = currentUiState.copyWith(ayahs: ayahsWithWords);
      }
    } finally {
      _loadingWordByWord.remove(pageIndex);
    }
  }

  /// Refreshes word-by-word data for current page, forcing reload with new language
  Future<void> refreshWordByWordForCurrentPage({
    String language = 'English',
  }) async {
    final int pageIndex = currentUiState.currentPageIndex;

    // Remove from loading set to allow reload
    _loadingWordByWord.remove(pageIndex);

    // Clear existing word-by-word data to force fresh load
    final cached = _pageCache[pageIndex];
    if (cached != null) {
      final clearedAyahs = cached.ayahs
          .map((a) => a.copyWith(wordByWordData: []))
          .toList();

      _pageCache[pageIndex] = CachedPageData(
        ayahs: clearedAyahs,
        surahsMap: cached.surahsMap,
        surah: cached.surah,
        juz: cached.juz,
        page: cached.page,
        hizb: cached.hizb,
      );

      uiState.value = currentUiState.copyWith(ayahs: clearedAyahs);
    }

    // Now load fresh data with new language
    await loadWordByWordForCurrentPage(language: language);
  }

  /// Refreshes translations for all cached pages and reloads the current page
  /// Called when user changes translation settings
  Future<void> refreshTranslations() async {
    final pageIndex = currentUiState.currentPageIndex;

    // Reset translations in cache for all pages to force reload
    final indexList = _pageCache.keys.toList();
    for (final index in indexList) {
      final cached = _pageCache[index];
      if (cached != null) {
        final resetAyahs = cached.ayahs
            .map((a) => a.copyWith(additionalTranslations: []))
            .toList();
        _pageCache[index] = CachedPageData(
          ayahs: resetAyahs,
          surahsMap: cached.surahsMap,
          surah: cached.surah,
          juz: cached.juz,
          page: cached.page,
          hizb: cached.hizb,
        );
      }
    }

    // Explicitly remove current page and adjacent from _loadingTranslations
    _loadingTranslations.remove(pageIndex);
    final totalItems = currentUiState.totalItemCount;
    for (int offset = 1; offset <= 2; offset++) {
      if (pageIndex - offset >= 0) {
        _loadingTranslations.remove(pageIndex - offset);
      }
      if (pageIndex + offset < totalItems) {
        _loadingTranslations.remove(pageIndex + offset);
      }
    }

    // Ensure state reflects empty translations before reloading
    if (_pageCache.containsKey(pageIndex)) {
      uiState.value = currentUiState.copyWith(
        ayahs: _pageCache[pageIndex]!.ayahs,
      );
    }

    // Reload current page translations
    await _loadTranslationsInBackground(pageIndex);

    // Background reload adjacent pages
    for (int offset = 1; offset <= 2; offset++) {
      final previous = pageIndex - offset;
      final next = pageIndex + offset;
      if (previous >= 0) _loadTranslationsInBackground(previous);
      if (next < totalItems) _loadTranslationsInBackground(next);
    }
  }

  @override
  void onClose() {
    _autoScrollTimer?.cancel();
    _lastReadDebounceTimer?.cancel();
    itemPositionsListener.itemPositions.removeListener(
      _onScrollPositionChanged,
    );
    scrollController.dispose();
    _pageController?.dispose();
    super.onClose();
  }
}
