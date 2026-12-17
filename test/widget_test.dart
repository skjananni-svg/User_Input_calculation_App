// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_variable/main.dart';

void main() {
  testWidgets('Handles empty and invalid inputs gracefully', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final textField = find.byType(TextField).first;
    final submitButton = find.byType(ElevatedButton).first;

    await tester.enterText(textField, '');
    await tester.tap(submitButton);
    await tester.pump();

    expect(tester.takeException(), isNull);

    await tester.enterText(textField, 'invalid_data_@#!');
    await tester.tap(submitButton);
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
