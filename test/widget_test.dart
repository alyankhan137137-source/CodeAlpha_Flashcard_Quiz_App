// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flashcard_quiz_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlashcardQuizApp());

    // Verify that our app starts with the first card.
    expect(find.text('Card 1 of 5'), findsOneWidget);
    expect(find.text('What is Flutter?'), findsOneWidget);

    // Tap the 'Next' arrow and trigger a frame.
    await tester.tap(find.byIcon(Icons.arrow_forward));
    await tester.pump();

    // Verify that it moved to the second card.
    expect(find.text('Card 2 of 5'), findsOneWidget);
    expect(find.text('What language does Flutter use?'), findsOneWidget);
  });
}
