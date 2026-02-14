import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/features/aamal/data/datasources/aamal_local_datasource.dart';
import 'package:one_ummah/features/aamal/data/repositories/aamal_repository_impl.dart';
import 'package:one_ummah/features/aamal/domain/repositories/aamal_repository.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/add_task_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/delete_task_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/get_daily_tasks_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/toggle_task_completion_usecase.dart';
import 'package:one_ummah/features/aamal/domain/use_cases/update_task_usecase.dart';
import 'package:one_ummah/features/aamal/checklist_home/presentation/presenter/aamal_home_presenter.dart';

class AamalDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Aamal';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AamalLocalDataSource>(
      () => AamalLocalDataSource(database: locate<UserDataDatabaseService>().database),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AamalRepository>(
      () => AamalRepositoryImpl(localDataSource: locate<AamalLocalDataSource>()),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<GetDailyTasksUseCase>(
      () => GetDailyTasksUseCase(repository: locate<AamalRepository>()),
    );
    serviceLocator.registerLazySingleton<ToggleTaskCompletionUseCase>(
      () => ToggleTaskCompletionUseCase(repository: locate<AamalRepository>()),
    );
    serviceLocator.registerLazySingleton<AddTaskUseCase>(
      () => AddTaskUseCase(repository: locate<AamalRepository>()),
    );
    serviceLocator.registerLazySingleton<UpdateTaskUseCase>(
      () => UpdateTaskUseCase(repository: locate<AamalRepository>()),
    );
    serviceLocator.registerLazySingleton<DeleteTaskUseCase>(
      () => DeleteTaskUseCase(repository: locate<AamalRepository>()),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<AamalHomePresenter>(
      serviceLocator,
      () => loadPresenter(AamalHomePresenter(
        getDailyTasksUseCase: locate<GetDailyTasksUseCase>(),
        toggleTaskCompletionUseCase: locate<ToggleTaskCompletionUseCase>(),
        addTaskUseCase: locate<AddTaskUseCase>(),
        updateTaskUseCase: locate<UpdateTaskUseCase>(),
        deleteTaskUseCase: locate<DeleteTaskUseCase>(),
      )),
    );
  }

  static Future<void> setupAamal(GetIt serviceLocator) async {
    final di = AamalDi();
    await di.initialize(serviceLocator);
  }
}
