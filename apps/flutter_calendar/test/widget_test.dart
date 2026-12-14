import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_calendar/main.dart';

void main() {
  testWidgets('Calendar app smoke test', (WidgetTester tester) async {
    // Build the app.
    await tester.pumpWidget(const CalendarApp());

    // Verify that the initial selected date text is present.
    expect(find.textContaining('Selected date:'), findsOneWidget);

    // Tap the button to open the date picker.
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();

    // Since the date picker is a platform dialog, we can't interact with it in a unit test.
    // The test simply ensures that the widget tree builds without crashing.
  });
}