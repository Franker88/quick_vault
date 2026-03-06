// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quick_vault/main.dart';

//import 'package:quick_vault/views/home.dart';

void main() {
  testWidgets('Check light dark mode', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsNothing);

    await tester.tap(find.byIcon(Icons.brightness_6));
    await tester.pumpAndSettle();

    expect(find.text('Light'), findsNothing);
    expect(find.text('Dark'), findsOneWidget);

    debugPrint("Find both light and dark mode text");
  });
}
