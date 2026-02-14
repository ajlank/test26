import 'package:dio/dio.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/entities/translation_file_entity.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/download_translation_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/get_all_translations_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/get_selected_translations_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/select_translation_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/unselect_translation_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/presenter/translation_selection_ui_state.dart';

class TranslationSelectionPresenter
    extends BasePresenter<TranslationSelectionUiState>
    with CommonPresenterMixin<TranslationSelectionUiState> {
  final GetAllTranslationsUseCase getAllTranslationsUseCase;
  final GetSelectedTranslationsUseCase getSelectedTranslationsUseCase;
  final SelectTranslationUseCase selectTranslationUseCase;
  final UnselectTranslationUseCase unselectTranslationUseCase;
  final DownloadTranslationUseCase downloadTranslationUseCase;
  final TranslationRepository repository;

  CancelToken? _currentDownloadToken;

  @override
  final Obs<TranslationSelectionUiState> uiState =
      Obs<TranslationSelectionUiState>(const TranslationSelectionUiState());

  @override
  TranslationSelectionUiState get currentUiState => uiState.value;

  TranslationSelectionPresenter({
    required this.getAllTranslationsUseCase,
    required this.getSelectedTranslationsUseCase,
    required this.selectTranslationUseCase,
    required this.unselectTranslationUseCase,
    required this.downloadTranslationUseCase,
    required this.repository,
  });

  bool _isSearchMode = false;

  Future<void> initialize() async {
    if (isClosed) return;

    // Reset search mode flag - ensures Settings page persists changes
    _isSearchMode = false;

    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final translations = await getAllTranslationsUseCase.execute();
      final selected = await getSelectedTranslationsUseCase.execute();
      final downloaded = await repository.getDownloadedTranslations();

      final Map<String, List<TranslationFileEntity>> byLanguage = {};
      for (final translation in translations) {
        byLanguage
            .putIfAbsent(translation.languageCode, () => [])
            .add(translation);
      }

      byLanguage.forEach((key, value) {
        value.sort((a, b) => a.name.compareTo(b.name));
      });

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        translations: translations,
        translationsByLanguage: byLanguage,
        selectedTranslations: selected,
        downloadedTranslations: {...downloaded, 'en_sahih', 'bn_bayaan'},
        isLoading: false,
      );
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> initializeForSearch(List<String> initialSelected) async {
    if (isClosed) return;
    _isSearchMode = true;

    uiState.value = currentUiState.copyWith(isLoading: true);

    try {
      final translations = await getAllTranslationsUseCase.execute();
      // Use provided initial selection instead of fetching from repository
      final selected = initialSelected;
      final downloaded = await repository.getDownloadedTranslations();

      final Map<String, List<TranslationFileEntity>> byLanguage = {};
      for (final translation in translations) {
        byLanguage
            .putIfAbsent(translation.languageCode, () => [])
            .add(translation);
      }

      byLanguage.forEach((key, value) {
        value.sort((a, b) => a.name.compareTo(b.name));
      });

      if (isClosed) return;

      uiState.value = currentUiState.copyWith(
        translations: translations,
        translationsByLanguage: byLanguage,
        selectedTranslations: selected,
        downloadedTranslations: {...downloaded, 'en_sahih', 'bn_bayaan'},
        isLoading: false,
      );
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  bool isTranslationSelected(String fileName) {
    return currentUiState.selectedTranslations.contains(fileName);
  }

  bool isTranslationDownloaded(String fileName) {
    return currentUiState.downloadedTranslations.contains(fileName);
  }

  bool canSelectMore() {
    return currentUiState.selectedTranslations.length < 3;
  }

  Future<void> toggleTranslation(TranslationFileEntity translation) async {
    if (!isTranslationDownloaded(translation.fileName)) {
      return;
    }

    if (isTranslationSelected(translation.fileName)) {
      // Prevent deselecting if it's the only one selected
      if (currentUiState.selectedTranslations.length <= 1) {
        if (isClosed) return;
        uiState.value = currentUiState.copyWith(
          error: 'At least one translation must be selected',
        );
        return;
      }

      // Only persist if NOT in search mode
      if (!_isSearchMode) {
        await unselectTranslationUseCase.execute(translation.fileName);
      }

      final updated = List<String>.from(currentUiState.selectedTranslations);
      updated.remove(translation.fileName);
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(selectedTranslations: updated);
    } else {
      if (!canSelectMore()) {
        if (isClosed) return;
        uiState.value = currentUiState.copyWith(
          error: 'Maximum 3 translations can be selected',
        );
        return;
      }

      // Only persist if NOT in search mode
      if (!_isSearchMode) {
        await selectTranslationUseCase.execute(translation.fileName);
      }

      final updated = List<String>.from(currentUiState.selectedTranslations);
      updated.add(translation.fileName);
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(selectedTranslations: updated);
    }
  }

  Future<void> downloadTranslation(TranslationFileEntity translation) async {
    if (currentUiState.activeDownload != null) {
      return;
    }

    _currentDownloadToken = CancelToken();

    uiState.value = currentUiState.copyWith(
      activeDownload: translation.fileName,
      downloadProgress: 0.0,
    );

    try {
      await downloadTranslationUseCase.execute(
        translation: translation,
        onProgress: (progress) {
          if (isClosed) return;
          uiState.value = currentUiState.copyWith(downloadProgress: progress);
        },
        cancelToken: _currentDownloadToken,
      );

      final downloaded = Set<String>.from(
        currentUiState.downloadedTranslations,
      );
      downloaded.add(translation.fileName);

      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        downloadedTranslations: downloaded,
        clearActiveDownload: true,
        downloadProgress: 0.0,
      );

      await toggleTranslation(translation);
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        clearActiveDownload: true,
        downloadProgress: 0.0,
        error: e.toString(),
      );
    }
  }

  void cancelDownload() {
    _currentDownloadToken?.cancel();
    _currentDownloadToken = null;

    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      clearActiveDownload: true,
      downloadProgress: 0.0,
    );
  }

  void clearError() {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(error: null);
  }
}
