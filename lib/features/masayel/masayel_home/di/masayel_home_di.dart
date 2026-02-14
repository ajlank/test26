import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/features/masayel/masayel_home/presentation/presenter/masayel_home_presenter.dart';

class MasayelHomeDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'MasayelHome';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {}

  @override
  void registerRepositories(GetIt serviceLocator) {}

  @override
  void registerUseCases(GetIt serviceLocator) {}

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<MasayelHomePresenter>(
      serviceLocator,
      () => loadPresenter(MasayelHomePresenter()),
    );
  }

  static Future<void> setupMasayelHome(GetIt serviceLocator) async {
    final di = MasayelHomeDi();
    await di.initialize(serviceLocator);
  }
}
