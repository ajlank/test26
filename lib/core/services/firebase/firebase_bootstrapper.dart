import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:one_ummah/firebase_options.dart';

class FirebaseBootstrapper {
  FirebaseBootstrapper._();

  static Future<void>? _initFuture;

  static Future<void> ensureInitialized() {
    if (_initFuture != null) return _initFuture!;
    _initFuture = _ensureInitializedInternal().catchError((e) {
      _initFuture = null;
      throw e;
    });
    return _initFuture!;
  }

  static Future<void> _ensureInitializedInternal() async {
    if (Firebase.apps.isNotEmpty) return;
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
}
