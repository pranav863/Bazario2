import 'package:bazario/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BazarioApp flows through splash, onboarding, and main shell',
      (tester) async {
    await tester.pumpWidget(const BazarioApp());

    // Splash screen is visible on launch
    expect(find.text('Bazario'), findsOneWidget);
    expect(
      find.text('Discover the stories of historic markets'),
      findsOneWidget,
    );

    // Advance past splash delay into onboarding
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('Historic Markets'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Traditional Trading'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Activities'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
