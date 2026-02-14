import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/prayer_notification_service.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';
import 'package:one_ummah/l10n/app_localizations.dart';
import 'settings_ui_state.dart';

/// Presenter for Settings screen
/// Manages the state and UI logic for app settings
class SettingsPresenter extends BasePresenter<SettingsUiState>
    with CommonPresenterMixin<SettingsUiState> {
  SettingsPresenter({required LocalCacheService cacheService})
    : _cacheService = cacheService {
    _loadCachedSettings();
  }

  final LocalCacheService _cacheService;

  @override
  final Obs<SettingsUiState> uiState = Obs(SettingsUiState.initial());

  @override
  SettingsUiState get currentUiState => uiState.value;

  void _loadCachedSettings() {
    final bool? showTajweed = _cacheService.getData<bool>(
      key: CacheKeys.showTajweed,
    );
    if (showTajweed != null) {
      uiState.value = uiState.value.copyWith(showTajweed: showTajweed);
    }

    final String? appLanguageCode = _cacheService.getData<String>(
      key: CacheKeys.appLanguageCode,
    );
    if (appLanguageCode != null) {
      uiState.value = uiState.value.copyWith(
        selectedLanguage: appLanguageCode == 'bn' ? 'Bengali' : 'English',
      );
    }

    final String? selectedDuaLanguage = _cacheService.getData<String>(
      key: CacheKeys.selectedDuaLanguage,
    );
    if (selectedDuaLanguage != null) {
      uiState.value = uiState.value.copyWith(
        selectedDuaLanguage: selectedDuaLanguage,
      );
    }

    final String? selectedHadithLanguage = _cacheService.getData<String>(
      key: CacheKeys.selectedHadithLanguage,
    );
    if (selectedHadithLanguage != null) {
      uiState.value = uiState.value.copyWith(
        selectedHadithLanguage: selectedHadithLanguage,
      );
    } else if (appLanguageCode != null) {
      // If no hadith language is cached, default to app language
      final hadithLang = appLanguageCode == 'bn' ? 'Bengali' : 'English';
      uiState.value = uiState.value.copyWith(
        selectedHadithLanguage: hadithLang,
      );
    }

    final String? wordByWordLang = _cacheService.getData<String>(
      key: CacheKeys.wordByWordLanguage,
    );
    if (wordByWordLang != null) {
      uiState.value = uiState.value.copyWith(
        wordByWordLanguage: wordByWordLang,
      );
    }

    // Load prayer notification bar setting
    final bool? prayerNotificationBarEnabled = _cacheService.getData<bool>(
      key: CacheKeys.prayerNotificationBarEnabled,
    );
    if (prayerNotificationBarEnabled != null) {
      uiState.value = uiState.value.copyWith(
        prayerNotificationBarEnabled: prayerNotificationBarEnabled,
      );
    }
  }

  /// Available languages for the app
  static const List<String> availableLanguages = ['English', 'Bengali'];

  /// Available word-by-word languages
  static const List<String> wordByWordLanguages = ['English', 'Bengali'];

  // ============ Section Expansion Toggles ============
  // Accordion behavior: Only one section can be expanded at a time.
  // When a section is expanded, all other sections are automatically collapsed.

  /// Collapses all expandable sections
  void _collapseAllSections() {
    uiState.value = uiState.value.copyWith(
      isGeneralExpanded: false,
      isDisplayExpanded: false,
      isFontExpanded: false,
      isAppearanceExpanded: false,
      isNotificationExpanded: false,
      isAudioExpanded: false,
    );
  }

  /// Toggle General Settings section expansion
  void toggleGeneralExpansion() {
    final isCurrentlyExpanded = uiState.value.isGeneralExpanded;
    _collapseAllSections();
    if (!isCurrentlyExpanded) {
      uiState.value = uiState.value.copyWith(isGeneralExpanded: true);
    }
  }

  /// Toggle Display Settings section expansion
  void toggleDisplayExpansion() {
    final isCurrentlyExpanded = uiState.value.isDisplayExpanded;
    _collapseAllSections();
    if (!isCurrentlyExpanded) {
      uiState.value = uiState.value.copyWith(isDisplayExpanded: true);
    }
  }

  /// Toggle Font Settings section expansion
  void toggleFontExpansion() {
    final isCurrentlyExpanded = uiState.value.isFontExpanded;
    _collapseAllSections();
    if (!isCurrentlyExpanded) {
      uiState.value = uiState.value.copyWith(isFontExpanded: true);
    }
  }

  /// Toggle Appearance Settings section expansion
  void toggleAppearanceExpansion() {
    final isCurrentlyExpanded = uiState.value.isAppearanceExpanded;
    _collapseAllSections();
    if (!isCurrentlyExpanded) {
      uiState.value = uiState.value.copyWith(isAppearanceExpanded: true);
    }
  }

  /// Toggle Notification Settings section expansion
  void toggleNotificationExpansion() {
    final isCurrentlyExpanded = uiState.value.isNotificationExpanded;
    _collapseAllSections();
    if (!isCurrentlyExpanded) {
      uiState.value = uiState.value.copyWith(isNotificationExpanded: true);
    }
  }

  /// Toggle Audio Settings section expansion
  void toggleAudioExpansion() {
    final isCurrentlyExpanded = uiState.value.isAudioExpanded;
    _collapseAllSections();
    if (!isCurrentlyExpanded) {
      uiState.value = uiState.value.copyWith(isAudioExpanded: true);
    }
  }

  /// Toggle App Language dropdown expansion
  void toggleAppLanguageExpansion() {
    uiState.value = uiState.value.copyWith(
      isAppLanguageExpanded: !uiState.value.isAppLanguageExpanded,
    );
  }

  // ============ General Settings ============

  /// Change app language
  void changeLanguage(String language) {
    uiState.value = uiState.value.copyWith(
      selectedLanguage: language,
      isAppLanguageExpanded: false,
    );
  }

  /// Change hadith language
  void changeHadithLanguage(String language) {
    uiState.value = uiState.value.copyWith(selectedHadithLanguage: language);
    unawaited(
      _cacheService.saveData<String>(
        key: CacheKeys.selectedHadithLanguage,
        value: language,
      ),
    );
  }

  /// Change dua language
  void changeDuaLanguage(String language) {
    uiState.value = uiState.value.copyWith(selectedDuaLanguage: language);
    unawaited(
      _cacheService.saveData<String>(
        key: CacheKeys.selectedDuaLanguage,
        value: language,
      ),
    );
  }

  /// Toggle keep screen on
  void toggleKeepScreenOn(bool value) {
    uiState.value = uiState.value.copyWith(keepScreenOn: value);
  }

  // ============ Display Settings ============

  /// Toggle show Arabic text
  /// At least one of Arabic or Translation must be enabled
  void toggleShowArabic(bool value, {BuildContext? context}) {
    final bool currentShowTranslation = uiState.value.showTranslation;

    // If trying to turn off Arabic AND Translation is also off, don't allow it
    if (!value && !currentShowTranslation) {
      if (context != null) {
        final l10n = AppLocalizations.of(context);
        if (l10n != null) {
          addUserMessage(l10n.arabicOrTranslationRequired);
        }
      }
      // Force refresh the UI to revert any visual changes
      uiState.refresh();
      return;
    }

    uiState.value = uiState.value.copyWith(showArabic: value);
  }

  /// Toggle show translation text
  /// At least one of Arabic or Translation must be enabled
  void toggleShowTranslation(bool value, {BuildContext? context}) {
    final bool currentShowArabic = uiState.value.showArabic;

    // If trying to turn off Translation AND Arabic is also off, don't allow it
    if (!value && !currentShowArabic) {
      if (context != null) {
        final l10n = AppLocalizations.of(context);
        if (l10n != null) {
          addUserMessage(l10n.arabicOrTranslationRequired);
        }
      }
      // Force refresh the UI to revert any visual changes
      uiState.refresh();
      return;
    }

    uiState.value = uiState.value.copyWith(showTranslation: value);
  }

  /// Toggle show reference (for Dua)
  void toggleShowReference(bool value) {
    uiState.value = uiState.value.copyWith(showReference: value);
  }

  /// Toggle show chapter (for Hadith)
  void toggleShowChapter(bool value) {
    uiState.value = uiState.value.copyWith(showChapter: value);
  }

  /// Toggle show Tashkeel (diacritics)
  void toggleShowTashkeel(bool value) {
    uiState.value = uiState.value.copyWith(showTashkeel: value);
  }

  /// Toggle Tajweed color highlighting
  void toggleShowTajweed(bool value) {
    uiState.value = uiState.value.copyWith(showTajweed: value);
    unawaited(
      _cacheService.saveData<bool>(key: CacheKeys.showTajweed, value: value),
    );
  }

  /// Toggle word-by-word translation
  /// If enabling Word by Word and Arabic is off, auto-enable Arabic
  void toggleShowWordByWord(bool value) {
    final bool currentShowArabic = uiState.value.showArabic;

    // If turning on WordByWord and Arabic is off, automatically turn on Arabic
    if (value && !currentShowArabic) {
      uiState.value = uiState.value.copyWith(
        showWordByWord: value,
        showArabic: true,
      );
    } else {
      uiState.value = uiState.value.copyWith(showWordByWord: value);
    }
  }

  /// Change word-by-word language
  void changeWordByWordLanguage(String language) {
    uiState.value = uiState.value.copyWith(wordByWordLanguage: language);
    unawaited(
      _cacheService.saveData<String>(
        key: CacheKeys.wordByWordLanguage,
        value: language,
      ),
    );
  }

  /// Toggle transliteration display in word-by-word view
  void toggleShowTransliteration(bool value) {
    uiState.value = uiState.value.copyWith(showTransliteration: value);
  }

  // ============ Font Settings ============

  /// Change Arabic font size
  void changeArabicFontSize(double size) {
    uiState.value = uiState.value.copyWith(arabicFontSize: size);
  }

  /// Change translation font size
  void changeTranslationFontSize(double size) {
    uiState.value = uiState.value.copyWith(translationFontSize: size);
  }

  /// Change tafsir font size
  void changeTafsirFontSize(double size) {
    uiState.value = uiState.value.copyWith(tafsirFontSize: size);
  }

  /// Change selected Arabic font
  void changeArabicFont(ArabicFonts font) {
    uiState.value = uiState.value.copyWith(selectedArabicFont: font);
  }

  // ============ Appearance Settings ============

  /// Toggle dark theme
  void toggleDarkTheme(bool value) {
    uiState.value = uiState.value.copyWith(isDarkTheme: value);
  }

  /// Toggle view mode (vertical/horizontal)
  void toggleViewMode(bool isVertical) {
    uiState.value = uiState.value.copyWith(isVerticalViewMode: isVertical);
  }

  // ============ Notification Settings ============

  /// Toggle memorize notification
  void toggleMemorizeNotification(bool value) {
    uiState.value = uiState.value.copyWith(memorizeNotificationEnabled: value);
  }

  /// Toggle schedule duas
  void toggleScheduleDuas(bool value) {
    uiState.value = uiState.value.copyWith(scheduleDuasEnabled: value);
  }

  /// Toggle daily notification
  void toggleDailyNotification(bool value) {
    uiState.value = uiState.value.copyWith(dailyNotificationEnabled: value);
  }

  /// Change notification time
  void changeNotificationTime(TimeOfDay time) {
    uiState.value = uiState.value.copyWith(notificationTime: time);
  }

  /// Toggle prayer times notification bar (Android only)
  void togglePrayerNotificationBar(bool value) {
    uiState.value = uiState.value.copyWith(prayerNotificationBarEnabled: value);
    // Update the native notification service
    final notificationService = locate<PrayerNotificationService>();
    unawaited(notificationService.setNotificationEnabled(value));
    // Save to cache
    unawaited(
      _cacheService.saveData<bool>(
        key: CacheKeys.prayerNotificationBarEnabled,
        value: value,
      ),
    );
  }

  // ============ Audio Settings ============

  /// Toggle pause on background
  void togglePauseOnBackground(bool value) {
    uiState.value = uiState.value.copyWith(pauseOnBackground: value);
  }

  /// Update audio cache size display (UI only - no actual functionality)
  void updateAudioCacheSize(String size) {
    uiState.value = uiState.value.copyWith(audioCacheSize: size);
  }

  /// Download all audio (UI only - no actual functionality)
  void onDownloadAllAudio() {
    // UI only - no functionality
  }

  /// Clear audio cache (UI only - no actual functionality)
  void onClearAudioCache() {
    // UI only - no functionality
  }
}
