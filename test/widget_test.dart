import 'package:flutter_test/flutter_test.dart';

import 'package:boutique/main.dart';

void main() {
  testWidgets("L'application démarre avec le titre Boutique", (tester) async {
    await tester.pumpWidget(const BoutiqueApp());
    expect(find.text('Boutique'), findsOneWidget);
  });
}
