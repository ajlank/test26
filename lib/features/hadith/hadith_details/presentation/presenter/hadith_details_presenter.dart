import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/hadith_entity.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sub_category_ui_state.dart';
import 'package:one_ummah/features/hadith/shared/constants/hadith_constants.dart';
import 'package:one_ummah/features/hadith/shared/mixins/hadith_scroll_mixin.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/shared/external_libs/scrollable_positioned_list/scrollable_positioned_list.dart';
import 'hadith_details_ui_state.dart';

class HadithDetailsPresenter extends BasePresenter<HadithDetailsUiState>
    with CommonPresenterMixin<HadithDetailsUiState>, HadithScrollMixin {
  HadithDetailsPresenter({HadithDatabaseService? databaseService})
    : _databaseService = databaseService ?? locate<HadithDatabaseService>();

  CategoryEntity? _category;
  SubCategoryModel? _subCategory;
  int? _initialHadithId;
  int? _dataSubCategoryId;
  final HadithDatabaseService _databaseService;

  /// Initialize the presenter with required parameters
  void init({
    required CategoryEntity category,
    required SubCategoryModel subCategory,
    int? initialHadithId,
    int? dataSubCategoryId,
  }) {
    _category = category;
    _subCategory = subCategory;
    _initialHadithId = initialHadithId;
    _dataSubCategoryId = dataSubCategoryId;
    // Load hadiths after parameters are set
    _loadHadiths();
  }

  CategoryEntity get category => _category!;
  SubCategoryModel get subCategory => _subCategory!;

  List<HadithEntity> _hadiths = [];
  List<HadithEntity> get hadiths => _hadiths;

  @override
  final Obs<HadithDetailsUiState> uiState = Obs(HadithDetailsUiState.initial());

  @override
  HadithDetailsUiState get currentUiState => uiState.value;

  final ScrollController scrollController = ScrollController();

  @override
  final PageController pageController = PageController();

  @override
  final ItemScrollController itemScrollController = ItemScrollController();
  final ItemPositionsListener itemPositionsListener =
      ItemPositionsListener.create();

  @override
  bool get isVerticalViewMode =>
      locate<SettingsPresenter>().currentUiState.isVerticalViewMode;

  @override
  void onInit() {
    super.onInit();
    pageController.addListener(_onPageChanged);

    // Listen to hadith language changes
    final settingsPresenter = locate<SettingsPresenter>();
    _lastHadithLanguage =
        settingsPresenter.currentUiState.selectedHadithLanguage;
    addSubscription(
      settingsPresenter.uiState.listen((_) => _onSettingsChanged()),
    );
  }

  String _lastHadithLanguage = '';
  void _onSettingsChanged() {
    final settingsPresenter = locate<SettingsPresenter>();
    final currentLanguage =
        settingsPresenter.currentUiState.selectedHadithLanguage;
    if (_lastHadithLanguage != currentLanguage) {
      _lastHadithLanguage = currentLanguage;
      _loadHadiths();
    }
  }

  String _getLanguageCode() =>
      locate<HadithLanguageService>().getLanguageCode();

  Future<void> _loadHadiths() async {
    if (_subCategory == null) return;
    final subcategoryId =
        _dataSubCategoryId ??
        _subCategory!.hadithDetailsSubCategoryId ??
        _subCategory!.id;

    try {
      final database = await _databaseService.getDatabaseAsync();
      final hadithsData = await database.getSubjectwiseHadithsBySubcategoryId(
        subcategoryId,
      );

      _hadiths = await _convertSubjectwiseHadithsToHadithEntities(
        hadithsData,
        database,
      );

      uiState.value = uiState.value.copyWith();
      _scrollToInitialHadith();
    } catch (e) {
      _hadiths = [];
    }
  }

  Future<List<HadithEntity>> _convertSubjectwiseHadithsToHadithEntities(
    List<Map<String, dynamic>> subjectwiseHadiths,
    HadithDatabase database,
  ) async {
    // Get current language from settings and convert to language code
    final languageCode = _getLanguageCode();

    // Pre-fetch all books once and create a map for O(1) lookup
    final allBooksData = await database.getAllBooks(languageCode: languageCode);
    final Map<int, Map<String, dynamic>> booksMap = {
      for (final book in allBooksData) book['id'] as int: book,
    };

    final List<HadithEntity> hadithEntities = [];

    for (final subjectwiseHadith in subjectwiseHadiths) {
      final bookId = subjectwiseHadith['book_id'] as int? ?? 0;
      final hadithId =
          subjectwiseHadith['hadith_id'] as int? ??
          subjectwiseHadith['id'] as int;
      final gradeId = subjectwiseHadith['grade_id'] as int?;

      // Get the book from pre-loaded map
      final bookData = booksMap[bookId];
      // Get localized book name for display
      final bookName = bookData?['title'] as String? ?? '';
      // Use abvr_code or title_en for bookNameEn to ensure hexagon icon letter is always in English
      final abvrCode = bookData?['abvr_code'] as String? ?? '';
      final titleEn = bookData?['title_en'] as String? ?? '';
      // Prefer abvr_code (short code like "B" for Bukhari), fallback to title_en
      final bookNameEn = abvrCode.isNotEmpty ? abvrCode : titleEn;
      // Get color code for hexagon color
      final colorCode = bookData?['color_code'] as String?;

      // Get the grade if gradeId is available
      String? gradeName;
      String? gradeColorHex;
      if (gradeId != null && gradeId > 0) {
        final gradeData = await database.getGradeById(
          gradeId,
          languageCode: languageCode,
        );
        gradeName = gradeData?['name'] as String?;
        gradeColorHex = gradeData?['color'] as String?;
      }

      hadithEntities.add(
        HadithEntity(
          id: hadithId,
          name: 'Hadith No: $hadithId',
          arabicText: subjectwiseHadith['ar'] as String?,
          translation: subjectwiseHadith['content'] as String?,
          narrator: subjectwiseHadith['narrator'] as String?,
          note: subjectwiseHadith['note'] as String?,
          categoryId: subjectwiseHadith['cat_id'] as int? ?? 0,
          subcategoryId: subjectwiseHadith['subcat_id'] as int? ?? 0,
          bookName: bookName,
          bookNameEn: bookNameEn,
          colorCode: colorCode,
          grade: gradeName,
          gradeColorHex: gradeColorHex,
        ),
      );
    }

    return hadithEntities;
  }

  void _scrollToInitialHadith() {
    if (_initialHadithId == null || _hadiths.isEmpty) return;

    final index = _hadiths.indexWhere((h) => h.id == _initialHadithId);
    if (index == -1) return;

    uiState.value = uiState.value.copyWith(currentSlideIndex: index);

    // Use the mixin's scroll method with the details-specific alignment
    scrollToIndex(
      index,
      alignment: HadithScrollConstants.detailsScrollAlignment,
    );
  }

  void _onPageChanged() {
    if (!pageController.hasClients) return;
    final currentPage = pageController.page?.round() ?? 0;
    if (currentPage != currentUiState.currentSlideIndex) {
      uiState.value = uiState.value.copyWith(currentSlideIndex: currentPage);
    }
  }

  void toggleSettings() {
    uiState.value = uiState.value.copyWith(
      isSettingsOpen: !uiState.value.isSettingsOpen,
    );
  }

  void setSliderOverlayVisibility(bool show) {
    if (currentUiState.showSliderOverlay == show) return;

    uiState.value = uiState.value.copyWith(
      showSliderOverlay: show,
      currentlyViewedSliderHadith: show
          ? currentUiState.currentlyViewedSliderHadith
          : null,
    );
  }

  void updateCurrentlyViewedSliderHadith(double? pagePosition) {
    if (pagePosition == null) return;
    if (!currentUiState.showSliderOverlay) return;
    if (_hadiths.isEmpty) return;

    final int targetIndex = pagePosition.round().clamp(0, _hadiths.length - 1);
    final selectedHadith = _hadiths[targetIndex];

    if (currentUiState.currentlyViewedSliderHadith?.id == selectedHadith.id) {
      return;
    }

    uiState.value = uiState.value.copyWith(
      currentlyViewedSliderHadith: selectedHadith,
    );
  }

  HadithEntity? getCurrentHadith() {
    if (_hadiths.isEmpty) return null;
    final index = currentUiState.currentSlideIndex.clamp(
      0,
      _hadiths.length - 1,
    );
    return _hadiths[index];
  }

  @override
  void onClose() {
    scrollController.dispose();
    pageController.dispose();
    super.onClose();
  }
}
