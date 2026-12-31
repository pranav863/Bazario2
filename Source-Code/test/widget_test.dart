import 'package:bazario/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BazarioApp renders home shell and navigation bar', (tester) async {
    await tester.pumpWidget(const BazarioApp());

    expect(find.text('Bazario'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
