// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

import 'table_saisons.dart';

@DataClassName('RouteLigne')
class Routes extends Table {
  @override
  String get tableName => 'route';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get saisonId => integer().references(Saisons, #id)();
  TextColumn get titre => text().check(titre.length.isBiggerThanValue(0))();
  TextColumn get nature => text().check(
    nature.isIn(['bete', 'terrain', 'mirage', 'faction']),
  )();
  IntColumn get peril => integer().check(peril.isBiggerOrEqualValue(1))();
  IntColumn get usure => integer().check(usure.isBiggerOrEqualValue(0))();
  IntColumn get renomPromis =>
      integer().check(renomPromis.isBiggerOrEqualValue(0))();
  TextColumn get statut =>
      text().check(statut.isIn(['ouverte', 'fermee']))();
}
