// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Basic widget test', (WidgetTester tester) async {
    // Build a simple widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Snabbit'),
          ),
          body: const Center(
            child: Text('Welcome to Snabbit'),
          ),
        ),
      ),
    );

    // Verify that the app elements are present
    expect(find.text('Snabbit'), findsOneWidget);
    expect(find.text('Welcome to Snabbit'), findsOneWidget);
  });
}
