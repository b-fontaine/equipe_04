import 'package:flutter_test/flutter_test.dart';

/// Usage: le passage est tenu
Future<void> lePassageEstTenu(WidgetTester tester) async {
  expect(find.text('Passage tenu'), findsOneWidget);
}
