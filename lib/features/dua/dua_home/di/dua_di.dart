import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/dua_database/dua_database_service.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/features/dua/dua_bookmark/data/datasources/bookmark_local_data_source_impl.dart';
import 'package:one_ummah/features/dua/dua_bookmark/data/repositories/bookmark_repository_impl.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/datasources/bookmark_local_data_source.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/repositories/bookmark_repository.dart';
import 'package:one_ummah/features/dua/dua_bookmark/domain/use_cases/bookmark_usecase.dart';
import 'package:one_ummah/features/dua/dua_pin/data/datasources/dua_pin_datasource.dart';
import 'package:one_ummah/features/dua/schedule/data/datasources/schedule_datasource.dart';
import 'package:one_ummah/features/dua/schedule/data/repositories/schedule_repository_impl.dart';
import 'package:one_ummah/features/dua/schedule/data/services/schedule_notification_service_impl.dart';
import 'package:one_ummah/features/dua/schedule/domain/repositories/schedule_repository.dart';
import 'package:one_ummah/features/dua/schedule/domain/services/schedule_notification_service.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/add_dua_to_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/create_schedule_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/delete_schedule_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/get_duas_by_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/get_plans_for_dua_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/get_schedule_plans_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/remove_dua_from_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/domain/use_cases/update_schedule_plan_usecase.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_presenter.dart';
import 'package:one_ummah/features/dua/schedule/presentation/presenter/schedule_plan_details_presenter.dart';
import 'package:one_ummah/features/dua/dua_home/domain/use_cases/get_duas_by_category_usecase.dart';
import 'package:one_ummah/features/dua/dua_details/domain/use_cases/copy_dua_usecase.dart';
import 'package:one_ummah/features/dua/dua_details/domain/use_cases/share_dua_usecase.dart';
import 'package:one_ummah/features/dua/dua_bookmark/presentation/presenter/dua_bookmark_presenter.dart';
import 'package:one_ummah/features/dua/dua_home/data/datasources/dua_datasource.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_last_read_repository.dart';
import 'package:one_ummah/features/dua/dua_home/data/repositories/dua_repository.dart';
import 'package:one_ummah/features/dua/dua_home/presentation/presenter/dua_home_presenter.dart';
import 'package:one_ummah/features/dua/dua_details/presentation/presenter/dua_details_presenter.dart';
import 'package:one_ummah/features/dua/daily_dua/presentation/presenter/daily_dua_presenter.dart';
import 'package:one_ummah/features/dua/dua_sub_category/presentation/presenter/dua_sub_category_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_sub_category/presentation/presenter/ruqyah_sub_category_presenter.dart';
import 'package:one_ummah/features/dua/ruqyah_details/presentation/presenter/ruqyah_details_presenter.dart';
import 'package:one_ummah/features/settings/settings_main/presentation/presenter/settings_presenter.dart';

class DuaDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Dua';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<DuaDataSource>(
      () => DuaDataSourceImpl(),
    );

    // Register BookmarkLocalDataSource
    serviceLocator.registerLazySingleton<BookmarkLocalDataSource>(
      () => BookmarkLocalDataSourceImpl(
        locate<DuaDatabaseService>(),
        locate<UserDataDatabaseService>(),
        syncService: locate<CollectionSyncService>(),
      ),
    );

    // Register DuaPinDataSource
    serviceLocator.registerLazySingleton<DuaPinDataSource>(
      () {
        return DuaPinDataSourceImpl(
          locate<UserDataDatabaseService>().database,
          syncService: locate<CollectionSyncService>(),
        );
      },
    );

    // Register ScheduleDataSource
    serviceLocator.registerLazySingleton<ScheduleDataSource>(
      () {
        return ScheduleDataSourceImpl(
          locate<UserDataDatabaseService>().database,
          syncService: locate<CollectionSyncService>(),
        );
      },
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<DuaRepository>(
      () => DuaRepositoryImpl(locate<DuaDataSource>()),
    );

    // Register BookmarkRepository
    serviceLocator.registerLazySingleton<BookmarkRepository>(
      () => BookmarkRepositoryImpl(locate<BookmarkLocalDataSource>()),
    );

    // Register DuaLastReadRepository
    serviceLocator.registerLazySingleton<DuaLastReadRepository>(
      () => DuaLastReadRepository(locate<LocalCacheService>()),
    );

    // Register ScheduleRepository
    serviceLocator.registerLazySingleton<ScheduleRepository>(
      () => ScheduleRepositoryImpl(locate<ScheduleDataSource>()),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    // Register BookmarkUseCase
    serviceLocator.registerLazySingleton<BookmarkUseCase>(
      () => BookmarkUseCase(locate<BookmarkRepository>()),
    );

    // Register GetDuasByCategoryUseCase
    serviceLocator.registerLazySingleton<GetDuasByCategoryUseCase>(
      () => GetDuasByCategoryUseCase(locate<DuaRepository>()),
    );

    // Register CopyDuaUseCase
    serviceLocator.registerLazySingleton<CopyDuaUseCase>(
      () => const CopyDuaUseCase(),
    );

    // Register ShareDuaUseCase
    serviceLocator.registerLazySingleton<ShareDuaUseCase>(
      () => const ShareDuaUseCase(),
    );

    // Register Schedule Use Cases
    serviceLocator.registerLazySingleton<GetSchedulePlansUseCase>(
      () => GetSchedulePlansUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<CreateSchedulePlanUseCase>(
      () => CreateSchedulePlanUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<UpdateSchedulePlanUseCase>(
      () => UpdateSchedulePlanUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<DeleteSchedulePlanUseCase>(
      () => DeleteSchedulePlanUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<AddDuaToPlanUseCase>(
      () => AddDuaToPlanUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<RemoveDuaFromPlanUseCase>(
      () => RemoveDuaFromPlanUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<GetPlansForDuaUseCase>(
      () => GetPlansForDuaUseCase(locate<ScheduleRepository>()),
    );

    serviceLocator.registerLazySingleton<GetDuasByPlanUseCase>(
      () => GetDuasByPlanUseCase(locate<ScheduleRepository>()),
    );
  }

  void _registerServices(GetIt serviceLocator) {
    // Register ScheduleNotificationService
    serviceLocator.registerLazySingleton<ScheduleNotificationService>(
      () => ScheduleNotificationServiceImpl(),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    // Register services first
    _registerServices(serviceLocator);

    registerPresenterFactory<DuaHomePresenter>(
      serviceLocator,
      () => loadPresenter(
        DuaHomePresenter(
          locate<DuaRepository>(),
          locate<DuaLastReadRepository>(),
          locate<SettingsPresenter>(),
        ),
      ),
    );

    registerPresenterFactory<DuaDetailsPresenter>(
      serviceLocator,
      () => loadPresenter(
        DuaDetailsPresenter(
          locate<DuaLastReadRepository>(),
          locate<DuaRepository>(),
          locate<SettingsPresenter>(),
        ),
      ),
    );

    registerPresenterFactory<DailyDuaPresenter>(
      serviceLocator,
      () => loadPresenter(
        DailyDuaPresenter(locate<DuaRepository>(), locate<SettingsPresenter>()),
      ),
    );

    registerPresenterFactory<DuaSubCategoryPresenter>(
      serviceLocator,
      () => loadPresenter(
        DuaSubCategoryPresenter(
          locate<DuaRepository>(),
          locate<SettingsPresenter>(),
        ),
      ),
    );

    registerPresenterFactory<RuqyahSubCategoryPresenter>(
      serviceLocator,
      () => loadPresenter(
        RuqyahSubCategoryPresenter(
          locate<DuaRepository>(),
          locate<SettingsPresenter>(),
        ),
      ),
    );

    registerPresenterFactory<RuqyahDetailsPresenter>(
      serviceLocator,
      () => loadPresenter(
        RuqyahDetailsPresenter(
          locate<DuaRepository>(),
          locate<SettingsPresenter>(),
        ),
      ),
    );

    registerPresenterFactory<DuaBookmarkPresenter>(
      serviceLocator,
      () => loadPresenter(
        DuaBookmarkPresenter(
          locate<BookmarkUseCase>(),
          locate<SettingsPresenter>(),
        ),
      ),
    );

    // Register SchedulePresenter
    registerPresenterFactory<SchedulePresenter>(
      serviceLocator,
      () => loadPresenter(
        SchedulePresenter(
          locate<GetSchedulePlansUseCase>(),
          locate<CreateSchedulePlanUseCase>(),
          locate<UpdateSchedulePlanUseCase>(),
          locate<DeleteSchedulePlanUseCase>(),
          locate<AddDuaToPlanUseCase>(),
          locate<RemoveDuaFromPlanUseCase>(),
          locate<GetPlansForDuaUseCase>(),
          locate<ScheduleNotificationService>(),
        ),
      ),
    );

    // Register SchedulePlanDetailsPresenter
    registerPresenterFactory<SchedulePlanDetailsPresenter>(
      serviceLocator,
      () => loadPresenter(
        SchedulePlanDetailsPresenter(
          locate<ScheduleDataSource>(),
          locate<DuaRepository>(),
        ),
      ),
    );
  }

  static Future<void> setupDua(GetIt serviceLocator) async {
    final di = DuaDi();
    await di.initialize(serviceLocator);
  }
}
