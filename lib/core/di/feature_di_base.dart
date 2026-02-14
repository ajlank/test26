import 'package:get_it/get_it.dart';

/// Base class for feature dependency injection modules
abstract class FeatureDiBase {
  /// Feature name for identification
  String get featureName;

  /// Setup feature dependencies
  Future<void> setup(GetIt serviceLocator);

  /// Initialize feature with error handling
  Future<void> initialize(GetIt serviceLocator) async {
    try {
      await setup(serviceLocator);
    } catch (e) {
      // Silently catch errors to prevent app crash during DI setup
      // Individual features can handle their own error logging if needed
    }
  }

  /// Register data sources for this feature
  void registerDataSources(GetIt serviceLocator) {}

  /// Register repositories for this feature
  void registerRepositories(GetIt serviceLocator) {}

  /// Register services for this feature
  void registerServices(GetIt serviceLocator) {}

  /// Register use cases for this feature
  void registerUseCases(GetIt serviceLocator) {}

  /// Register presenters for this feature
  void registerPresenters(GetIt serviceLocator) {}

  /// Register routes for this feature
  void registerRoutes() {}

  /// Setup dependencies in proper order
  Future<void> setupInOrder(GetIt serviceLocator) async {
    registerDataSources(serviceLocator);
    registerServices(serviceLocator);
    registerRepositories(serviceLocator);
    registerUseCases(serviceLocator);
    registerPresenters(serviceLocator);
    registerRoutes();
  }
}

/// Mixin providing helper methods for feature DI registration
mixin FeatureDiMixin {
  /// Register a data source as lazy singleton
  void registerDataSourceLazy<
    TInterface extends Object,
    TImplementation extends TInterface
  >(GetIt serviceLocator, TImplementation Function() factory) {
    serviceLocator.registerLazySingleton<TInterface>(factory);
  }

  /// Register a repository as lazy singleton
  void registerRepositoryLazy<
    TInterface extends Object,
    TImplementation extends TInterface
  >(GetIt serviceLocator, TImplementation Function() factory) {
    serviceLocator.registerLazySingleton<TInterface>(factory);
  }

  /// Register a service as lazy singleton
  void registerServiceLazy<
    TInterface extends Object,
    TImplementation extends TInterface
  >(GetIt serviceLocator, TImplementation Function() factory) {
    serviceLocator.registerLazySingleton<TInterface>(factory);
  }

  /// Register a use case as lazy singleton
  void registerUseCaseLazy<T extends Object>(
    GetIt serviceLocator,
    T Function() factory,
  ) {
    serviceLocator.registerLazySingleton<T>(factory);
  }

  /// Register a presenter as factory (new instance each time)
  void registerPresenterFactory<T extends Object>(
    GetIt serviceLocator,
    T Function() factory,
  ) {
    serviceLocator.registerFactory<T>(factory);
  }

  /// Register a presenter as lazy singleton
  void registerPresenterLazy<T extends Object>(
    GetIt serviceLocator,
    T Function() factory,
  ) {
    serviceLocator.registerLazySingleton<T>(factory);
  }
}

/// Registry for managing feature DI modules
class FeatureDiRegistry {
  static final List<FeatureDiBase> _features = [];

  /// Register a feature DI module
  static void registerFeature(FeatureDiBase feature) {
    if (!_features.any((f) => f.featureName == feature.featureName)) {
      _features.add(feature);
    }
  }

  /// Setup all registered features in parallel
  static Future<void> setupAllFeatures(GetIt serviceLocator) async {
    await Future.wait(
      _features.map((feature) => feature.initialize(serviceLocator)),
    );
  }

  /// Get list of registered feature names
  static List<String> getRegisteredFeatures() {
    return _features.map((f) => f.featureName).toList();
  }

  /// Clear all registered features (useful for testing)
  static void clear() {
    _features.clear();
  }
}
