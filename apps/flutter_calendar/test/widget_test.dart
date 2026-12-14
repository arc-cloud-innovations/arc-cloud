import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_calendar/app.dart';
import 'package:flutter_calendar/main.dart';

void main() {
  testWidgets('App launches and shows Calendar title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify that the Calendar page is displayed.
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}