import 'package:flutter_test/flutter_test.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';

class InMemoryCacheService extends LocalCacheService {
  final Map<String, Object> _store = <String, Object>{};

  @override
  Future<void> saveData<T extends Object>({
    required String key,
    required T value,
  }) async {
    _store[key] = value;
  }

  @override
  T? getData<T>({required String key}) {
    final data = _store[key];
    return data as T?;
  }
}

void main() {
  test('loads cached app language on startup', () async {
    final cacheService = InMemoryCacheService();
    await cacheService.saveData<String>(
      key: CacheKeys.appLanguageCode,
      value: 'bn',
    );

    final languageService = LanguageService(cacheService: cacheService);
    expect(languageService.locale.languageCode, 'bn');
  });

  test('persists app language changes', () async {
    final cacheService = InMemoryCacheService();
    final languageService = LanguageService(cacheService: cacheService);

    languageService.changeLanguage('bn');

    expect(cacheService.getData<String>(key: CacheKeys.appLanguageCode), 'bn');
  });
}
