import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/services/firebase/collection_sync_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/data/service/user_data_database/user_data_database_service.dart';
import 'package:one_ummah/features/hadith/hadith_collection/data/datasources/hadith_bookmark_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_collection/data/datasources/hadith_pin_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_collection/data/repositories/hadith_bookmark_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/data/repositories/hadith_pin_repository.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_bookmark_repository.dart'
    as bookmark_domain;
import 'package:one_ummah/features/hadith/hadith_collection/domain/repositories/hadith_pin_repository.dart'
    as pin_domain;
import 'package:one_ummah/features/hadith/hadith_collection/presentation/presenter/hadith_collection_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_home_presenter.dart';
import 'package:one_ummah/features/hadith/daily_hadith/presentation/presenter/daily_hadith_presenter.dart';
import 'package:one_ummah/features/hadith/daily_hadith/data/repositories/daily_hadith_repository.dart';
import 'package:one_ummah/features/hadith/daily_hadith/domain/repositories/daily_hadith_repository.dart'
    as daily_domain;
import 'package:one_ummah/features/hadith/daily_hadith/domain/use_cases/get_daily_hadith_use_case.dart';
import 'package:one_ummah/features/hadith/daily_hadith/domain/use_cases/get_daily_hadith_navigation_data_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/data/datasources/hadith_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_home/data/datasources/search_history_datasource.dart';
import 'package:one_ummah/features/hadith/hadith_home/data/repositories/hadith_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/data/repositories/hadith_last_read_repository.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_repository.dart'
    as hadith_domain;
import 'package:one_ummah/features/hadith/hadith_home/domain/repositories/hadith_last_read_repository.dart'
    as last_read_domain;
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_all_hadith_books_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_random_hadith_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/search_hadiths_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_hadiths_by_chapter_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_last_read_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/save_last_read_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_home/domain/use_cases/get_search_suggestions_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_chapters_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_sections_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_catalog/presentation/presenter/hadith_list_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_details/presentation/presenter/hadith_details_presenter.dart';
import 'package:one_ummah/features/hadith/hadith_home/presentation/presenter/hadith_search_results_presenter.dart';
import 'package:one_ummah/features/hadith/shared/services/hadith_language_service.dart';
import 'package:one_ummah/shared/components/dialogs/jump_to_hadith/jump_to_hadith_presenter.dart';

import 'package:one_ummah/data/service/hadith_database/hadith_download_service.dart';
import 'package:one_ummah/data/service/hadith_database/hadith_database_service.dart';

// Bookmark Use Cases
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/get_bookmark_folders_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/create_bookmark_folder_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/update_bookmark_folder_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/delete_bookmark_folder_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/get_bookmarks_for_hadith_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/save_bookmarks_for_hadith_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/bookmarks/sort_bookmark_folders_use_case.dart';

// Pin Use Cases
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/get_pin_folders_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/create_pin_folder_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/update_pin_folder_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/delete_pin_folder_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/get_pins_for_hadith_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/save_pins_for_hadith_use_case.dart';
import 'package:one_ummah/features/hadith/hadith_collection/domain/use_cases/pins/sort_pin_folders_use_case.dart';

class HadithDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Hadith';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    // Register HadithLanguageService first as it's used by other components
    serviceLocator.registerLazySingleton<HadithLanguageService>(
      () => HadithLanguageService(),
    );

    serviceLocator.registerLazySingleton<HadithDownloadService>(
      () => HadithDownloadService(),
    );

    serviceLocator.registerLazySingleton<HadithDataSource>(
      () => HadithDataSourceImpl(serviceLocator<HadithDatabaseService>()),
    );

    serviceLocator.registerLazySingleton<HadithBookmarkDataSource>(
      () => HadithBookmarkDataSourceImpl(
        serviceLocator<UserDataDatabaseService>().database,
        syncService: serviceLocator<CollectionSyncService>(),
      ),
    );

    serviceLocator.registerLazySingleton<HadithPinDataSource>(
      () => HadithPinDataSourceImpl(
        serviceLocator<UserDataDatabaseService>().database,
        syncService: serviceLocator<CollectionSyncService>(),
      ),
    );

    serviceLocator.registerLazySingleton<SearchHistoryDataSource>(
      () => SearchHistoryDataSourceImpl(serviceLocator<LocalCacheService>()),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<hadith_domain.HadithRepository>(
      () => HadithRepositoryImpl(serviceLocator<HadithDataSource>()),
    );

    serviceLocator.registerLazySingleton<daily_domain.DailyHadithRepository>(
      () => DailyHadithRepositoryImpl(),
    );

    serviceLocator
        .registerLazySingleton<last_read_domain.HadithLastReadRepository>(
          () =>
              HadithLastReadRepositoryImpl(serviceLocator<LocalCacheService>()),
        );

    serviceLocator
        .registerLazySingleton<bookmark_domain.HadithBookmarkRepository>(
          () => HadithBookmarkRepositoryImpl(
            serviceLocator<HadithBookmarkDataSource>(),
          ),
        );

    serviceLocator.registerLazySingleton<pin_domain.HadithPinRepository>(
      () => HadithPinRepositoryImpl(serviceLocator<HadithPinDataSource>()),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    // Daily Hadith Use Cases
    serviceLocator.registerLazySingleton<GetDailyHadithUseCase>(
      () => GetDailyHadithUseCase(
        repository: serviceLocator<daily_domain.DailyHadithRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<GetDailyHadithNavigationDataUseCase>(
      () => GetDailyHadithNavigationDataUseCase(
        repository: serviceLocator<daily_domain.DailyHadithRepository>(),
      ),
    );

    // Hadith Home Use Cases
    serviceLocator.registerLazySingleton<GetAllHadithBooksUseCase>(
      () => GetAllHadithBooksUseCase(
        serviceLocator<hadith_domain.HadithRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<GetRandomHadithUseCase>(
      () => GetRandomHadithUseCase(
        serviceLocator<hadith_domain.HadithRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<SearchHadithsUseCase>(
      () => SearchHadithsUseCase(
        serviceLocator<hadith_domain.HadithRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<GetHadithsByChapterUseCase>(
      () => GetHadithsByChapterUseCase(
        serviceLocator<hadith_domain.HadithRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<GetLastReadUseCase>(
      () => GetLastReadUseCase(
        serviceLocator<last_read_domain.HadithLastReadRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<SaveLastReadUseCase>(
      () => SaveLastReadUseCase(
        serviceLocator<last_read_domain.HadithLastReadRepository>(),
      ),
    );

    serviceLocator.registerLazySingleton<GetSearchSuggestionsUseCase>(
      () => GetSearchSuggestionsUseCase(
        serviceLocator<SearchHistoryDataSource>(),
      ),
    );

    // Hadith Collection - Bookmark Use Cases
    final bookmarkRepository =
        serviceLocator<bookmark_domain.HadithBookmarkRepository>();

    serviceLocator.registerLazySingleton<GetBookmarkFoldersUseCase>(
      () => GetBookmarkFoldersUseCase(bookmarkRepository),
    );

    serviceLocator.registerLazySingleton<CreateBookmarkFolderUseCase>(
      () => CreateBookmarkFolderUseCase(bookmarkRepository),
    );

    serviceLocator.registerLazySingleton<UpdateBookmarkFolderUseCase>(
      () => UpdateBookmarkFolderUseCase(bookmarkRepository),
    );

    serviceLocator.registerLazySingleton<DeleteBookmarkFolderUseCase>(
      () => DeleteBookmarkFolderUseCase(bookmarkRepository),
    );

    serviceLocator.registerLazySingleton<GetBookmarksForHadithUseCase>(
      () => GetBookmarksForHadithUseCase(bookmarkRepository),
    );

    serviceLocator.registerLazySingleton<SaveBookmarksForHadithUseCase>(
      () => SaveBookmarksForHadithUseCase(bookmarkRepository),
    );

    serviceLocator.registerLazySingleton<SortBookmarkFoldersUseCase>(
      () => SortBookmarkFoldersUseCase(),
    );

    // Hadith Collection - Pin Use Cases
    final pinRepository = serviceLocator<pin_domain.HadithPinRepository>();

    serviceLocator.registerLazySingleton<GetPinFoldersUseCase>(
      () => GetPinFoldersUseCase(pinRepository),
    );

    serviceLocator.registerLazySingleton<CreatePinFolderUseCase>(
      () => CreatePinFolderUseCase(pinRepository),
    );

    serviceLocator.registerLazySingleton<UpdatePinFolderUseCase>(
      () => UpdatePinFolderUseCase(pinRepository),
    );

    serviceLocator.registerLazySingleton<DeletePinFolderUseCase>(
      () => DeletePinFolderUseCase(pinRepository),
    );

    serviceLocator.registerLazySingleton<GetPinsForHadithUseCase>(
      () => GetPinsForHadithUseCase(pinRepository),
    );

    serviceLocator.registerLazySingleton<SavePinsForHadithUseCase>(
      () => SavePinsForHadithUseCase(pinRepository),
    );

    serviceLocator.registerLazySingleton<SortPinFoldersUseCase>(
      () => SortPinFoldersUseCase(),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<HadithHomePresenter>(
      serviceLocator,
      () => loadPresenter(HadithHomePresenter()),
    );

    registerPresenterFactory<DailyHadithPresenter>(
      serviceLocator,
      () => loadPresenter(DailyHadithPresenter()),
    );

    registerPresenterFactory<HadithCollectionPresenter>(
      serviceLocator,
      () => loadPresenter(HadithCollectionPresenter()),
    );

    registerPresenterFactory<HadithChaptersPresenter>(
      serviceLocator,
      () => loadPresenter(HadithChaptersPresenter()),
    );

    registerPresenterFactory<HadithSectionsPresenter>(
      serviceLocator,
      () => loadPresenter(HadithSectionsPresenter()),
    );

    registerPresenterFactory<HadithListPresenter>(
      serviceLocator,
      () => loadPresenter(HadithListPresenter()),
    );

    registerPresenterFactory<HadithDetailsPresenter>(
      serviceLocator,
      () => loadPresenter(HadithDetailsPresenter()),
    );

    registerPresenterFactory<JumpToHadithPresenter>(
      serviceLocator,
      () => loadPresenter(JumpToHadithPresenter()),
    );

    registerPresenterFactory<HadithSearchResultsPresenter>(
      serviceLocator,
      () => loadPresenter(HadithSearchResultsPresenter()),
    );
  }

  static Future<void> setupHadith(GetIt serviceLocator) async {
    final di = HadithDi();
    await di.initialize(serviceLocator);
  }
}
