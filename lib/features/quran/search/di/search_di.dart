import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/quran/quran_home/data/repositories/surah_repository.dart';
import 'package:one_ummah/features/quran/search/data/data_sources/search_local_data_source.dart';
import 'package:one_ummah/features/quran/search/data/repositories/search_repository_impl.dart';
import 'package:one_ummah/features/quran/search/data/services/search_cache_service.dart';
import 'package:one_ummah/features/quran/search/domain/repositories/search_repository.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/build_search_condition_use_case.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/highlight_search_text_use_case.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/search_ayahs_use_case.dart';
import 'package:one_ummah/features/quran/search/domain/usecases/validate_search_query_use_case.dart';
import 'package:one_ummah/features/quran/search/presentation/presenter/quran_search_presenter.dart';

/// Dependency injection setup for the Quran Search feature.
///
/// This class follows the established DI pattern in the codebase,
/// registering all search-related dependencies in the proper order:
/// 1. Data Sources
/// 2. Services
/// 3. Repositories
/// 4. Use Cases
/// 5. Presenters
class SearchDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'QuranSearch';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    // Register SearchLocalDataSource
    registerDataSourceLazy<SearchLocalDataSource, SearchLocalDataSource>(
      serviceLocator,
      () => SearchLocalDataSource(locate()),
    );
  }

  @override
  void registerServices(GetIt serviceLocator) {
    // Register SearchCacheService
    registerServiceLazy<SearchCacheService, SearchCacheService>(
      serviceLocator,
      () => SearchCacheService(),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    // Register SearchRepository implementation
    registerRepositoryLazy<SearchRepository, SearchRepositoryImpl>(
      serviceLocator,
      () => SearchRepositoryImpl(
        locate<SearchLocalDataSource>(),
        locate<SearchCacheService>(),
        locate<BuildSearchConditionUseCase>(),
        locate<SurahRepository>(),
        locate(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    // Register use cases
    registerUseCaseLazy<ValidateSearchQueryUseCase>(
      serviceLocator,
      () => ValidateSearchQueryUseCase(),
    );

    registerUseCaseLazy<BuildSearchConditionUseCase>(
      serviceLocator,
      () => BuildSearchConditionUseCase(),
    );

    registerUseCaseLazy<HighlightSearchTextUseCase>(
      serviceLocator,
      () => HighlightSearchTextUseCase(),
    );

    registerUseCaseLazy<SearchAyahsUseCase>(
      serviceLocator,
      () => SearchAyahsUseCase(locate<SearchRepository>()),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    // Register QuranSearchPresenter as lazy singleton (shared state across search flow)
    // This ensures search state is preserved when navigating from SearchTopSheet to SearchResultPage
    registerPresenterLazy<QuranSearchPresenter>(
      serviceLocator,
      () => loadPresenter(QuranSearchPresenter()),
    );
  }

  /// Static helper to setup the search feature DI
  static Future<void> setupSearch(GetIt serviceLocator) async {
    final di = SearchDi();
    await di.initialize(serviceLocator);
  }
}
