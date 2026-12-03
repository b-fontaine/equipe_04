// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

import '../../passeurs/data/table_passeurs.dart';
import '../../routes/data/table_routes.dart';

@DataClassName('TraverseeLigne')
class Traversees extends Table {
  @override
  String get tableName => 'traversee';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get passeurId => integer().references(Passeurs, #id)();
  IntColumn get routeId => integer().references(Routes, #id)();
  IntColumn get eclat =>
      integer().check(eclat.isBetweenValues(1, 20))();
  IntColumn get total => integer()();
  TextColumn get issue => text().check(
    issue.isIn(['tenue', 'rompue', 'tenue_pleine_lune', 'rompue_lune_noire']),
  )();
  IntColumn get soufflePerdu =>
      integer().check(soufflePerdu.isBiggerOrEqualValue(0))();
  IntColumn get renomGagne =>
      integer().check(renomGagne.isBiggerOrEqualValue(0))();
  IntColumn get rangAvant =>
      integer().check(rangAvant.isBetweenValues(1, 5))();
  IntColumn get rangApres =>
      integer().check(rangApres.isBetweenValues(1, 5))();
}
