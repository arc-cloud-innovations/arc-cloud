import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:arc_cloud/main.dart';

void main() {
  testWidgets('App displays initial title', (WidgetTester tester) async {
    await tester.pumpWidget(const ArcCloudApp());

    // Verify that the initial title is shown.
    expect(find.text('Welcome to Arc Cloud!'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  testWidgets('Tap FAB loads new title', (WidgetTester tester) async {
    await tester.pumpWidget(const ArcCloudApp());

    // Tap the FAB to trigger fetchTitle.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump(); // start async call

    // Show loading indicator.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the simulated network delay.
    await tester.pump(const Duration(seconds: 2));

    // After loading, new title should appear.
    expect(find.text('Hello from the Arc Cloud API!'), findsOneWidget);
  });
}