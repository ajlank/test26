import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:one_ummah/app_bootstrapper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Register Firebase Messaging background handler early.
  // The handler itself must NOT depend on initialized singletons.
  // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const AppBootstrapper());
}

