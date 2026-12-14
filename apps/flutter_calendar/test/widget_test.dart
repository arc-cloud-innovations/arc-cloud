import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_calendar/app.dart';

void main() {
  testWidgets('App launches and shows Calendar title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify that the AppBar title is 'Calendar' initially.
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Calendar View (placeholder)'), findsOneWidget);
  });
}