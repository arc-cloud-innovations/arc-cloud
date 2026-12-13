import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:arc_cloud/main.dart';

void main() {
  testWidgets('App loads and displays home view', (WidgetTester tester) async {
    await tester.pumpWidget(const ArcCloudApp());

    // Verify that the app bar title is present.
    expect(find.text('Arc Cloud Home'), findsOneWidget);

    // Verify the initial counter value is 0.
    expect(find.text('0'), findsOneWidget);

    // Tap the increment button and verify the counter updates.
    await tester.tap(find.text('Increment'));
    await tester.pump(); // Rebuild after state change.

    expect(find.text('1'), findsOneWidget);
  });
}