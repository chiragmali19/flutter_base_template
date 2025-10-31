// Basic Flutter widget tests for the base template
//
// To run tests: flutter test

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_base_template/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Wait for the splash screen timer to complete
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify that the app loads
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('App uses Material Design 3', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(); // Trigger one frame

    final MaterialApp app = tester.widget(find.byType(MaterialApp));
    
    // Verify Material 3 is enabled
    expect(app.theme?.useMaterial3, true);
    expect(app.darkTheme?.useMaterial3, true);
    
    // Wait for timers to complete before ending test
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets('App has correct title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(); // Trigger one frame

    final MaterialApp app = tester.widget(find.byType(MaterialApp));
    
    // Verify app title
    expect(app.title, 'Flutter Base Template');
    
    // Wait for timers to complete before ending test
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });
}
