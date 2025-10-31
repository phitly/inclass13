// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:inclass13/main.dart';

void main() {
  testWidgets('Signup Adventure App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SignupAdventureApp());

    // Verify that we have the welcome screen with adventure text.
    expect(find.text('Welcome to Signup Adventure!'), findsOneWidget);
    expect(find.text('Start Your Adventure'), findsOneWidget);

    // Test navigation to signup screen
    await tester.tap(find.text('Start Your Adventure'));
    await tester.pumpAndSettle();

    // Verify we're on the signup screen
    expect(find.text('Join the Adventure'), findsOneWidget);
  });
}
