import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/localization_helper.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/data/service/allah_names_database/allah_names_database_service.dart';
import 'package:one_ummah/data/service/download/database_download_service.dart';
import 'package:one_ummah/data/service/tafsir_database_service.dart';
import 'package:one_ummah/features/home/presentation/pages/home_page.dart';
import 'package:one_ummah/features/onboarding/presentation/presenter/onboarding_ui_state.dart';
import 'package:one_ummah/features/quran/tafsir_details/domain/entities/tafsir_source_model.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

/// Cache key for tracking if onboarding has been completed
class OnboardingCacheKeys {
  static const String isFirstTime = 'is_first_time_key';
  static const String notificationEnabled = 'notification_enabled_key';
  static const String locationEnabled = 'location_enabled_key';
}

/// Presenter for the Onboarding feature
/// Handles navigation between onboarding screens, language selection,
/// notification permissions, and database initialization
class OnBoardingPresenter extends BasePresenter<OnBoardingUiState>
    with CommonPresenterMixin<OnBoardingUiState> {
  late final LanguageService _languageService;
  late final LocalCacheService _cacheService;
  late final LocalizationHelper _localizationHelper;
  late final QuranDatabaseService _quranDatabaseService;
  late final DuaDatabaseService _duaDatabaseService;
  late final HadithDatabaseService _hadithDatabaseService;
  late final AllahNamesDatabaseService _allahNamesDatabaseService;
  late final DatabaseDownloadService _downloadService;
  late final TafsirDatabaseService _tafsirDatabaseService;

  StreamSubscription<DatabaseDownloadProgress>? _downloadSubscription;

  /// Page controller for the onboarding PageView
  final PageController pageController = PageController();

  @override
  final Obs<OnBoardingUiState> uiState = Obs<OnBoardingUiState>(
    OnBoardingUiState.initial(),
  );

  @override
  OnBoardingUiState get currentUiState => uiState.value;

  @override
  void onInit() {
    super.onInit();
    _languageService = locate<LanguageService>();
    _cacheService = locate<LocalCacheService>();
    _localizationHelper = locate<LocalizationHelper>();
    _quranDatabaseService = locate<QuranDatabaseService>();
    _duaDatabaseService = locate<DuaDatabaseService>();
    _hadithDatabaseService = locate<HadithDatabaseService>();
    _allahNamesDatabaseService = locate<AllahNamesDatabaseService>();
    _downloadService = locate<DatabaseDownloadService>();
    _tafsirDatabaseService = locate<TafsirDatabaseService>();

    _loadInitialState();
  }

  /// Load initial state from cache
  void _loadInitialState() {
    final bool isFirstTime =
        _cacheService.getData<bool>(key: OnboardingCacheKeys.isFirstTime) ??
        true;
    final bool notificationEnabled =
        _cacheService.getData<bool>(
          key: OnboardingCacheKeys.notificationEnabled,
        ) ??
        false;
    final bool locationEnabled =
        _cacheService.getData<bool>(key: OnboardingCacheKeys.locationEnabled) ??
        false;

    // Set initial language index based on current locale
    final int languageIndex = _languageService.locale.languageCode == 'bn'
        ? 1
        : 0;

    uiState.value = currentUiState.copyWith(
      isFirstTime: isFirstTime,
      isNotificationEnabled: notificationEnabled,
      isLocationEnabled: locationEnabled,
      selectedLanguageIndex: languageIndex,
    );
  }

  /// Navigate to the next page in the onboarding flow
  void goToNextPage() {
    final int nextIndex = currentUiState.currentIndex + 1;
    if (nextIndex < OnBoardingUiState.screenList.length) {
      pageController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  /// Handle tap on the next button
  /// This method handles logic for each screen before moving to next
  Future<void> onTapNextButton(BuildContext context) async {
    final int currentIndex = currentUiState.currentIndex;

    switch (currentIndex) {
      case 0:
        // Welcome screen - just move to next
        goToNextPage();
        break;
      case 1:
        // Permission screen - request notification and location permissions then move
        await requestPermissions();
        goToNextPage();
        break;
      case 2:
        // Language screen - save selection then move to loading
        _saveLanguageSelection();
        goToNextPage();
        // Start database loading after moving to loading screen
        await Future.delayed(const Duration(milliseconds: 400));
        if (!context.mounted) return;
        await setUpApplication(context);
        break;
      case 3:
        // Loading screen - go to home when complete
        await goToHomePage(context);
        break;
    }
  }

  /// Called when the page changes in the PageView
  void onScreenChanges(int screenIndex, BuildContext context) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(currentIndex: screenIndex);
    // Note: setUpApplication is called from onTapNextButton to avoid duplicate calls
  }

  // ============ Permission Methods ============

  /// Request both notification and location permissions from the user
  Future<void> requestPermissions() async {
    // Request notification permission
    final PermissionStatus notificationStatus = await Permission.notification
        .request();

    final bool isNotificationEnabled =
        notificationStatus == PermissionStatus.granted ||
        notificationStatus == PermissionStatus.limited;

    // Request location permission
    final PermissionStatus locationStatus = await Permission.locationWhenInUse
        .request();

    final bool isLocationEnabled =
        locationStatus == PermissionStatus.granted ||
        locationStatus == PermissionStatus.limited;

    uiState.value = currentUiState.copyWith(
      isNotificationEnabled: isNotificationEnabled,
      isLocationEnabled: isLocationEnabled,
    );

    // Save preferences
    await _cacheService.saveData<bool>(
      key: OnboardingCacheKeys.notificationEnabled,
      value: isNotificationEnabled,
    );
    await _cacheService.saveData<bool>(
      key: OnboardingCacheKeys.locationEnabled,
      value: isLocationEnabled,
    );
  }

  /// Request notification permission from the user
  Future<void> requestNotificationPermission() async {
    final PermissionStatus status = await Permission.notification.request();

    final bool isEnabled =
        status == PermissionStatus.granted ||
        status == PermissionStatus.limited;

    uiState.value = currentUiState.copyWith(isNotificationEnabled: isEnabled);

    // Save notification preference
    await _cacheService.saveData<bool>(
      key: OnboardingCacheKeys.notificationEnabled,
      value: isEnabled,
    );
  }

  /// Request location permission from the user
  Future<void> requestLocationPermission() async {
    final PermissionStatus status = await Permission.locationWhenInUse
        .request();

    final bool isEnabled =
        status == PermissionStatus.granted ||
        status == PermissionStatus.limited;

    uiState.value = currentUiState.copyWith(isLocationEnabled: isEnabled);

    // Save location preference
    await _cacheService.saveData<bool>(
      key: OnboardingCacheKeys.locationEnabled,
      value: isEnabled,
    );
  }

  /// Check current notification permission status
  Future<void> checkNotificationPermission() async {
    final PermissionStatus status = await Permission.notification.status;

    final bool isEnabled =
        status == PermissionStatus.granted ||
        status == PermissionStatus.limited;

    uiState.value = currentUiState.copyWith(isNotificationEnabled: isEnabled);
  }

  /// Toggle notification permission
  Future<void> toggleNotificationPermission() async {
    if (currentUiState.isNotificationEnabled) {
      // If enabled, open app settings to disable
      await openAppSettings();
    } else {
      // If disabled, request permission
      await requestNotificationPermission();
    }
  }

  // ============ Language Selection Methods ============

  /// Select language by index (0 = English, 1 = Bangla)
  void selectLanguage(int index) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(selectedLanguageIndex: index);
  }

  /// Save the selected language to cache and update the app locale
  void _saveLanguageSelection() {
    final String languageCode = currentUiState.selectedLanguageIndex == 0
        ? 'en'
        : 'bn';
    _languageService.changeLanguage(languageCode);

    // Sync hadith and dua language with app language selection
    final String contentLanguage = languageCode == 'bn' ? 'Bengali' : 'English';
    locate<SettingsPresenter>().changeHadithLanguage(contentLanguage);
    locate<SettingsPresenter>().changeDuaLanguage(contentLanguage);
  }

  // ============ Database Loading Methods ============

  /// Set up the application by downloading and initializing all databases
  /// Shows progress as each database is downloaded and initialized
  Future<void> setUpApplication(BuildContext context) async {
    if (isClosed) return;

    try {
      // Get the selected language code
      final String languageCode = currentUiState.selectedLanguageIndex == 0
          ? 'en'
          : 'bn';

      // Update progress: Starting download
      _updateProgress(0, _localizationHelper.l10n.preparingDownload);

      // Download all required databases (includes tafseer and translation)
      await _downloadDatabases(languageCode);

      if (isClosed) return;

      // Give the UI a chance to render the transition out of the download phase.
      _updateProgress(81, _localizationHelper.l10n.downloadsComplete);
      await Future<void>.delayed(Duration.zero);

      // Initialize databases after download
      _updateProgress(85, _localizationHelper.l10n.initializingQuranDb);
      await Future<void>.delayed(Duration.zero);
      await _quranDatabaseService.initialize().timeout(
        const Duration(seconds: 30),
      );

      if (isClosed) return;

      _updateProgress(88, _localizationHelper.l10n.initializingDuaDb);
      await Future<void>.delayed(Duration.zero);
      await _duaDatabaseService.initialize().timeout(
        const Duration(seconds: 60),
      );

      if (isClosed) return;

      _updateProgress(91, _localizationHelper.l10n.initializingHadithDb);
      await Future<void>.delayed(Duration.zero);
      await _hadithDatabaseService.initialize().timeout(
        const Duration(seconds: 60),
      );

      if (isClosed) return;

      _updateProgress(94, _localizationHelper.l10n.initializingAllahNames);
      await Future<void>.delayed(Duration.zero);
      await _allahNamesDatabaseService.initialize().timeout(
        const Duration(seconds: 60),
      );

      if (isClosed) return;

      // Register downloaded tafseer and translation as selected
      _updateProgress(97, _localizationHelper.l10n.settingUpTafseer);
      await Future<void>.delayed(Duration.zero);
      await _registerDownloadedTafseerAndTranslation(
        languageCode,
      ).timeout(const Duration(seconds: 15));

      if (isClosed) return;

      // Mark onboarding as complete
      await _cacheService.saveData<bool>(
        key: OnboardingCacheKeys.isFirstTime,
        value: false,
      );

      // Complete!
      _updateProgress(100, _localizationHelper.l10n.setupComplete);

      // Small delay before navigation
      await Future.delayed(const Duration(milliseconds: 500));

      if (isClosed) return;
      if (!context.mounted) return;

      // Navigate to home
      await goToHomePage(context);
    } catch (e) {
      await addUserMessage('Failed to initialize: ${e.toString()}');
      _updateProgress(currentUiState.progressValue, 'Error: ${e.toString()}');
    }
  }

  /// Register the downloaded tafseer and translation as selected
  /// This ensures the app uses the correct tafseer/translation based on language
  Future<void> _registerDownloadedTafseerAndTranslation(
    String languageCode,
  ) async {
    try {
      // Get tafseer file name for the selected language
      final String tafseerFileName = LanguageBasedDownloads.getDefaultTafseer(
        languageCode,
      );

      // Check if tafseer was downloaded successfully
      final bool tafseerExists = await _tafsirDatabaseService.tafsirExists(
        tafseerFileName,
      );

      if (tafseerExists) {
        // Add to available tafsirs list
        await _tafsirDatabaseService.addToAvailableTafsirs(tafseerFileName);

        // Create tafsir source model and save as selected
        final TafsirSourceModel tafseerSource = TafsirSourceModel(
          id: tafseerFileName,
          name: languageCode == 'bn'
              ? 'Tafsir Fathul Mazid'
              : 'Tafsir Ibn Kathir',
          authorEn: languageCode == 'bn'
              ? 'Maulana Mufti Muhammad Shafi'
              : 'Ibn Kathir',
          authorBn: languageCode == 'bn'
              ? 'মাওলানা মুফতি মুহাম্মদ শফি'
              : 'ইবনে কাসীর',
          language: languageCode == 'bn' ? 'Bengali' : 'English',
          languageCode: languageCode == 'bn' ? 'Bn' : 'En',
          sizeEn: languageCode == 'bn' ? '12.5 MB' : '12.7 MB',
          sizeBn: languageCode == 'bn' ? '১২.৫ এমবি' : '১২.৭ এমবি',
          isSelected: true,
          isVisibleInTabBar: true,
          downloadStatus: TafsirDownloadStatus.downloaded,
          downloadProgress: 100,
          downloadUrl: LanguageBasedDownloads.getTafseerUrl(tafseerFileName),
        );

        await _tafsirDatabaseService.saveSelectedTafsirSources([tafseerSource]);
      }

      // Get translation file name for the selected language
      final String translationFileName =
          LanguageBasedDownloads.getDefaultTranslation(languageCode);

      // Save the selected translation to cache
      await _cacheService.saveData<List<dynamic>>(
        key: CacheKeys.selectedTranslations,
        value: [translationFileName],
      );

      // Save as downloaded translation
      final List<dynamic>? existingDownloaded = _cacheService
          .getData<List<dynamic>>(key: CacheKeys.downloadedTranslations);
      final List<String> downloadedList = existingDownloaded != null
          ? List<String>.from(existingDownloaded)
          : <String>[];

      if (!downloadedList.contains(translationFileName)) {
        downloadedList.add(translationFileName);
        await _cacheService.saveData<List<dynamic>>(
          key: CacheKeys.downloadedTranslations,
          value: downloadedList,
        );
      }
    } catch (e) {
      // Silently fail - tafseer/translation registration is not critical for onboarding
    }
  }

  /// Download all required databases from server
  Future<void> _downloadDatabases(String languageCode) async {
    final Completer<void> completer = Completer<void>();
    String? lastErrorMessage;

    _downloadSubscription = _downloadService
        .downloadAllDatabases(languageCode: languageCode)
        .listen(
          (progress) {
            if (isClosed) {
              _downloadSubscription?.cancel();
              if (!completer.isCompleted) {
                completer.completeError('Download cancelled');
              }
              return;
            }

            // Map download progress (0-1) to UI progress (0-80%)
            final double uiProgress = progress.overallProgress * 80;
            _updateProgress(uiProgress, progress.message);

            if (progress.hasError) {
              lastErrorMessage = progress.errorMessage ?? progress.message;
            }
          },
          onError: (error) {
            if (!completer.isCompleted) {
              _downloadSubscription?.cancel();
              _downloadSubscription = null;
              completer.completeError(error);
            }
          },
          onDone: () async {
            _downloadSubscription = null;
            if (completer.isCompleted) return;

            final missingRequired = await _downloadService
                .getMissingRequiredDatabaseNames();
            if (missingRequired.isNotEmpty) {
              final String suffix = lastErrorMessage == null
                  ? ''
                  : '\nLast error: $lastErrorMessage';
              completer.completeError(
                'Required databases failed to download: ${missingRequired.join(', ')}.$suffix',
              );
              return;
            }

            final missingOptional = await _downloadService
                .getMissingDatabaseNames(languageCode: languageCode);
            if (missingOptional.isNotEmpty) {
              _updateProgress(
                currentUiState.progressValue,
                _localizationHelper.l10n.optionalDbFailed,
              );
            }

            completer.complete();
          },
        );

    return completer.future;
  }

  /// Update the progress value and message
  void _updateProgress(double value, String message) {
    if (isClosed) return;
    uiState.value = currentUiState.copyWith(
      progressValue: value,
      progressMessage: message,
    );
  }

  // ============ Navigation Methods ============

  /// Navigate to the home page, replacing the onboarding screen
  Future<void> goToHomePage(BuildContext context) async {
    if (!context.mounted) return;
    try {
      await ServiceLocator.ensureAppReady().timeout(
        const Duration(seconds: 60),
      );
    } catch (e) {
      await addUserMessage('App is still starting. Please try again.');
      return;
    }
    if (!context.mounted) return;
    // Restore status bar and navigation bar when leaving onboarding
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: SystemUiOverlay.values,
    );
    if (!context.mounted) return;
    context.navigatorPushReplacement(const HomePage());
  }

  /// Skip onboarding: select English by default and go to database loading
  Future<void> skipOnboarding(BuildContext context) async {
    // Set English as the selected language (index 0)
    uiState.value = currentUiState.copyWith(selectedLanguageIndex: 0);

    // Save English language selection
    _saveLanguageSelection();

    // Navigate to the database loading page (index 3)
    pageController.jumpToPage(OnBoardingScreen.databaseLoadingIndex);

    // Start database loading after a short delay
    await Future.delayed(const Duration(milliseconds: 400));
    if (!context.mounted) return;
    await setUpApplication(context);
  }

  @override
  void onClose() {
    _downloadSubscription?.cancel();
    _downloadService.cancelDownloads();
    pageController.dispose();
    super.onClose();
  }
}
