// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

import 'table_voies.dart';

@DataClassName('PasseurLigne')
class Passeurs extends Table {
  @override
  String get tableName => 'passeur';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text().check(nom.length.isBiggerThanValue(0))();
  TextColumn get voieCode => text().references(Voies, #code)();
  IntColumn get rang => integer().check(rang.isBetweenValues(1, 5))();
  IntColumn get renom => integer().check(renom.isBiggerOrEqualValue(0))();
  IntColumn get souffleActuel =>
      integer().check(souffleActuel.isBiggerOrEqualValue(0))();
  TextColumn get proprietaire =>
      text().check(proprietaire.length.isBiggerThanValue(0))();
}
