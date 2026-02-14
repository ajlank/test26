import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/network/fallback_http_client_adapter.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/localization_helper.dart';
import 'package:one_ummah/core/services/theme_service.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/core/services/compass_service.dart';
import 'package:one_ummah/core/services/location_service.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/core/services/widget_data_service.dart';
import 'package:one_ummah/core/services/prayer_notification_service.dart';
import 'package:one_ummah/features/prayer_time/data/datasources/location_api_data_source.dart';
import 'package:one_ummah/features/prayer_time/data/datasources/location_search_data_source.dart';
import 'package:one_ummah/core/services/notification/notification_service.dart';
import 'package:one_ummah/core/services/notification/notification_service_impl.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/data/service/allah_names_database/allah_names_database_service.dart';
import 'package:one_ummah/data/service/download/database_download_service.dart';
import 'package:one_ummah/data/service/tafsir_database_service.dart';
import 'package:one_ummah/core/services/firebase/auth_service.dart';
import 'package:one_ummah/core/services/firebase/backend_as_a_service.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/firebase/firebase_bootstrapper.dart';
import 'package:one_ummah/core/services/collection_import_export_service.dart';
import 'package:one_ummah/features/dua/dua_home/di/dua_di.dart';
import 'package:one_ummah/features/names_of_allah/di/names_of_allah_di.dart';
import 'package:one_ummah/features/hadith/hadith_home/di/hadith_di.dart';
import 'package:one_ummah/features/home/di/home_di.dart';
import 'package:one_ummah/features/masayel/di/masayel_di.dart';
import 'package:one_ummah/features/quran/di/quran_di.dart';
import 'package:one_ummah/features/quran/search/di/search_di.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';
import 'package:one_ummah/features/settings/translation_selection/di/translation_selection_di.dart';
import 'package:one_ummah/features/qiblah/di/qiblah_di.dart';
import 'package:one_ummah/features/tracker/di/tracker_di.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/di/zakat_calculator_di.dart';
import 'package:one_ummah/features/prayer_time/di/prayer_time_di.dart';
import 'package:one_ummah/features/aamal/di/aamal_di.dart';
import 'package:one_ummah/features/journal/di/journal_di.dart';
import 'package:one_ummah/features/journey/di/journey_di.dart';
// import 'package:one_ummah/features/tiktik_task/di/tiktik_task_di.dart';

final GetIt _serviceLocator = GetIt.instance;

GetIt get serviceLocator => _serviceLocator;

/// Locate a service from the service locator
T locate<T extends Object>() => _serviceLocator.get<T>();

/// Dislocate/unregister a presenter from GetX only
/// Note: Does NOT unregister from GetIt to preserve factory registrations
void dislocate<T extends BasePresenter>() {
  if (Get.isRegistered<T>()) {
    unloadPresenterManually<T>();
  }
}

class ServiceLocator {
  ServiceLocator._();

  static bool _coreSetupDone = false;
  static Future<void>? _appReadyFuture;

  static Future<void> setUp({bool startOnlyService = false}) async {
    // Setup Firebase Crashlytics (only in release mode)
    await _setUpFirebaseCrashlytics();

    // Register core services first
    await _setupCoreServices();

    if (startOnlyService) {
      return;
    }

    await ensureAppReady();
  }

  /// Completes the remaining setup required for the full app experience.
  /// Safe to call multiple times; work only runs once.
  static Future<void> ensureAppReady() {
    if (_appReadyFuture != null) return _appReadyFuture!;
    final future = _ensureAppReadyInternal();
    _appReadyFuture = future.catchError((e) {
      _appReadyFuture = null;
      throw e;
    });
    return _appReadyFuture!;
  }

  static Future<void> _ensureAppReadyInternal() async {
    await FirebaseBootstrapper.ensureInitialized();
    await _setupCoreServices();

    // Initialize UserDataDatabaseService before features that depend on it
    await _serviceLocator<UserDataDatabaseService>().initialize();

    await _setupFeatures();
  }

  /// Setup Firebase Crashlytics for error reporting
  /// Only enabled in release mode
  static Future<void> _setUpFirebaseCrashlytics() async {
    try {
      // Skip Crashlytics setup in debug mode
      if (kDebugMode) return;

      // Capture Flutter framework errors
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;

      // Capture platform-level errors (Dart exceptions)
      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(
          error,
          stack,
          fatal: true,
          printDetails: false,
        );
        return true;
      };
    } catch (e) {
      // Crashlytics setup failed silently
    }
  }

  static Future<void> _setupCoreServices() async {
    if (_coreSetupDone) return;

    // Register QuranDatabaseService as singleton (lazy initialization)
    if (!_serviceLocator.isRegistered<QuranDatabaseService>()) {
      _serviceLocator.registerLazySingleton<QuranDatabaseService>(
        () => QuranDatabaseService(),
      );
    }

    // Register DuaDatabaseService as singleton
    if (!_serviceLocator.isRegistered<DuaDatabaseService>()) {
      _serviceLocator.registerLazySingleton<DuaDatabaseService>(
        () => DuaDatabaseService(),
      );
    }

    // Register HadithDatabaseService as singleton
    if (!_serviceLocator.isRegistered<HadithDatabaseService>()) {
      _serviceLocator.registerLazySingleton<HadithDatabaseService>(
        () => HadithDatabaseService(),
      );
    }

    // Register AllahNamesDatabaseService as singleton
    if (!_serviceLocator.isRegistered<AllahNamesDatabaseService>()) {
      _serviceLocator.registerLazySingleton<AllahNamesDatabaseService>(
        () => AllahNamesDatabaseService(),
      );
    }

    // Register TafsirDatabaseService as singleton
    if (!_serviceLocator.isRegistered<TafsirDatabaseService>()) {
      _serviceLocator.registerLazySingleton<TafsirDatabaseService>(
        () => TafsirDatabaseService(
          localCacheService: locate<LocalCacheService>(),
        ),
      );
    }

    // Register ThemeService as singleton
    if (!_serviceLocator.isRegistered<ThemeService>()) {
      _serviceLocator.registerLazySingleton<ThemeService>(() => ThemeService());
    }

    // Register LocationService as singleton
    if (!_serviceLocator.isRegistered<LocationService>()) {
      _serviceLocator.registerLazySingleton<LocationService>(
        () => LocationService(),
      );
    }

    // Register CompassService as singleton
    if (!_serviceLocator.isRegistered<CompassService>()) {
      _serviceLocator.registerLazySingleton<CompassService>(
        () => CompassService(),
      );
    }

    // Register WidgetDataService as singleton (for Android home screen widget)
    if (!_serviceLocator.isRegistered<WidgetDataService>()) {
      _serviceLocator.registerLazySingleton<WidgetDataService>(
        () => WidgetDataService(),
      );
    }

    // Register PrayerNotificationService as singleton (for notification bar)
    if (!_serviceLocator.isRegistered<PrayerNotificationService>()) {
      _serviceLocator.registerLazySingleton<PrayerNotificationService>(
        () => PrayerNotificationService(),
      );
    }

    // Register Dio for network requests
    if (!_serviceLocator.isRegistered<Dio>()) {
      _serviceLocator.registerLazySingleton<Dio>(() {
        final dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(minutes: 5),
            sendTimeout: const Duration(minutes: 5),
          ),
        );

        if (!kIsWeb) {
          // Use the default networking stack first; fall back to IPv4-only on
          // network errors (some CDNs can return HTTP 400 when IPv4 is forced).
          dio.httpClientAdapter = FallbackHttpClientAdapter();
        }

        return dio;
      });
    }

    // Register LocationApiDataSource for fetching location names from coordinates
    if (!_serviceLocator.isRegistered<LocationApiDataSource>()) {
      _serviceLocator.registerLazySingleton<LocationApiDataSource>(
        () => LocationApiDataSourceImpl(locate<Dio>()),
      );
    }

    // Register LocationSearchDataSource for searching countries and cities
    if (!_serviceLocator.isRegistered<LocationSearchDataSource>()) {
      _serviceLocator.registerLazySingleton<LocationSearchDataSource>(
        () => LocationSearchDataSourceImpl(locate<Dio>()),
      );
    }

    // Register PrayerTimesService as singleton
    if (!_serviceLocator.isRegistered<PrayerTimesService>()) {
      _serviceLocator.registerLazySingleton<PrayerTimesService>(
        () => PrayerTimesService(
          locationService: locate<LocationService>(),
          localizationHelper: locate<LocalizationHelper>(),
          widgetDataService: locate<WidgetDataService>(),
          cacheService: locate<LocalCacheService>(),
          locationApiDataSource: locate<LocationApiDataSource>(),
        ),
      );
    }

    // Register DatabaseDownloadService for downloading databases from server
    if (!_serviceLocator.isRegistered<DatabaseDownloadService>()) {
      _serviceLocator.registerLazySingleton<DatabaseDownloadService>(() {
        // Use a dedicated Dio instance for large file downloads.
        //
        // The app-wide Dio uses a fallback adapter which is safe for most cases,
        // but downloads benefit from a clean Dio instance to avoid unintended
        // coupling to global interceptors/adapters.
        final dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(minutes: 5),
            sendTimeout: const Duration(minutes: 5),
          ),
        );
        return DatabaseDownloadService(dio: dio);
      });
    }

    // Register LocalCacheService as singleton
    if (!_serviceLocator.isRegistered<LocalCacheService>()) {
      _serviceLocator.registerLazySingleton<LocalCacheService>(
        () => LocalCacheService(),
      );
    }

    // Register LanguageService as singleton
    if (!_serviceLocator.isRegistered<LanguageService>()) {
      _serviceLocator.registerLazySingleton<LanguageService>(
        () => LanguageService(cacheService: locate<LocalCacheService>()),
      );
    }

    // Register LocalizationHelper as singleton
    if (!_serviceLocator.isRegistered<LocalizationHelper>()) {
      _serviceLocator.registerLazySingleton<LocalizationHelper>(
        () => LocalizationHelper(locate<LanguageService>()),
      );
    }

    // Register UserDataDatabaseService as singleton (for bookmarks, user data, etc.)
    if (!_serviceLocator.isRegistered<UserDataDatabaseService>()) {
      _serviceLocator.registerLazySingleton<UserDataDatabaseService>(
        () => UserDataDatabaseService(),
      );
    }

    // Register BackendAsAService for Firestore cloud sync
    if (!_serviceLocator.isRegistered<BackendAsAService>()) {
      _serviceLocator.registerLazySingleton<BackendAsAService>(
        () => BackendAsAService(),
      );
    }

    // Register CollectionSyncService for bidirectional sync
    if (!_serviceLocator.isRegistered<CollectionSyncService>()) {
      _serviceLocator.registerLazySingleton<CollectionSyncService>(
        () => CollectionSyncService(
          backendService: locate<BackendAsAService>(),
          cacheService: locate<LocalCacheService>(),
          userDataDatabaseService: locate<UserDataDatabaseService>(),
        ),
      );
    }

    // Register AuthService for Firebase Authentication with Google Sign In
    if (!_serviceLocator.isRegistered<AuthService>()) {
      _serviceLocator.registerLazySingleton<AuthService>(
        () => AuthService(
          backendService: locate<BackendAsAService>(),
          cacheService: locate<LocalCacheService>(),
        ),
      );
    }

    // Register CollectionImportExportService for importing/exporting collections
    if (!_serviceLocator.isRegistered<CollectionImportExportService>()) {
      _serviceLocator.registerLazySingleton<CollectionImportExportService>(
        () => CollectionImportExportService(
          cacheService: locate<LocalCacheService>(),
          userDataDatabaseService: locate<UserDataDatabaseService>(),
        ),
      );
    }

    // Register SettingsPresenter as singleton (shared across features)
    // Also register with GetX as permanent to prevent dispose/recreate cycles
    if (!_serviceLocator.isRegistered<SettingsPresenter>()) {
      final settingsPresenter = SettingsPresenter(
        cacheService: locate<LocalCacheService>(),
      );
      _serviceLocator.registerLazySingleton<SettingsPresenter>(
        () => settingsPresenter,
      );
      if (!Get.isRegistered<SettingsPresenter>()) {
        Get.put<SettingsPresenter>(settingsPresenter, permanent: true);
      }
    }

    // Register NotificationService for push notifications
    if (!_serviceLocator.isRegistered<NotificationService>()) {
      _serviceLocator.registerLazySingleton<NotificationService>(
        () => NotificationServiceImpl(
          localCacheService: locate<LocalCacheService>(),
        ),
      );
    }

    _coreSetupDone = true;
  }

  static Future<void> _setupFeatures() async {
    // Run all feature DI setups in parallel for faster startup
    await Future.wait([
      FeatureDiRegistry.setupAllFeatures(_serviceLocator),
      DuaDi.setupDua(_serviceLocator),
      HadithDi.setupHadith(_serviceLocator),
      MasayelDi.setupMasayel(_serviceLocator),
      QuranDi.setupQuran(_serviceLocator),
      SearchDi.setupSearch(_serviceLocator),
      TranslationSelectionDi.setupTranslationSelection(_serviceLocator),
      TrackerDi.setupTracker(_serviceLocator),
      PrayerTimeDi.setupPrayerTime(_serviceLocator),
      QiblahDi.setupQiblah(_serviceLocator),
      ZakatCalculatorDi.setup(_serviceLocator),
      NamesOfAllahDi.setupNamesOfAllah(_serviceLocator),
      HomeDi.setupHome(_serviceLocator),
      AamalDi.setupAamal(_serviceLocator),
      JournalDi.setupJournal(_serviceLocator),
      JourneyDi.setupJourney(_serviceLocator),
    ]);
  }

  static void registerFeature(FeatureDiBase feature) {
    FeatureDiRegistry.registerFeature(feature);
  }

  static List<String> getRegisteredFeatures() {
    return FeatureDiRegistry.getRegisteredFeatures();
  }
}
