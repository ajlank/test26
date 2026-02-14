import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/services/firebase/backend_as_a_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';
import 'package:one_ummah/features/home/data/data_sources/announcement_local_data_source.dart';
import 'package:one_ummah/features/home/data/data_sources/announcement_remote_data_source.dart';
import 'package:one_ummah/features/home/data/datasources/daily_content_datasource.dart';
import 'package:one_ummah/features/home/data/repositories/announcement_repository_impl.dart';
import 'package:one_ummah/features/home/data/repositories/daily_content_repository_impl.dart';
import 'package:one_ummah/features/home/domain/repositories/announcement_repository.dart';
import 'package:one_ummah/features/home/domain/repositories/daily_content_repository.dart';
import 'package:one_ummah/features/home/domain/use_cases/get_announcement_usecase.dart';
import 'package:one_ummah/features/home/domain/use_cases/close_announcement_usecase.dart';
import 'package:one_ummah/features/home/domain/use_cases/get_daily_content_usecase.dart';
import 'package:one_ummah/features/home/domain/use_cases/get_update_info_usecase.dart';
import 'package:one_ummah/features/home/presentation/presenter/home_presenter.dart';

class HomeDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Home';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AnnouncementRemoteDataSource>(
      () => AnnouncementRemoteDataSource(),
    );
    serviceLocator.registerLazySingleton<AnnouncementLocalDataSource>(
      () => AnnouncementLocalDataSource(serviceLocator<LocalCacheService>()),
    );
    serviceLocator.registerLazySingleton<DailyContentDataSource>(
      () => DailyContentDataSourceImpl(
        serviceLocator<DuaDatabaseService>(),
        serviceLocator<HadithDatabaseService>(),
        serviceLocator<QuranDatabaseService>(),
      ),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AnnouncementRepository>(
      () => AnnouncementRepositoryImpl(
        serviceLocator<AnnouncementRemoteDataSource>(),
        serviceLocator<AnnouncementLocalDataSource>(),
      ),
    );
    serviceLocator.registerLazySingleton<DailyContentRepository>(
      () => DailyContentRepositoryImpl(
        serviceLocator<DailyContentDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<GetDailyContentUseCase>(
      () => GetDailyContentUseCase(
        serviceLocator<DailyContentRepository>(),
      ),
    );
    serviceLocator.registerLazySingleton<GetUpdateInfoUseCase>(
      () => GetUpdateInfoUseCase(
        backendService: serviceLocator<BackendAsAService>(),
      ),
    );
    serviceLocator.registerLazySingleton<GetAnnouncementUseCase>(
      () => GetAnnouncementUseCase(serviceLocator<AnnouncementRepository>()),
    );
    serviceLocator.registerLazySingleton<CloseAnnouncementUseCase>(
      () => CloseAnnouncementUseCase(serviceLocator<AnnouncementRepository>()),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<HomePresenter>(
      serviceLocator,
      () => loadPresenter(HomePresenter()),
    );
  }

  static Future<void> setupHome(GetIt serviceLocator) async {
    final di = HomeDi();
    await di.initialize(serviceLocator);
  }
}
