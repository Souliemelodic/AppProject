import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:steply/main.dart';

void main() {
  testWidgets('adds steps from the dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const SteplyApp());

    expect(find.text('6,842'), findsOneWidget);
    expect(find.text('ADD 100 STEPS'), findsOneWidget);

    final addButton = find.text('ADD 100 STEPS');
    await tester.ensureVisible(addButton);
    await tester.tap(addButton);
    await tester.pump();

    expect(find.text('6,942'), findsOneWidget);
  });
}
