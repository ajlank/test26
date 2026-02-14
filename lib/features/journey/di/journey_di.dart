import 'package:get_it/get_it.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/di/feature_di_base.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/features/journey/presentation/presenter/journey_presenter.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_daily_tracker_usecase.dart';
import 'package:one_ummah/features/tracker/domain/use_cases/get_tracker_statistics_usecase.dart';

class JourneyDi extends FeatureDiBase with FeatureDiMixin {
  @override
  String get featureName => 'Journey';

  @override
  Future<void> setup(GetIt serviceLocator) async {
    await setupInOrder(serviceLocator);
  }

  @override
  void registerDataSources(GetIt serviceLocator) {
    // Journey uses tracker data sources - no additional data sources needed
  }

  @override
  void registerRepositories(GetIt serviceLocator) {
    // Journey uses tracker repositories - no additional repositories needed
  }

  @override
  void registerUseCases(GetIt serviceLocator) {
    // Journey uses tracker use cases - no additional use cases needed
  }

  @override
  void registerPresenters(GetIt serviceLocator) {
    registerPresenterFactory<JourneyPresenter>(
      serviceLocator,
      () => loadPresenter(
        JourneyPresenter(
          getDailyTrackerUseCase: locate<GetDailyTrackerUseCase>(),
          getTrackerStatisticsUseCase: locate<GetTrackerStatisticsUseCase>(),
        ),
      ),
    );
  }

  static Future<void> setupJourney(GetIt serviceLocator) async {
    final di = JourneyDi();
    await di.initialize(serviceLocator);
  }
}
