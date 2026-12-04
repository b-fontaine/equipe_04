import 'package:flutter_test/flutter_test.dart';

import '../helpers/ouvrir_application.dart';

/// Usage: un veneur de rang {1}
Future<void> unVeneurDeRang(WidgetTester tester, num rang) async {
  await ouvrirApplication(tester);
  await tester.tap(find.text('Jugement des traversées'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Meneur'));
  await tester.pumpAndSettle();
  expect(rang, 1);
  expect(find.text('veneur'), findsOneWidget);
}
