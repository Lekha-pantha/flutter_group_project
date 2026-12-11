import 'package:flutter_test/flutter_test.dart';

import 'package:basket/main.dart';
import 'package:basket/core/validators.dart';

void main() {
  testWidgets('Login page shows and validates empty fields',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PoshakApp());

    // Login page is visible
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);

    // Tap "Sign in" with empty fields
    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await tester.pump();

    // Validation errors appear
    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('Can open the registration page from login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PoshakApp());

    await tester.ensureVisible(find.text('Create account'));
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('Confirm password'), findsOneWidget);
  });

  group('Validators', () {
    test('email', () {
      expect(Validators.email('abc@gmail.com'), isNull);
      expect(Validators.email('abc'), isNotNull);
      expect(Validators.email(''), isNotNull);
    });

    test('Nepali phone number', () {
      expect(Validators.phone('9812345678'), isNull);
      expect(Validators.phone('9712345678'), isNull);
      expect(Validators.phone('1234567890'), isNotNull);
      expect(Validators.phone('98123'), isNotNull);
    });

    test('password', () {
      expect(Validators.password('Abcdef12'), isNull);
      expect(Validators.password('short'), isNotNull);
    });
  });
}