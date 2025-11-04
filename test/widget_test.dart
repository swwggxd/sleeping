import 'package:flutter_test/flutter_test.dart';
import 'package:sleep_monitor/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SleepMonitorApp());

    expect(find.text('Монитор сна'), findsOneWidget);
  });
}