import 'package:drift/drift.dart';

@DataClassName('SaisonLigne')
class Saisons extends Table {
  @override
  String get tableName => 'saison';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get titre => text()();
  IntColumn get annee => integer()();
}
