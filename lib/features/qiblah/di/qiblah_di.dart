import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/compass_service.dart';
import 'package:one_ummah/core/services/location_service.dart';
import 'package:one_ummah/features/qiblah/data/datasources/qiblah_local_datasource.dart';
import 'package:one_ummah/features/qiblah/data/repositories/qiblah_repository_impl.dart';
import 'package:one_ummah/features/qiblah/domain/repositories/qiblah_repository.dart';
import 'package:one_ummah/features/qiblah/domain/use_cases/get_qiblah_direction_usecase.dart';
import 'package:one_ummah/features/qiblah/presentation/presenter/qiblah_presenter.dart';

class QiblahDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Qiblah';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<QiblahLocalDataSource>(
      () => QiblahLocalDataSource(),
    );
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<QiblahRepository>(
      () => QiblahRepositoryImpl(
        localDataSource: locate<QiblahLocalDataSource>(),
      ),
    );
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    serviceLocator.registerLazySingleton<GetQiblahDirectionUseCase>(
      () => GetQiblahDirectionUseCase(repository: locate<QiblahRepository>()),
    );
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<QiblahPresenter>(
      serviceLocator,
      () => loadPresenter(
        QiblahPresenter(
          getQiblahDirectionUseCase: locate<GetQiblahDirectionUseCase>(),
          compassService: locate<CompassService>(),
          locationService: locate<LocationService>(),
        ),
      ),
    );
  }

  static Future<void> setupQiblah(GetIt serviceLocator) async {
    final di = QiblahDi();
    await di.initialize(serviceLocator);
  }
}
