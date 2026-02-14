import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/dua/dua_details/domain/services/dua_sharing_service.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/widgets/copy_scope_picker_bottom_sheet.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/category_entity.dart';
import 'package:one_ummah/features/dua/dua_home/domain/entities/dua_entity.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'daily_dua_ui_state.dart';
import 'package:one_ummah/features/dua/core/services/language_code_service.dart';

/// Presenter for Daily Dua screen
/// Loads random dua from the database
class DailyDuaPresenter extends BasePresenter<DailyDuaUiState>
    with CommonPresenterMixin<DailyDuaUiState> {
  final DuaRepository _repository;
  final SettingsPresenter _settingsPresenter;

  DailyDuaPresenter(this._repository, this._settingsPresenter);

  DuaRepository get repository => _repository;

  @override
  final Obs<DailyDuaUiState> uiState = Obs(DailyDuaUiState.initial());

  @override
  DailyDuaUiState get currentUiState => uiState.value;

  /// Get current language code
  String get _languageCode {
    try {
      final language = _settingsPresenter.currentUiState.selectedDuaLanguage;
      return LanguageCodeService.toCode(language);
    } catch (e) {
      return 'bn';
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadRandomDua();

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
      loadRandomDua();
    }
  }

  /// Load a random dua from the database
  Future<void> loadRandomDua() async {
    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final dua = await _repository.getRandomDua(languageCode: _languageCode);

      if (isClosed) return;

      if (dua != null) {
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          currentDua: dua,
        );
      } else {
        uiState.value = currentUiState.copyWith(
          isLoading: false,
          userMessage: 'No dua available',
        );
      }
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load dua',
      );
    }
  }

  /// Load another random dua (for refresh functionality)
  Future<void> loadNextDua() async {
    await loadRandomDua();
  }

  /// Share the current dua
  Future<void> shareDua() async {
    final dua = currentUiState.currentDua;
    if (dua == null) return;

    await DuaSharingService.shareDua(duas: [dua]);
  }

  /// Get category and subcategory for the current dua
  /// Returns null if not found
  Future<({CategoryEntity category, SubcategoryEntity subcategory})?>
  getCategoryAndSubcategory() async {
    final dua = currentUiState.currentDua;
    if (dua == null) return null;

    final category = await _repository.getCategoryById(
      dua.categoryId,
      languageCode: _languageCode,
    );
    if (category == null) return null;

    final subcategory = await _repository.getSubcategoryById(
      dua.subcategoryId,
      languageCode: _languageCode,
    );
    if (subcategory == null) return null;

    return (category: category, subcategory: subcategory);
  }

  /// Copy dua to clipboard with scope selection
  /// Handles the business logic of determining scope and performing the copy
  Future<void> copyDua(BuildContext context, DuaEntity dua) async {
    if (!context.mounted) return;

    FormattedDuaContentScope? scope;

    // Check if dua has Arabic or translation content
    if (!DuaSharingService.hasArabicOrTranslation(dua)) {
      // If no Arabic/translation, copy all available content directly
      scope = FormattedDuaContentScope.all;
    } else {
      // Show copy scope picker for duas with Arabic/translation
      scope = await CopyScopePickerBottomSheet.show(context);
      if (scope == null) {
        return; // User cancelled
      }
    }

    try {
      await DuaSharingService.copyDua(duas: [dua], scope: scope);

      if (context.mounted) {
        context.showCopySuccessSnackBar(context.l10n.copiedToClipboard);
      }
    } catch (_) {
      if (context.mounted) {
        context.showSnackBar(context.l10n.failedToCopy);
      }
    }
  }
}
