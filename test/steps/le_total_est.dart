import 'package:flutter_test/flutter_test.dart';

/// Usage: le total est {17}
Future<void> leTotalEst(WidgetTester tester, num total) async {
  expect(find.text('Total : $total'), findsOneWidget);
}
