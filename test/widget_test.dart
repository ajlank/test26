// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:one_ummah/one_ummah.dart';
import 'package:one_ummah/core/di/service_locator.dart';

void main() {
  setUpAll(() async {
    // Setup only core services for a lightweight smoke test.
    await ServiceLocator.setUp(startOnlyService: true);
  });

  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame (shows loading splash initially).
    await tester.pumpWidget(const InitialApp());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Dispose the app, then flush the init timer to avoid pending timers.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 200));
  });
}
