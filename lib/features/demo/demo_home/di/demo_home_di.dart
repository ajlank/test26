// import 'package:get_it/get_it.dart';
// import 'package:one_ummah/core/base/base_presenter.dart';
// import 'package:one_ummah/core/di/feature_di_base.dart';
// import 'package:one_ummah/features/demo/demo_home/presentation/presenter/demo_home_presenter.dart';

// class DemoHomeDi extends FeatureDiBase with FeatureDiMixin {
//   @override
//   String get featureName => 'DemoHome';

//   @override
//   Future<void> setup(GetIt serviceLocator) async {
//     await setupInOrder(serviceLocator);
//   }

//   @override
//   void registerDataSources(GetIt serviceLocator) {}

//   @override
//   void registerRepositories(GetIt serviceLocator) {}

//   @override
//   void registerUseCases(GetIt serviceLocator) {}

//   @override
//   void registerPresenters(GetIt serviceLocator) {
//     registerPresenterFactory<DemoHomePresenter>(
//       serviceLocator,
//       () => loadPresenter(DemoHomePresenter()),
//     );
//   }

//   static Future<void> setupDemoHome(GetIt serviceLocator) async {
//     final di = DemoHomeDi();
//     await di.initialize(serviceLocator);
//   }
// }
