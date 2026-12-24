
import 'package:app2_unit_converter/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('converts Celsius to Fahrenheit', (tester) async {
    await tester.pumpWidget(const UtilityApp());
    await tester.enterText(find.byType(TextFormField), '100');
    await tester.pump();
    expect(find.text('212.00 °F'), findsOneWidget);
  });

  testWidgets('calculates CGPA after adding a course', (tester) async {
    await tester.pumpWidget(const UtilityApp());
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '3');
    await tester.tap(find.text('Add course'));
    await tester.pump();
    expect(find.text('CGPA: 5.00'), findsOneWidget);
  });
}