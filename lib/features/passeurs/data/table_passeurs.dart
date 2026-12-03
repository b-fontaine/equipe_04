// Définition candidate : les paramètres de progression restent à préciser.
// ignore_for_file: recursive_getters
import 'package:drift/drift.dart';

@DataClassName('PasseurLigne')
class Passeurs extends Table {
  @override
  String get tableName => 'passeurs';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get pseudonyme =>
      text().check(pseudonyme.length.isBiggerThanValue(0))();

  TextColumn get voie => text().check(voie.length.isBiggerThanValue(0))();

  TextColumn get proprietaire =>
      text().check(proprietaire.length.isBiggerThanValue(0))();
}
