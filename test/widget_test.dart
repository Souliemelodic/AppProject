import 'package:flutter_test/flutter_test.dart';

import 'package:steply/main.dart';

void main() {
  testWidgets('shows the sensor-backed step dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const SteplyApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('STEPS'), findsOneWidget);
    expect(find.text('Daily goal'), findsOneWidget);
  });
}
