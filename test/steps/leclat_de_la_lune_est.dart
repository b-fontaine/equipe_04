import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Usage: l'éclat de la lune est {11}
Future<void> leclatDeLaLuneEst(WidgetTester tester, num eclat) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'Éclat de la lune (1 à 20)'),
    eclat.toString(),
  );
  await tester.tap(find.text('Calculer le jugement'));
  await tester.pumpAndSettle();
}
