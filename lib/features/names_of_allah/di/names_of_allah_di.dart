import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/names_of_allah/data/datasources/allah_name_datasource.dart';
import 'package:one_ummah/features/names_of_allah/data/repositories/allah_name_repository_impl.dart';
import 'package:one_ummah/features/names_of_allah/domain/repositories/allah_name_repository.dart';
import 'package:one_ummah/features/names_of_allah/presentation/presenter/names_of_allah_presenter.dart';

class NamesOfAllahDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'NamesOfAllah';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AllahNameDataSource>(
      () => AllahNameDataSourceImpl(),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<AllahNameRepository>(
      () => AllahNameRepositoryImpl(locate<AllahNameDataSource>()),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<NamesOfAllahPresenter>(
      serviceLocator,
      () => loadPresenter(NamesOfAllahPresenter(locate<AllahNameRepository>())),
    );
  }

  static Future<void> setupNamesOfAllah(GetIt serviceLocator) async {
    final di = NamesOfAllahDi();
    await di.initialize(serviceLocator);
  }
}
