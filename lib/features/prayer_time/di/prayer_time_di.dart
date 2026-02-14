import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/prayer_times_service.dart';
import 'package:one_ummah/features/prayer_time/data/services/prayer_alarm_scheduler_service.dart';
import 'package:one_ummah/features/prayer_time/data/services/prayer_alarm_storage_service.dart';
import 'package:one_ummah/features/prayer_time/presentation/presenter/prayer_time_presenter.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_daily_tracker_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_tracker_statistics_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/toggle_prayer_completion_usecase.dart';

class PrayerTimeDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'PrayerTime';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    // Register PrayerAlarmStorageService
    if (!serviceLocator.isRegistered<PrayerAlarmStorageService>()) {
      serviceLocator.registerLazySingleton<PrayerAlarmStorageService>(
        () => PrayerAlarmStorageService(
          cacheService: locate<LocalCacheService>(),
        ),
      );
    }

    // Register PrayerAlarmSchedulerService
    if (!serviceLocator.isRegistered<PrayerAlarmSchedulerService>()) {
      serviceLocator.registerLazySingleton<PrayerAlarmSchedulerService>(
        () => PrayerAlarmSchedulerService(
          storageService: locate<PrayerAlarmStorageService>(),
        ),
      );
    }
  }

  @override
  void registerRepositories(GetIt serviceLocator) {}

  @override
  void registerUseCases(GetIt serviceLocator) {}

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<PrayerTimePresenter>(
      serviceLocator,
      () => loadPresenter(
        PrayerTimePresenter(
          prayerTimesService: locate<PrayerTimesService>(),
          getDailyTrackerUseCase: locate<GetDailyTrackerUseCase>(),
          togglePrayerCompletionUseCase:
              locate<TogglePrayerCompletionUseCase>(),
          getTrackerStatisticsUseCase: locate<GetTrackerStatisticsUseCase>(),
          alarmStorageService: locate<PrayerAlarmStorageService>(),
          alarmSchedulerService: locate<PrayerAlarmSchedulerService>(),
        ),
      ),
    );
  }

  static Future<void> setupPrayerTime(GetIt serviceLocator) async {
    final PrayerTimeDi di = PrayerTimeDi();
    await di.initialize(serviceLocator);
  }
}
