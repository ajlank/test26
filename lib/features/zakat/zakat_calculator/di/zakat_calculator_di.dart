import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/data/datasources/nisab_data_source.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/data/repositories/nisab_repository.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_presenter.dart';

class ZakatCalculatorDi {
  static Future<void> setup(GetIt serviceLocator) async {
    serviceLocator.registerLazySingleton<NisabDataSource>(
      () => NisabDataSourceImpl(serviceLocator<Dio>()),
    );

    serviceLocator.registerLazySingleton<NisabRepository>(
      () => NisabRepositoryImpl(serviceLocator<NisabDataSource>()),
    );

    serviceLocator.registerFactory(
      () => ZakatCalculatorPresenter(serviceLocator<NisabRepository>()),
    );
  }
}
