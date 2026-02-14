import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/constants/language_constants.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/names_of_allah/domain/repositories/allah_name_repository.dart';
import 'package:one_ummah/features/names_of_allah/presentation/presenter/names_of_allah_ui_state.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

class NamesOfAllahPresenter extends BasePresenter<NamesOfAllahUiState>
    with CommonPresenterMixin<NamesOfAllahUiState> {
  final AllahNameRepository _repository;

  NamesOfAllahPresenter(this._repository);

  @override
  final Obs<NamesOfAllahUiState> uiState = Obs<NamesOfAllahUiState>(
    NamesOfAllahUiState.initial(),
  );

  @override
  NamesOfAllahUiState get currentUiState => uiState.value;

  String get _languageCode {
    try {
      final settingsPresenter = locate<SettingsPresenter>();
      return settingsPresenter.currentUiState.selectedLanguage == 'Bengali'
          ? LanguageConstants.bengali
          : LanguageConstants.english;
    } catch (e) {
      return LanguageConstants.english;
    }
  }

  @override
  void onInit() {
    super.onInit();
    _loadNames();
  }

  Future<void> _loadNames() async {
    try {
      final names = await _repository.getAllNames(languageCode: _languageCode);
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(isLoading: false, names: names);
    } catch (e) {
      if (isClosed) return;
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load names',
      );
    }
  }

  void toggleViewMode() {
    final newMode = currentUiState.viewMode == ViewMode.list
        ? ViewMode.grid
        : ViewMode.list;
    uiState.value = currentUiState.copyWith(viewMode: newMode);
  }

  @override
  Future<void> refresh() async {
    uiState.value = currentUiState.copyWith(isLoading: true);
    await _loadNames();
  }
}
