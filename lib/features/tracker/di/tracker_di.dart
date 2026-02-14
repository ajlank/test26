import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/features/tracker/data/datasources/salah_tracker_local_datasource.dart';
import 'package:one_ummah/features/tracker/data/repositories/salah_tracker_repository_impl.dart';
import 'package:one_ummah/features/tracker/domain/repositories/salah_tracker_repository.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/can_track_prayer_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_daily_tracker_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_tracker_statistics_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/toggle_prayer_completion_usecase.dart';
class TrackerDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Tracker';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<SalahTrackerLocalDataSource>(
      () => SalahTrackerLocalDataSource(
        database: locate<UserDataDatabaseService>().database,
      ),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<SalahTrackerRepository>(
      () => SalahTrackerRepositoryImpl(
        localDataSource: locate<SalahTrackerLocalDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<GetDailyTrackerUseCase>(
      () =>
          GetDailyTrackerUseCase(repository: locate<SalahTrackerRepository>()),
    );

    serviceLocator.registerLazySingleton<TogglePrayerCompletionUseCase>(
      () => TogglePrayerCompletionUseCase(
        repository: locate<SalahTrackerRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<GetTrackerStatisticsUseCase>(
      () => GetTrackerStatisticsUseCase(
        repository: locate<SalahTrackerRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<CanTrackPrayerUseCase>(
      () => CanTrackPrayerUseCase(),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    // TrackerPresenter removed - tracker page no longer exists
    // Tracker functionality is now accessed through PrayerTimePage
  }

  static Future<void> setupTracker(GetIt serviceLocator) async {
    final di = TrackerDi();
    await di.initialize(serviceLocator);
  }
}
