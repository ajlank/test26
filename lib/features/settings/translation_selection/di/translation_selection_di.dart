import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/local/translation_local_data_source.dart';
import 'package:one_ummah/features/settings/translation_selection/data/datasources/remote/translation_remote_data_source.dart';
import 'package:one_ummah/features/settings/translation_selection/data/repositories/translation_repository_impl.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/repositories/translation_repository.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/download_translation_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/get_all_translations_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/get_selected_translations_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/select_translation_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/domain/use_cases/unselect_translation_use_case.dart';
import 'package:one_ummah/features/settings/translation_selection/presentation/presenter/translation_selection_presenter.dart';

class TranslationSelectionDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'TranslationSelection';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<TranslationLocalDataSource>(
      () => TranslationLocalDataSourceImpl(serviceLocator<LocalCacheService>()),
    );

    serviceLocator.registerLazySingleton<TranslationRemoteDataSource>(
      () => TranslationRemoteDataSourceImpl(serviceLocator<Dio>()),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<TranslationRepository>(
      () => TranslationRepositoryImpl(
        localDataSource: serviceLocator<TranslationLocalDataSource>(),
        remoteDataSource: serviceLocator<TranslationRemoteDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    final repository = serviceLocator<TranslationRepository>();

    serviceLocator.registerLazySingleton<GetAllTranslationsUseCase>(
      () => GetAllTranslationsUseCase(repository),
    );

    serviceLocator.registerLazySingleton<GetSelectedTranslationsUseCase>(
      () => GetSelectedTranslationsUseCase(repository),
    );

    serviceLocator.registerLazySingleton<SelectTranslationUseCase>(
      () => SelectTranslationUseCase(repository),
    );

    serviceLocator.registerLazySingleton<UnselectTranslationUseCase>(
      () => UnselectTranslationUseCase(repository),
    );

    serviceLocator.registerLazySingleton<DownloadTranslationUseCase>(
      () => DownloadTranslationUseCase(repository),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<TranslationSelectionPresenter>(
      serviceLocator,
      () => loadPresenter(
        TranslationSelectionPresenter(
          getAllTranslationsUseCase:
              serviceLocator<GetAllTranslationsUseCase>(),
          getSelectedTranslationsUseCase:
              serviceLocator<GetSelectedTranslationsUseCase>(),
          selectTranslationUseCase: serviceLocator<SelectTranslationUseCase>(),
          unselectTranslationUseCase:
              serviceLocator<UnselectTranslationUseCase>(),
          downloadTranslationUseCase:
              serviceLocator<DownloadTranslationUseCase>(),
          repository: serviceLocator<TranslationRepository>(),
        ),
      ),
    );
  }

  static Future<void> setupTranslationSelection(GetIt serviceLocator) async {
    final di = TranslationSelectionDi();
    await di.initialize(serviceLocator);
  }
}
