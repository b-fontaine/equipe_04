import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/ouvrir_application.dart';

void main() {
  testWidgets('le meneur ouvre une route fictive', (tester) async {
    await ouvrirApplication(tester);
    await tester.tap(find.text('Routes du comptoir'));
    await tester.pumpAndSettle();
    expect(find.text('Aucune route ouverte.'), findsOneWidget);
    await tester.tap(find.text('Meneur'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('nom_route')),
      'Sentier des brumes',
    );
    await tester.tap(find.text('Ouvrir la route'));
    await tester.pumpAndSettle();
    expect(find.text('Sentier des brumes'), findsOneWidget);
  });
}
