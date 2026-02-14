import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/one_ummah.dart';

class LanguageService extends ChangeNotifier {
  LanguageService({required LocalCacheService cacheService})
    : _cacheService = cacheService {
    _locale = ValueNotifier<Locale>(_loadInitialLocale());
  }

  final LocalCacheService _cacheService;
  late final ValueNotifier<Locale> _locale;
  ValueNotifier<Locale> get localeNotifier => _locale;
  Locale get locale => _locale.value;

  Locale _loadInitialLocale() {
    final cachedLanguageCode = _cacheService.getData<String>(
      key: CacheKeys.appLanguageCode,
    );
    final initialLocale = cachedLanguageCode == null
        ? const Locale('en')
        : Locale(cachedLanguageCode);

    return kSupportedLocales.contains(initialLocale)
        ? initialLocale
        : const Locale('en');
  }

  void changeLocale(Locale newLocale) {
    if (kSupportedLocales.contains(newLocale) && _locale.value != newLocale) {
      _locale.value = newLocale;
      // Update GetX locale to trigger instant rebuild of all widgets
      Get.updateLocale(newLocale);
      unawaited(
        _cacheService.saveData<String>(
          key: CacheKeys.appLanguageCode,
          value: newLocale.languageCode,
        ),
      );
      notifyListeners();
    }
  }

  void changeLanguage(String languageCode) {
    final newLocale = Locale(languageCode);
    changeLocale(newLocale);
  }

  @override
  void dispose() {
    _locale.dispose();
    super.dispose();
  }
}
