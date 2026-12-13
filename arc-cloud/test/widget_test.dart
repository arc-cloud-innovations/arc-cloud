import 'package:flutter_test/flutter_test.dart';
import 'package:arc_cloud/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ArcCloudApp());

    // Verify that the counter starts at 0.
    expect(find.text('Counter value: 0'), findsOneWidget);
    expect(find.text('Counter value: 1'), findsNothing);

    // Tap the '+' button and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that the counter has incremented.
    expect(find.text('Counter value: 1'), findsOneWidget);
  });
}