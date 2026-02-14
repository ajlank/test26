import 'package:flutter/services.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/utils/quran_utils.dart';
import 'package:one_ummah/core/utils/share_helper.dart';
import 'package:one_ummah/features/quran/daily_ayah/data/repositories/daily_ayah_repository.dart';
import 'package:one_ummah/features/quran/quran_details/domain/entities/ayah_entity.dart';
import 'daily_ayah_ui_state.dart';

/// Presenter for Daily Ayah screen
/// Handles fetching random ayahs, sharing, and navigation to Quran details
class DailyAyahPresenter extends BasePresenter<DailyAyahUiState>
    with CommonPresenterMixin<DailyAyahUiState> {
  final DailyAyahRepository _repository;

  DailyAyahPresenter({DailyAyahRepository? repository})
    : _repository = repository ?? locate<DailyAyahRepository>();

  @override
  final Obs<DailyAyahUiState> uiState = Obs(DailyAyahUiState.initial());

  @override
  DailyAyahUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    fetchDailyAyah();
  }

  /// Fetches a random ayah from the database
  Future<void> fetchDailyAyah() async {
    await toggleLoading(loading: true);

    final AyahEntity? ayah = await _repository.getRandomAyah();

    if (ayah != null) {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        currentAyah: ayah,
      );
    } else {
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        userMessage: 'Failed to load daily ayah. Please try again.',
      );
    }
  }

  /// Refreshes to get a new random ayah
  Future<void> refreshAyah() async {
    await fetchDailyAyah();
  }

  /// Copies the ayah to clipboard for sharing
  /// Returns the formatted string that was copied
  Future<String> copyAyahToClipboard() async {
    final AyahEntity? ayah = currentUiState.currentAyah;
    if (ayah == null) return '';

    final String surahName = QuranUtils.getSurahName(ayah.surahNumber);
    final StringBuffer buffer = StringBuffer();

    // Arabic text
    buffer.writeln(ayah.arabicText);
    buffer.writeln();

    // Translation - use additionalTranslations if available
    if (ayah.additionalTranslations.isNotEmpty) {
      for (final translation in ayah.additionalTranslations) {
        buffer.writeln(translation.text);
        buffer.writeln();
      }
    }

    // Reference
    buffer.writeln('- $surahName ${ayah.surahNumber}:${ayah.ayahNumber}');

    final String shareText = buffer.toString();
    await Clipboard.setData(ClipboardData(text: shareText));

    return shareText;
  }

  /// Returns the surah number and ayah number for navigation
  (int surahNumber, int ayahNumber)? getNavigationData() {
    final AyahEntity? ayah = currentUiState.currentAyah;
    if (ayah == null) return null;
    return (ayah.surahNumber, ayah.ayahNumber);
  }

  /// Shares the current ayah using native share dialog
  Future<void> shareAyah() async {
    final AyahEntity? ayah = currentUiState.currentAyah;
    if (ayah == null) return;

    final String surahName = QuranUtils.getSurahName(ayah.surahNumber);
    final List<String> translations = ayah.additionalTranslations
        .map((t) => t.text)
        .toList();
    final List<String> translatorNames = ayah.additionalTranslations
        .map((t) => t.name)
        .toList();

    final String shareText = ShareHelper.formatAyahForSharing(
      arabicText: ayah.arabicText,
      surahName: surahName,
      surahNumber: ayah.surahNumber,
      ayahNumber: ayah.ayahNumber,
      translations: translations,
      translatorNames: translatorNames,
    );

    await ShareHelper.shareText(text: shareText);
  }

  /// Reports an issue with the current ayah
  Future<void> reportAyah() async {
    final AyahEntity? ayah = currentUiState.currentAyah;
    if (ayah == null) return;

    await ShareHelper.reportAyah(
      surahId: ayah.surahNumber,
      ayahId: ayah.ayahNumber,
    );
  }
}
