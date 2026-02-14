import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/features/quran/quran_home/presentation/presenter/quran_home_presenter.dart';

class QuranHomeDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'QuranHome';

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
    registerPresenterFactory<QuranHomePresenter>(
      serviceLocator,
      () => loadPresenter(QuranHomePresenter()),
    );
  }

  static Future<void> setupQuranHome(GetIt serviceLocator) async {
    final di = QuranHomeDi();
    await di.initialize(serviceLocator);
  }
}
