import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Usage: une route de nature {'bete'} avec un péril de {17}
Future<void> uneRouteDeNatureAvecUnPerilDe(
  WidgetTester tester,
  String nature,
  num peril,
) async {
  expect(find.text(nature), findsOneWidget);
  await tester.enterText(
    find.widgetWithText(TextField, 'Péril'),
    peril.toString(),
  );
}
