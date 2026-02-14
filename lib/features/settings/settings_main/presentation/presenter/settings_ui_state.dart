import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_ui_state.dart';
import 'package:one_ummah/core/theme/arabic_fonts.dart';

/// UI State for Settings screen
/// Immutable state class following MVP architecture
class SettingsUiState extends BaseUiState {
  // Section expansion states
  /// Whether General Settings section is expanded
  final bool isGeneralExpanded;

  /// Whether Display Settings section is expanded
  final bool isDisplayExpanded;

  /// Whether Font Settings section is expanded
  final bool isFontExpanded;

  /// Whether Appearance Settings section is expanded
  final bool isAppearanceExpanded;

  /// Whether Notification Settings section is expanded
  final bool isNotificationExpanded;

  /// Whether Audio Settings section is expanded
  final bool isAudioExpanded;

  /// Whether App Language dropdown is expanded
  final bool isAppLanguageExpanded;

  // General settings
  /// Selected app language ("English", "Bengali")
  final String selectedLanguage;

  /// Selected hadith language ("English", "Bengali")
  final String selectedHadithLanguage;

  /// Selected dua language ("English", "Bengali")
  final String selectedDuaLanguage;

  /// Selected translation for Quran
  final String selectedTranslation;

  /// Selected tafseer for Quran
  final String selectedTafseer;

  /// Selected default audio reciter
  final String selectedDefaultAudio;

  /// Keep screen on toggle
  final bool keepScreenOn;

  // Display settings
  /// Show Arabic text toggle
  final bool showArabic;

  /// Show Translation text toggle
  final bool showTranslation;

  /// Show Reference toggle (for Dua)
  final bool showReference;

  /// Show Chapter toggle (for Hadith)
  final bool showChapter;

  /// Show Tashkeel (diacritics) toggle
  final bool showTashkeel;

  /// Show Tajweed color highlighting toggle (for Quran)
  final bool showTajweed;

  /// Show Word-by-Word translation toggle (for Quran)
  final bool showWordByWord;

  /// Selected word-by-word language
  final String wordByWordLanguage;

  /// Show transliteration in word-by-word view
  final bool showTransliteration;

  // Font settings
  /// Arabic font size (18-60)
  final double arabicFontSize;

  /// Translation font size (12-36)
  final double translationFontSize;

  /// Tafsir font size (12-36)
  final double tafsirFontSize;

  /// Selected Arabic font
  final ArabicFonts selectedArabicFont;

  // Appearance settings
  /// Whether dark theme is enabled
  final bool isDarkTheme;

  /// Whether vertical view mode is selected (vs horizontal)
  final bool isVerticalViewMode;

  // Notification settings
  /// Whether memorize notification is enabled
  final bool memorizeNotificationEnabled;

  /// Whether schedule duas is enabled
  final bool scheduleDuasEnabled;

  /// Whether daily notification is enabled
  final bool dailyNotificationEnabled;

  /// Selected notification time
  final TimeOfDay notificationTime;

  /// Whether prayer times notification bar is enabled (Android only)
  final bool prayerNotificationBarEnabled;

  // Audio settings
  /// Pause audio when app goes to background
  final bool pauseOnBackground;

  /// Audio cache size display string (e.g., "125 MB")
  final String audioCacheSize;

  const SettingsUiState({
    super.isLoading = false,
    super.userMessage,
    // Section expansion states
    this.isGeneralExpanded = true,
    this.isDisplayExpanded = false,
    this.isFontExpanded = false,
    this.isAppearanceExpanded = false,
    this.isNotificationExpanded = false,
    this.isAudioExpanded = false,
    this.isAppLanguageExpanded = false,
    // General settings
    this.selectedLanguage = 'English',
    this.selectedHadithLanguage = 'Bengali',
    this.selectedDuaLanguage = 'Bengali',
    this.selectedTranslation = 'Dr. Mustafa Khattab',
    this.selectedTafseer = 'Tafseer Ibn Kathir',
    this.selectedDefaultAudio = 'Mishary Rashid Alafasy',
    this.keepScreenOn = false,
    // Display settings
    this.showArabic = true,
    this.showTranslation = true,
    this.showReference = true,
    this.showChapter = true,
    this.showTashkeel = false,
    this.showTajweed = false,
    this.showWordByWord = false,
    this.wordByWordLanguage = 'English',
    this.showTransliteration = false,
    // Font settings
    this.arabicFontSize = 24.0,
    this.translationFontSize = 16.0,
    this.tafsirFontSize = 14.0,
    this.selectedArabicFont = ArabicFonts.indoPakNastaleeq,
    // Appearance settings
    this.isDarkTheme = false,
    this.isVerticalViewMode = true,
    // Notification settings
    this.memorizeNotificationEnabled = false,
    this.scheduleDuasEnabled = false,
    this.dailyNotificationEnabled = true,
    this.notificationTime = const TimeOfDay(hour: 9, minute: 0),
    this.prayerNotificationBarEnabled = false,
    // Audio settings
    this.pauseOnBackground = true,
    this.audioCacheSize = '0 MB',
  });

  /// Factory constructor for initial state
  factory SettingsUiState.initial() {
    return const SettingsUiState(isLoading: false, isGeneralExpanded: true);
  }

  @override
  SettingsUiState copyWith({
    bool? isLoading,
    String? userMessage,
    // Section expansion states
    bool? isGeneralExpanded,
    bool? isDisplayExpanded,
    bool? isFontExpanded,
    bool? isAppearanceExpanded,
    bool? isNotificationExpanded,
    bool? isAudioExpanded,
    bool? isAppLanguageExpanded,
    // General settings
    String? selectedLanguage,
    String? selectedHadithLanguage,
    String? selectedDuaLanguage,
    String? selectedTranslation,
    String? selectedTafseer,
    String? selectedDefaultAudio,
    bool? keepScreenOn,
    // Display settings
    bool? showArabic,
    bool? showTranslation,
    bool? showReference,
    bool? showChapter,
    bool? showTashkeel,
    bool? showTajweed,
    bool? showWordByWord,
    String? wordByWordLanguage,
    bool? showTransliteration,
    // Font settings
    double? arabicFontSize,
    double? translationFontSize,
    double? tafsirFontSize,
    ArabicFonts? selectedArabicFont,
    // Appearance settings
    bool? isDarkTheme,
    bool? isVerticalViewMode,
    // Notification settings
    bool? memorizeNotificationEnabled,
    bool? scheduleDuasEnabled,
    bool? dailyNotificationEnabled,
    TimeOfDay? notificationTime,
    bool? prayerNotificationBarEnabled,
    // Audio settings
    bool? pauseOnBackground,
    String? audioCacheSize,
  }) {
    return SettingsUiState(
      isLoading: isLoading ?? this.isLoading,
      userMessage: userMessage ?? this.userMessage,
      // Section expansion states
      isGeneralExpanded: isGeneralExpanded ?? this.isGeneralExpanded,
      isDisplayExpanded: isDisplayExpanded ?? this.isDisplayExpanded,
      isFontExpanded: isFontExpanded ?? this.isFontExpanded,
      isAppearanceExpanded: isAppearanceExpanded ?? this.isAppearanceExpanded,
      isNotificationExpanded:
          isNotificationExpanded ?? this.isNotificationExpanded,
      isAudioExpanded: isAudioExpanded ?? this.isAudioExpanded,
      isAppLanguageExpanded:
          isAppLanguageExpanded ?? this.isAppLanguageExpanded,
      // General settings
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      selectedHadithLanguage:
          selectedHadithLanguage ?? this.selectedHadithLanguage,
      selectedDuaLanguage: selectedDuaLanguage ?? this.selectedDuaLanguage,
      selectedTranslation: selectedTranslation ?? this.selectedTranslation,
      selectedTafseer: selectedTafseer ?? this.selectedTafseer,
      selectedDefaultAudio: selectedDefaultAudio ?? this.selectedDefaultAudio,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
      // Display settings
      showArabic: showArabic ?? this.showArabic,
      showTranslation: showTranslation ?? this.showTranslation,
      showReference: showReference ?? this.showReference,
      showChapter: showChapter ?? this.showChapter,
      showTashkeel: showTashkeel ?? this.showTashkeel,
      showTajweed: showTajweed ?? this.showTajweed,
      showWordByWord: showWordByWord ?? this.showWordByWord,
      wordByWordLanguage: wordByWordLanguage ?? this.wordByWordLanguage,
      showTransliteration: showTransliteration ?? this.showTransliteration,
      // Font settings
      arabicFontSize: arabicFontSize ?? this.arabicFontSize,
      translationFontSize: translationFontSize ?? this.translationFontSize,
      tafsirFontSize: tafsirFontSize ?? this.tafsirFontSize,
      selectedArabicFont: selectedArabicFont ?? this.selectedArabicFont,
      // Appearance settings
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      isVerticalViewMode: isVerticalViewMode ?? this.isVerticalViewMode,
      // Notification settings
      memorizeNotificationEnabled:
          memorizeNotificationEnabled ?? this.memorizeNotificationEnabled,
      scheduleDuasEnabled: scheduleDuasEnabled ?? this.scheduleDuasEnabled,
      dailyNotificationEnabled:
          dailyNotificationEnabled ?? this.dailyNotificationEnabled,
      notificationTime: notificationTime ?? this.notificationTime,
      prayerNotificationBarEnabled:
          prayerNotificationBarEnabled ?? this.prayerNotificationBarEnabled,
      // Audio settings
      pauseOnBackground: pauseOnBackground ?? this.pauseOnBackground,
      audioCacheSize: audioCacheSize ?? this.audioCacheSize,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    userMessage,
    // Section expansion states
    isGeneralExpanded,
    isDisplayExpanded,
    isFontExpanded,
    isAppearanceExpanded,
    isNotificationExpanded,
    isAudioExpanded,
    isAppLanguageExpanded,
    // General settings
    selectedLanguage,
    selectedHadithLanguage,
    selectedDuaLanguage,
    selectedTranslation,
    selectedTafseer,
    selectedDefaultAudio,
    keepScreenOn,
    // Display settings
    showArabic,
    showTranslation,
    showReference,
    showChapter,
    showTashkeel,
    showTajweed,
    showWordByWord,
    wordByWordLanguage,
    showTransliteration,
    // Font settings
    arabicFontSize,
    translationFontSize,
    tafsirFontSize,
    selectedArabicFont,
    // Appearance settings
    isDarkTheme,
    isVerticalViewMode,
    // Notification settings
    memorizeNotificationEnabled,
    scheduleDuasEnabled,
    dailyNotificationEnabled,
    notificationTime,
    prayerNotificationBarEnabled,
    // Audio settings
    pauseOnBackground,
    audioCacheSize,
  ];
}
