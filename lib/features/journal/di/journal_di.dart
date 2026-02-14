import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/journal/data/datasources/journal_local_datasource.dart';
import 'package:one_ummah/features/journal/data/repositories/journal_repository_impl.dart';
import 'package:one_ummah/features/journal/domain/repositories/journal_repository.dart';

class JournalDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Journal';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<JournalLocalDataSource>(
      () => JournalLocalDataSourceImpl(),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<JournalRepository>(
      () => JournalRepositoryImpl(
        localDataSource: locate<JournalLocalDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    // No use cases needed for now - repository methods are simple enough
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    // No presenters needed for now - using simple repository access
  }

  static Future<void> setupJournal(GetIt serviceLocator) async {
    final di = JournalDi();
    await di.initialize(serviceLocator);
  }
}
