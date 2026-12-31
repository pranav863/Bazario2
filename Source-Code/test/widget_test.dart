import 'package:bazario/app.dart';
import 'package:flutter/material.dart' show TextFormField;
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BazarioApp flows through splash, onboarding, login, and main',
      (tester) async {
    await tester.pumpWidget(const BazarioApp());

    // Splash screen
    expect(find.text('Bazario'), findsOneWidget);
    expect(
      find.text('Discover the stories of historic markets'),
      findsOneWidget,
    );

    // Onboarding
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();
    expect(find.text('Historic Markets'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // Login screen
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'explorer@bazario.com');
    await tester.enterText(fields.at(1), 'secret123');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    // Main shell
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
