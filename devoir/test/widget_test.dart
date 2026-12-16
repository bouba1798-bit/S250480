import 'package:flutter_test/flutter_test.dart';

import 'package:devoir/main.dart';
import 'package:devoir/models/telephone.dart';

void main() {
  testWidgets('on peut parcourir le catalogue et ouvrir la page a propos', (
    tester,
  ) async {
    await tester.pumpWidget(const PhoneShopApp());

    expect(find.text('Bienvenue chez Mobile Corner'), findsOneWidget);

    await tester.tap(find.text('Voir le catalogue'));
    await tester.pumpAndSettle();

    expect(find.text('Nos téléphones'), findsOneWidget);
    expect(telephones, hasLength(6));

    await tester.tap(find.text('iPhone 15'));
    await tester.pumpAndSettle();

    expect(find.text('Mémoire : 128 Go'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('À propos'));
    await tester.pumpAndSettle();

    expect(find.text('Adresse'), findsOneWidget);
    expect(find.text('Horaires'), findsOneWidget);
    expect(find.text('+221 77 123 45 67'), findsOneWidget);
  });
}
