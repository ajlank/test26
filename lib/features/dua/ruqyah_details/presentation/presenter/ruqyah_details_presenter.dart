import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/utils/utility.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/ruqyah_category_entity.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_ui_state.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'ruqyah_details_ui_state.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';

/// Presenter for Ruqyah Details page
/// Handles loading and displaying ruqyah content
class RuqyahDetailsPresenter extends BasePresenter<RuqyahDetailsUiState>
    with CommonPresenterMixin<RuqyahDetailsUiState> {
  final DuaRepository _repository;
  final SettingsPresenter _settingsPresenter;

  RuqyahDetailsPresenter(this._repository, this._settingsPresenter);

  @override
  final Obs<RuqyahDetailsUiState> uiState = Obs(RuqyahDetailsUiState.initial());

  @override
  RuqyahDetailsUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    // Listen to dua language changes
    _lastDuaLanguage = _settingsPresenter.currentUiState.selectedDuaLanguage;
    addSubscription(
      _settingsPresenter.uiState.listen((_) => _onSettingsChanged()),
    );
  }

  String _lastDuaLanguage = '';
  void _onSettingsChanged() {
    final currentLanguage =
        _settingsPresenter.currentUiState.selectedDuaLanguage;
    if (_lastDuaLanguage != currentLanguage) {
      _lastDuaLanguage = currentLanguage;

      // Reload based on current state
      final categoryId = currentUiState.categoryId;
      if (categoryId != null) {
        loadRuqyahDetails(
          categoryId: categoryId,
          languageCode: _languageCode,
          initialSubcategoryId: currentUiState.selectedSubcategoryId,
          initialTopicId: currentUiState.selectedTopicId,
        );
      }
    }
  }

  /// Get current language code
  String get _languageCode {
    try {
      final language = _settingsPresenter.currentUiState.selectedDuaLanguage;
      return LanguageCodeService.toCode(language);
    } catch (e) {
      return 'bn';
    }
  }

  Map<int, List<RuqyahInstantEntity>> _instantsCache = {};
  Map<int, List<RuqyahDetailEntity>> _detailsCache = {};
  Map<int, RuqyahSubcategoryEntity> _subcategoryCache = {};

  /// Last failed operation for retry
  _LastFailedOperation? _lastFailedOperation;

  /// Load ruqyah details for a category
  Future<void> loadRuqyahDetails({
    required int categoryId,
    required String languageCode,
    int? initialSubcategoryId,
    int? initialTopicId,
  }) async {
    if (isClosed) return;

    uiState.value = currentUiState.copyWith(
      isLoading: true,
      clearError: true,
      categoryId: categoryId,
    );

    await catchFutureOrVoid(
      () async {
        // Load subcategories first
        final subcategories = await _repository
            .getRuqyahSubcategoriesWithCounts(
              categoryId,
              languageCode: languageCode,
            );

        if (isClosed) return;

        // Load instants for all subcategories
        final List<RuqyahInstantEntity> allInstants = [];
        final List<RuqyahDetailEntity> allDetails = [];

        for (final subcategory in subcategories) {
          final instants = await _repository.getRuqyahInstantsBySubcategoryId(
            subcategory.id,
            languageCode: languageCode,
          );
          allInstants.addAll(instants);

          final details = await _repository.getRuqyahDetailsBySubcategoryId(
            subcategory.id,
            languageCode: languageCode,
          );
          allDetails.addAll(details);
        }

        if (isClosed) return;

        // Sort instants: Quran (topicId 1) first, then Sunnah (topicId 2)
        // Maintain serial order (by id) within each topic group
        allInstants.sort((a, b) {
          final topicCompare = (a.topicId ?? 0).compareTo(b.topicId ?? 0);
          if (topicCompare != 0) return topicCompare;
          return a.id.compareTo(b.id);
        });

        // Determine initial page index
        int initialPageIndex = 0;
        if (initialSubcategoryId != null) {
          final index = subcategories.indexWhere(
            (s) => s.id == initialSubcategoryId,
          );
          if (index >= 0) {
            initialPageIndex = index;
          }
        }

        _buildCaches(allInstants, allDetails, subcategories);

        uiState.value = currentUiState.copyWith(
          isLoading: false,
          subcategories: subcategories,
          instants: allInstants,
          details: allDetails,
          selectedSubcategoryId: initialSubcategoryId,
          selectedTopicId: initialTopicId,
          currentPageIndex: initialPageIndex,
        );
      },
      onError: (error, stackTrace) {
        if (isClosed) return;
        _lastFailedOperation = _LastFailedOperation(
          categoryId: categoryId,
          languageCode: languageCode,
          initialSubcategoryId: initialSubcategoryId,
          initialTopicId: initialTopicId,
        );
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          errorState: RuqyahErrorState(
            errorContext: RuqyahErrorContext.loadingDetails,
            localizedMessage: 'Failed to load ruqyah details',
            helpMessage: 'Please check your connection and try again',
            canRetry: true,
          ),
        );
      },
    );
  }

  /// Load instants for a specific subcategory (used by InstantRuqyahTopicsPage)
  Future<void> loadInstantsForSubcategory({
    required int subcategoryId,
    required String languageCode,
  }) async {
    if (isClosed) return;

    uiState.value = currentUiState.copyWith(isLoading: true, clearError: true);

    await catchFutureOrVoid(
      () async {
        final results = await Future.wait([
          _repository.getRuqyahInstantsBySubcategoryId(
            subcategoryId,
            languageCode: languageCode,
          ),
          _repository.getRuqyahDetailsBySubcategoryId(
            subcategoryId,
            languageCode: languageCode,
          ),
        ]);

        if (isClosed) return;

        final instants = results[0] as List<RuqyahInstantEntity>;
        final details = results[1] as List<RuqyahDetailEntity>;

        // Sort instants: Quran (topicId 1) first, then Sunnah (topicId 2)
        // Maintain serial order (by id) within each topic group
        final sortedInstants = List<RuqyahInstantEntity>.from(instants)
          ..addAll(
            details.map(
              (d) => RuqyahInstantEntity(
                id: d.id,
                topicId: d.topicId,
                topicName: d.topicName,
                name: d.topicName ?? '',
                content: d.text,
                translation: d.text,
                categoryId: d.categoryId,
                subcategoryId: d.subcategoryId,
              ),
            ),
          )
          ..sort((a, b) {
            final topicCompare = (a.topicId ?? 0).compareTo(b.topicId ?? 0);
            if (topicCompare != 0) return topicCompare;
            return a.id.compareTo(b.id);
          });

        uiState.value = currentUiState.copyWith(
          isLoading: false,
          instants: sortedInstants,
          selectedSubcategoryId: subcategoryId,
        );

        // Update caches for this subcategory
        _instantsCache[subcategoryId] = instants;
        _detailsCache[subcategoryId] = details;
      },
      onError: (error, stackTrace) {
        if (isClosed) return;
        _lastFailedOperation = _LastFailedOperation(
          categoryId: 0,
          languageCode: languageCode,
          initialSubcategoryId: subcategoryId,
        );
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          errorState: RuqyahErrorState(
            errorContext: RuqyahErrorContext.loadingInstants,
            localizedMessage: 'Failed to load ruqyah content',
            helpMessage: 'Please check your connection and try again',
            canRetry: true,
          ),
        );
      },
    );
  }

  void _buildCaches(
    List<RuqyahInstantEntity> instants,
    List<RuqyahDetailEntity> details,
    List<RuqyahSubcategoryEntity> subcategories,
  ) {
    _instantsCache = {};
    _detailsCache = {};
    _subcategoryCache = {};

    for (final sub in subcategories) {
      _subcategoryCache[sub.id] = sub;
    }

    for (final instant in instants) {
      final id = instant.subcategoryId ?? 0;
      _instantsCache.putIfAbsent(id, () => []).add(instant);

      // Also add to details cache as a fallback for unified view
      _detailsCache
          .putIfAbsent(id, () => [])
          .add(
            RuqyahDetailEntity(
              id: instant.id,
              topicId: instant.topicId,
              topicName: instant.topicName,
              text: instant.translation ?? instant.content,
              categoryId: instant.categoryId,
              subcategoryId: instant.subcategoryId,
            ),
          );
    }

    for (final detail in details) {
      final id = detail.subcategoryId ?? 0;
      // Avoid duplicates if already added from instants
      final existing = _detailsCache[id] ?? [];
      if (!existing.any((d) => d.id == detail.id)) {
        _detailsCache.putIfAbsent(id, () => []).add(detail);
      }
    }
  }

  List<RuqyahInstantEntity> getInstantsForSubcategory(int subcategoryId) {
    return _instantsCache[subcategoryId] ?? const [];
  }

  List<RuqyahDetailEntity> getDetailsForSubcategory(int subcategoryId) {
    return _detailsCache[subcategoryId] ?? const [];
  }

  RuqyahSubcategoryEntity? getSubcategoryById(int id) {
    return _subcategoryCache[id];
  }

  Map<int, List<RuqyahDetailEntity>> get groupedDetails => _detailsCache;

  /// Get content for a specific subcategory (instants or details converted to instants)
  /// This is the main method to use for displaying content, as it handles
  /// both categories with instants (like Category 2) and categories with details (like Category 1)
  List<RuqyahInstantEntity> getContentForSubcategory(int subcategoryId) {
    // First try to get instants
    final instants = getInstantsForSubcategory(subcategoryId);
    if (instants.isNotEmpty) {
      return instants;
    }

    // Fall back to details converted to instant format
    final details = getDetailsForSubcategory(subcategoryId);
    return details
        .map(
          (detail) => RuqyahInstantEntity(
            id: detail.id,
            topicId: detail.topicId,
            topicName: detail.topicName,
            name: detail.topicName ?? '',
            content: detail.text,
            arabicText: null,
            transliteration: null,
            translation: detail.text,
            reference: null,
            audio: null,
            categoryId: detail.categoryId,
            subcategoryId: detail.subcategoryId,
          ),
        )
        .toList();
  }

  /// Check if a subcategory has any content (instants or details)
  bool hasContentForSubcategory(int subcategoryId) {
    return getContentForSubcategory(subcategoryId).isNotEmpty;
  }

  /// Update current page index
  void updatePageIndex(int index) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(currentPageIndex: index);
  }

  /// Toggle settings panel
  void toggleSettings() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      isSettingsOpen: !currentUiState.isSettingsOpen,
    );
  }

  /// Retry last failed operation
  Future<void> retryLastFailedOperation() async {
    if (_lastFailedOperation == null) return;

    final operation = _lastFailedOperation!;
    _lastFailedOperation = null;

    await loadRuqyahDetails(
      categoryId: operation.categoryId,
      languageCode: operation.languageCode,
      initialSubcategoryId: operation.initialSubcategoryId,
      initialTopicId: operation.initialTopicId,
    );
  }

  @override
  void onClose() {
    _instantsCache.clear();
    _detailsCache.clear();
    _subcategoryCache.clear();
    super.onClose();
  }
}

/// Last failed operation for retry
class _LastFailedOperation {
  final int categoryId;
  final String languageCode;
  final int? initialSubcategoryId;
  final int? initialTopicId;

  _LastFailedOperation({
    required this.categoryId,
    required this.languageCode,
    this.initialSubcategoryId,
    this.initialTopicId,
  });
}
