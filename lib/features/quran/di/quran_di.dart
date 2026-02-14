import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/database/quran_database_service.dart';
import 'package:one_ummah/features/quran/audio/data/data_sources/audio_local_data_source.dart';
import 'package:one_ummah/features/quran/audio/data/data_sources/audio_remote_data_source.dart';
import 'package:one_ummah/features/quran/audio/data/repositories/audio_repository_impl.dart';
import 'package:one_ummah/features/quran/audio/domain/repositories/audio_repository.dart';
import 'package:one_ummah/features/quran/audio/domain/services/audio_player_service.dart';
import 'package:one_ummah/features/quran/audio/domain/entities/reciter_entity.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/audio_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/reciter_downloads_presenter.dart';
import 'package:one_ummah/features/quran/audio/presentation/presenter/reciter_presenter.dart';
import 'package:one_ummah/features/quran/collection/collection_main/data/repositories/quran_collection_repository.dart';
import 'package:one_ummah/features/quran/daily_ayah/data/repositories/daily_ayah_repository.dart';
import 'package:one_ummah/features/quran/daily_ayah/presentation/presenter/daily_ayah_presenter.dart';
import 'package:one_ummah/features/quran/quran_details/data/repositories/ayah_repository.dart';
import 'package:one_ummah/features/quran/quran_details/data/repositories/copy_repository.dart';
import 'package:one_ummah/features/quran/quran_details/data/services/translation_loader_service.dart';
import 'package:one_ummah/features/quran/quran_details/presentation/presenter/copy_presenter.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/hizb_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/juz_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/page_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/last_read_repository.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/presenter/quran_home_presenter.dart';

class QuranDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Quran';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    // Audio data sources
    serviceLocator.registerLazySingleton<AudioLocalDataSource>(
      () => AudioLocalDataSource(),
    );
    serviceLocator.registerLazySingleton<AudioRemoteDataSource>(
      () => AudioRemoteDataSource(serviceLocator<Dio>()),
    );
  }

  @override
  void registerServices(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<TranslationLoaderService>(
      () => TranslationLoaderService(
        serviceLocator<LocalCacheService>(),
        serviceLocator<QuranDatabaseService>(),
      ),
    );

    // Note: TafsirDatabaseService is already registered in ServiceLocator._setupCoreServices()

    // Audio player service
    serviceLocator.registerLazySingleton<AudioPlayerService>(
      () => AudioPlayerService(),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<LastReadRepository>(
      () => LastReadRepository(serviceLocator<LocalCacheService>()),
    );
    serviceLocator.registerLazySingleton<QuranCollectionRepository>(
      () => QuranCollectionRepository(
        serviceLocator<LocalCacheService>(),
        syncService: serviceLocator<CollectionSyncService>(),
      ),
    );
    serviceLocator.registerLazySingleton<SurahRepository>(
      () => SurahRepository(),
    );
    serviceLocator.registerLazySingleton<HizbRepository>(
      () => HizbRepository(),
    );
    serviceLocator.registerLazySingleton<PageRepository>(
      () => PageRepository(),
    );
    serviceLocator.registerLazySingleton<JuzRepository>(() => JuzRepository());
    serviceLocator.registerLazySingleton<AyahRepository>(
      () => AyahRepository(
        serviceLocator<QuranDatabaseService>(),
        serviceLocator<TranslationLoaderService>(),
      ),
    );
    serviceLocator.registerLazySingleton<DailyAyahRepository>(
      () => DailyAyahRepository(),
    );
    serviceLocator.registerLazySingleton<CopyRepository>(
      () => CopyRepository(
        serviceLocator<QuranDatabaseService>(),
        serviceLocator<TranslationLoaderService>(),
      ),
    );

    // Audio repository
    serviceLocator.registerLazySingleton<AudioRepository>(
      () => AudioRepositoryImpl(
        serviceLocator<AudioLocalDataSource>(),
        serviceLocator<AudioRemoteDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {}

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<QuranHomePresenter>(
      serviceLocator,
      () => loadPresenter(QuranHomePresenter()),
    );

    registerPresenterFactory<DailyAyahPresenter>(
      serviceLocator,
      () => loadPresenter(DailyAyahPresenter()),
    );

    registerPresenterFactory<CopyPresenter>(
      serviceLocator,
      () => loadPresenter(CopyPresenter()),
    );

    // Audio presenters
    registerPresenterFactory<AudioPresenter>(
      serviceLocator,
      () => loadPresenter(
        AudioPresenter(
          serviceLocator<AudioRepository>(),
          serviceLocator<AudioPlayerService>(),
        ),
      ),
    );

    registerPresenterFactory<ReciterPresenter>(
      serviceLocator,
      () => loadPresenter(ReciterPresenter(serviceLocator<AudioRepository>())),
    );

    serviceLocator
        .registerFactoryParam<ReciterDownloadsPresenter, ReciterEntity, void>(
          (reciter, _) => loadPresenter(
            ReciterDownloadsPresenter(
              serviceLocator<AudioRepository>(),
              serviceLocator<SurahRepository>(),
              reciter: reciter,
            ),
          ),
        );
  }

  static Future<void> setupQuran(GetIt serviceLocator) async {
    final di = QuranDi();
    await di.initialize(serviceLocator);
  }
}
