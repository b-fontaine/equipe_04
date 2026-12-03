// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

@DataClassName('VoieLigne')
class Voies extends Table {
  @override
  String get tableName => 'voie';

  TextColumn get code => text().check(
    code.isIn(['veneur', 'pisteur', 'lanternier', 'heraut']),
  )();

  TextColumn get nom => text()();
  IntColumn get souffleRang1 =>
      integer().check(souffleRang1.isBiggerOrEqualValue(1))();
  IntColumn get gainSouffleParRang =>
      integer().check(gainSouffleParRang.isBiggerOrEqualValue(0))();
  IntColumn get aptitudeBete =>
      integer().check(aptitudeBete.isBiggerOrEqualValue(0))();
  IntColumn get aptitudeTerrain =>
      integer().check(aptitudeTerrain.isBiggerOrEqualValue(0))();
  IntColumn get aptitudeMirage =>
      integer().check(aptitudeMirage.isBiggerOrEqualValue(0))();
  IntColumn get aptitudeFaction =>
      integer().check(aptitudeFaction.isBiggerOrEqualValue(0))();

  @override
  Set<Column> get primaryKey => {code};
}
