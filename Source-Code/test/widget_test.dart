import 'package:bazario/app.dart';
import 'package:flutter/material.dart' show TextField, TextFormField;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
      'Bazario end-to-end: splash, onboarding, register, navigation, search, activities, quiz, saved',
      (tester) async {
    await tester.pumpWidget(const BazarioApp());

    // 1. Splash screen
    expect(find.text('Bazario'), findsOneWidget);
    expect(
      find.text('Discover the stories of historic markets'),
      findsOneWidget,
    );

    // Advance past splash into onboarding
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    // 2. Onboarding
    expect(find.text('Historic Markets'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // 3. Login -> Register
    expect(find.text('Welcome Back'), findsOneWidget);
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    expect(find.text('Join Bazario'), findsOneWidget);
    final regFields = find.byType(TextFormField);
    await tester.enterText(regFields.at(0), 'Aarav Rao');
    await tester.enterText(regFields.at(1), 'aarav@bazario.com');
    await tester.enterText(regFields.at(2), '9876543210');
    await tester.enterText(regFields.at(3), 'secret123');
    await tester.enterText(regFields.at(4), 'secret123');
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    // 4. Five navigation tabs
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Activities'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // 5. Explore search
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Jaipur');
    await tester.pumpAndSettle();
    expect(find.text('Grand Spice Bazaar'), findsOneWidget);

    // 6. Activities tab
    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    expect(find.text('Identify Traditional Products'), findsOneWidget);
    expect(find.text('Match Market Items'), findsOneWidget);

    // 7. Saved tab (initially empty)
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('No saved items yet'), findsOneWidget);

    // 8. Profile tab shows registered user
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Rao'), findsOneWidget);
    expect(find.text('Learning Statistics'), findsOneWidget);
    expect(find.text('Achievements & Rewards'), findsOneWidget);
  });
}
