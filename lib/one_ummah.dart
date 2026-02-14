import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/navigation/route_observer.dart';
import 'package:one_ummah/core/services/language_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/theme_service.dart';
import 'package:one_ummah/core/theme/font_family.dart';
import 'package:one_ummah/core/utils/scroll/app_scroll_behavior.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/core/utils/system_ui_navigator_observer.dart';
import 'package:one_ummah/features/home/presentation/pages/home_page.dart';
import 'package:one_ummah/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:one_ummah/features/onboarding/presentation/presenter/onboarding_presenter.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

const List<Locale> kSupportedLocales = [Locale('en'), Locale('bn')];

class InitialApp extends StatelessWidget {
  const InitialApp({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static BuildContext? get globalContext => navigatorKey.currentContext;

  @override
  Widget build(BuildContext context) {
    // Services are already initialized by AppBootstrapper before InitialApp is shown
    final themeService = locate<ThemeService>();
    final languageService = locate<LanguageService>();
    final cacheService = locate<LocalCacheService>();

    // Check if this is the first time the user opens the app
    final isFirstTime =
        cacheService.getData<bool>(key: OnboardingCacheKeys.isFirstTime) ??
        true;

    return _AppContent(
      themeService: themeService,
      languageService: languageService,
      isFirstTime: isFirstTime,
    );
  }
}

class _AppContent extends StatelessWidget {
  const _AppContent({
    required this.themeService,
    required this.languageService,
    required this.isFirstTime,
  });

  final ThemeService themeService;
  final LanguageService languageService;
  final bool isFirstTime;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeService.themeMode,
      builder: (context, themeMode, child) {
        final brightness =
            themeMode == ThemeMode.dark ||
                (themeMode == ThemeMode.system &&
                    MediaQuery.platformBrightnessOf(context) == Brightness.dark)
            ? Brightness.dark
            : Brightness.light;
        final isDark = brightness == Brightness.dark;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: isDark
                ? AppColor.cardBgColorDark
                : AppColor.cardBgColorLight,
            statusBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
            statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
            // Always use white for system navigation bar regardless of theme
            systemNavigationBarColor: AppColor.white,
            systemNavigationBarIconBrightness: Brightness.dark,
            systemNavigationBarDividerColor: AppColor.transparent,
          ),
          child: ValueListenableBuilder<Locale>(
            valueListenable: languageService.localeNotifier,
            builder: (context, currentLocale, child) {
              // Update dynamic font based on current language
              DynamicFonts.primary = context.isBengali
                  ? FontFamily.kalpurush
                  : FontFamily.poppins;

              return GetMaterialApp(
                key: ValueKey<String>('app_${currentLocale.languageCode}'),
                navigatorKey: InitialApp.navigatorKey,
                debugShowCheckedModeBanner: false,
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context)!.oneUmmah,

                // Localization Configuration
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                navigatorObservers: [
                  SystemUiNavigatorObserver(),
                  appRouteObserver,
                ],
                supportedLocales: kSupportedLocales,
                locale: currentLocale,

                // Theme Configuration
                theme: themeService.lightTheme,
                darkTheme: themeService.darkTheme,
                // themeMode: themeMode,
                themeMode: ThemeMode.light,

                // Scroll behavior
                scrollBehavior: const AppScrollBehavior(),

                // Builder to ensure proper text scaling and direction
                builder: (context, child) {
                  return Overlay(
                    initialEntries: [
                      OverlayEntry(
                        builder: (context) => MediaQuery(
                          data: MediaQuery.of(
                            context,
                          ).copyWith(textScaler: const TextScaler.linear(1.0)),
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: GestureDetector(
                              onTap: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: child ?? const SizedBox.shrink(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },

                // Launch Onboarding or Home based on first time status
                home: isFirstTime ? const OnboardingPage() : const _HomeGate(),
              );
            },
          ),
        );
      },
    );
  }
}

class _HomeGate extends StatefulWidget {
  const _HomeGate();

  @override
  State<_HomeGate> createState() => _HomeGateState();
}

class _HomeGateState extends State<_HomeGate> {
  // Cache the future to avoid creating new futures on every rebuild
  late final Future<void> _appReadyFuture;

  @override
  void initState() {
    super.initState();
    _appReadyFuture = ServiceLocator.ensureAppReady().timeout(
      const Duration(seconds: 60),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _appReadyFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasError) {
            return Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'App is still starting. Please try again.\n\n${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          }
          return const HomePage();
        }

        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: AppColor.primaryColorLight),
          ),
        );
      },
    );
  }
}
