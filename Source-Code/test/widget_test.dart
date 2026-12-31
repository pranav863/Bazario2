import 'package:bazario/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BazarioApp shows splash screen then main shell', (tester) async {
    await tester.pumpWidget(const BazarioApp());

    // Splash screen is visible on launch
    expect(find.text('Bazario'), findsOneWidget);
    expect(
      find.text('Discover the stories of historic markets'),
      findsOneWidget,
    );

    // Advance past splash delay and fade transition
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
