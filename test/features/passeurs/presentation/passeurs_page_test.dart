import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('le meneur peut gérer les fiches depuis le registre', (
    tester,
  ) async {
    await ouvrirApplication(tester);
    await tester.tap(find.text('Registre des passeurs'));
    await tester.pumpAndSettle();
    expect(find.text('Aucun passeur enregistré.'), findsOneWidget);

    await tester.tap(find.text('Meneur'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('pseudonyme')), 'Brume-01');
    await tester.tap(find.text('Inscrire'));
    await tester.pumpAndSettle();
    expect(find.text('Brume-01'), findsOneWidget);

    await tester.tap(find.byTooltip('Modifier'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('nouveau_pseudonyme')),
      'Brume-02',
    );
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    expect(find.text('Brume-02'), findsOneWidget);

    await tester.tap(find.byTooltip('Supprimer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();
    expect(find.text('Aucun passeur enregistré.'), findsOneWidget);
  });
}
