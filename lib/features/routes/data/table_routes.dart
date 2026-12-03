// Définition candidate : les bornes du barème restent à confirmer.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

@DataClassName('RouteLigne')
class Routes extends Table {
  @override
  String get tableName => 'routes';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get nom => text().check(nom.length.isBiggerThanValue(0))();

  TextColumn get nature => text().check(nature.length.isBiggerThanValue(0))();

  IntColumn get peril => integer().check(peril.isBiggerOrEqualValue(1))();

  IntColumn get usure => integer().check(usure.isBiggerOrEqualValue(0))();

  IntColumn get renomPromis =>
      integer().check(renomPromis.isBiggerOrEqualValue(0))();
}
