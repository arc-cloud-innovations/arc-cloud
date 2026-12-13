import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:arc_cloud_calendar/app/app.dart';

void main() {
  testWidgets('App renders bottom navigation shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ArcCloudCalendarApp()));
    expect(find.text('Calendar'), findsWidgets);
    expect(find.text('Agenda'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
