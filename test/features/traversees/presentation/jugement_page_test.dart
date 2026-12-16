import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('le jugement est réservé au meneur', (tester) async {
    await ouvrirApplication(tester);
    await tester.tap(find.text('Jugement des traversées'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculer le jugement'));
    await tester.pumpAndSettle();
    expect(
      find.text('Accès refusé : action réservée au rôle Meneur.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Meneur'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculer le jugement'));
    await tester.pumpAndSettle();
    expect(find.text('Total : 17'), findsOneWidget);
    expect(find.text('Passage tenu'), findsOneWidget);
  });
}
