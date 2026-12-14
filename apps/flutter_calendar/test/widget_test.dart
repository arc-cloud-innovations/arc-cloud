import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_calendar/main.dart';

void main() {
  testWidgets('App launches and shows Calendar page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Calendar'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}