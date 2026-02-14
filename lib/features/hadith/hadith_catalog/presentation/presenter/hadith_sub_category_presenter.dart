import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/entities/subjectwise_subcategory_entity.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'hadith_sub_category_ui_state.dart';

/// Presenter for Hadith Sub Category feature
class HadithSubCategoryPresenter extends BasePresenter<HadithSubCategoryUiState>
    with CommonPresenterMixin<HadithSubCategoryUiState> {
  HadithSubCategoryPresenter(this.currentCategory) {
    _loadSubcategories();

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
      _loadSubcategories();
    }
  }

  String _getLanguageCode() =>
      locate<HadithLanguageService>().getLanguageCode();

  final CategoryEntity currentCategory;
  List<SubjectwiseSubcategoryEntity> _subcategories = [];

  /// Get subcategories as SubCategoryModel for display
  List<SubCategoryModel> get subCategories {
    return _subcategories
        .map(
          (subcategory) => SubCategoryModel(
            id: subcategory.id,
            name: subcategory.title,
            hadithCount: subcategory.hadithCount,
            hadithDetailsSubCategoryId: subcategory.id,
          ),
        )
        .toList();
  }

  @override
  final Obs<HadithSubCategoryUiState> uiState = Obs(
    HadithSubCategoryUiState.initial(),
  );

  @override
  HadithSubCategoryUiState get currentUiState => uiState.value;

  /// Load subcategories from database
  Future<void> _loadSubcategories() async {
    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final repository = locate<HadithRepository>();
      final languageCode = _getLanguageCode();
      _subcategories = await repository.getSubjectwiseSubcategoriesByCategoryId(
        currentCategory.id,
        languageCode: languageCode,
      );

      uiState.value = currentUiState.copyWith(isLoading: false);
    } catch (e) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load subcategories',
      );
      _subcategories = [];
    }
  }

  /// Get hadiths for a specific subcategory (placeholder for now)
  List<HadithModel>? getHadithsForSubCategory(int subCategoryId) {
    return [];
  }
}
