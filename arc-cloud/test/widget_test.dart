import 'package:flutter_test/flutter_test.dart';
import 'package:arc_cloud_counter/main.dart';

void main() {
  testWidgets('Counter increments and decrements correctly', (WidgetTester tester) async {
    // Build the app.
    await tester.pumpWidget(const ArcCloudCounterApp());

    // Verify initial counter value is 0.
    expect(find.text('Counter value: 0'), findsOneWidget);

    // Tap the increment button.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify counter is now 1.
    expect(find.text('Counter value: 1'), findsOneWidget);

    // Tap the decrement button.
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    // Verify counter returns to 0.
    expect(find.text('Counter value: 0'), findsOneWidget);
  });
}