import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/services/asset_cache_service.dart';
import 'package:one_ummah/core/services/firebase/auth_service.dart';
import 'package:one_ummah/core/services/firebase/firebase_bootstrapper.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';
import 'package:one_ummah/core/services/notification/notification_service.dart';
import 'package:one_ummah/one_ummah.dart';

class AppBootstrapper extends StatefulWidget {
  const AppBootstrapper({super.key});

  @override
  State<AppBootstrapper> createState() => _AppBootstrapperState();
}

class _AppBootstrapperState extends State<AppBootstrapper> {
  bool _coreReady = false;
  Object? _error;
  String _status = 'Initializing...';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_bootstrapCore());
    });
  }

  Future<void> _bootstrapCore() async {
    try {
      if (mounted) setState(() => _status = 'Initializing Local Cache...');
      await LocalCacheService.setUp().timeout(const Duration(seconds: 10));

      if (mounted) setState(() => _status = 'Setting up Services...');
      await ServiceLocator.setUp(
        startOnlyService: true,
      ).timeout(const Duration(seconds: 10));

      if (!mounted) return;
      setState(() => _coreReady = true);

      // Run the rest in background; do not block onboarding rendering.
      unawaited(_bootstrapBackground());
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e);
      debugPrint('Bootstrap error: $e');
    }
  }

  Future<void> _bootstrapBackground() async {
    // Firebase + push notifications are not required to render onboarding/home.
    // They are initialized here to avoid blocking the first frame.
    try {
      await FirebaseBootstrapper.ensureInitialized().timeout(
        const Duration(seconds: 20),
      );

      // Ensure the full DI graph is ready before the user lands on HomePage.
      unawaited(
        ServiceLocator.ensureAppReady().catchError((e) {
          debugPrint('Services AppReady error: $e');
        }),
      );

      // Initialize auth and notifications in parallel since they're independent
      final authService = locate<AuthService>();
      final notificationService = locate<NotificationService>();

      unawaited(
        Future.wait([
          authService.initializeFromCache(),
          notificationService.setUp().then((_) async {
            // These depend on setUp completing
            await Future.wait([
              notificationService.listenToFirebaseNotification(),
              notificationService.listenToDeviceToken(onTokenFound: (token) {}),
              notificationService.onOpenedFromNotification(),
            ]);
          }),
        ]),
      );
    } catch (e) {
      // Background initialization error - non-critical
      debugPrint('Background init error: $e');
    }

    // SVG/image precache is nice-to-have; keep it off the critical path.
    try {
      unawaited(AssetCacheService.instance.initialize());
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    if (_coreReady) return const InitialApp();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: _error == null
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/app_logo.png',
                      width: 96,
                      height: 96,
                    ),
                    const SizedBox(height: 24),
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(_status, style: const TextStyle(color: Colors.grey)),
                  ],
                )
              : Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Startup failed',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text('$_error', textAlign: TextAlign.center),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _error = null;
                            _status = 'Retrying...';
                          });
                          _bootstrapCore();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
