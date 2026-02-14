import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/quran/quran_details/data/repositories/copy_repository.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/copy_entity.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/copy_ui_state.dart';

/// Presenter for managing copy operations
class CopyPresenter extends BasePresenter<CopyUiState>
    with CommonPresenterMixin<CopyUiState> {
  final CopyRepository _copyRepository;

  @override
  final Obs<CopyUiState> uiState = Obs(CopyUiState.initial());

  @override
  CopyUiState get currentUiState => uiState.value;

  CopyPresenter() : _copyRepository = locate<CopyRepository>();

  /// Updates the selected copy type
  void updateCopyType(CopyType type) {
    uiState.value = uiState.value.copyWith(selectedCopyType: type);
  }

  /// Updates the ayah range for copying
  void updateAyahRange(int start, int end) {
    uiState.value = uiState.value.copyWith(startAyah: start, endAyah: end);
  }

  /// Updates the surah name
  void updateSurahName(String name) {
    uiState.value = uiState.value.copyWith(surahName: name);
  }

  /// Resets the state to initial values
  void resetState() {
    uiState.value = CopyUiState.initial();
  }

  /// Copies the selected ayahs to clipboard
  Future<void> copyAyahs({
    required int surahId,
    required int totalAyahs,
    required BuildContext context,
  }) async {
    // Get the localized message before async operations
    final String message = context.l10n.ayahCopiedToClipboard;

    await executeTaskWithLoading(() async {
      final result = await _copyRepository.getAyahsForCopy(
        startAyah: uiState.value.startAyah,
        endAyah: uiState.value.endAyah,
        surahId: surahId,
        copyType: uiState.value.selectedCopyType,
        surahName: uiState.value.surahName,
      );

      await _copyRepository.copyToClipboard(result.formattedText);

      uiState.value = uiState.value.copyWith(
        copyEntity: result,
        userMessage: message,
      );
    });
  }

  @override
  void onClose() {
    uiState.close();
    super.onClose();
  }
}
