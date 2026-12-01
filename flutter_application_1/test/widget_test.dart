import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/authentication/enter_otp.dart';

void main() {
  testWidgets('OTP screen offers retry when the first email fails', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => verifyMailbox(context, 'owner@example.com'),
              child: const Text('Start verification'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Start verification'));
    await tester.pumpAndSettle();
    expect(find.byType(EnterOtp), findsOneWidget);
    expect(find.text('Retry sending code'), findsOneWidget);
    expect(
      find.textContaining('Email verification settings are missing'),
      findsOneWidget,
    );
  });

  testWidgets('Signed-out launch opens login without dashboard bypass', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Continue to Dashboard (Demo)'), findsNothing);
    await tester.tap(find.text('Login'));
    await tester.pump();
    expect(find.text('Enter your email or username'), findsOneWidget);
  });

  testWidgets('OTP verification rejects an incomplete code locally', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: EnterOtp(email: 'owner@example.com')),
    );
    await tester.enterText(find.byType(TextFormField), '12');
    await tester.tap(find.text('Verify'));
    await tester.pump();
    expect(find.text('OTP must be 6 or 8 digits'), findsOneWidget);
    final field = tester.widget<TextFormField>(find.byType(TextFormField));
    expect(field.validator!('012345'), isNull);
    expect(field.validator!('01234567'), isNull);
    expect(field.validator!('1234567A'), 'OTP must contain only numbers');
  });
}
