// Base SQLite de l'application (drift) : liste des tables, version du schéma et migrations.
import 'package:drift/drift.dart';

import '../../features/jets/data/table_jets.dart';
import '../../features/passeurs/data/table_passeurs.dart';
import '../../features/passeurs/data/table_voies.dart';
import '../../features/routes/data/table_routes.dart';
import '../../features/routes/data/table_saisons.dart';
import '../../features/traversees/data/table_traversees.dart';
import 'base_de_donnees.steps.dart';
import 'connexion.dart';

part 'base_de_donnees.g.dart';

@DriftDatabase(tables: [Jets, Voies, Passeurs, Saisons, Routes, Traversees])
class BaseDeDonnees extends _$BaseDeDonnees {
  /// Ouvre la base persistante de l'application, ou celle fournie (base en mémoire des tests).
  BaseDeDonnees([QueryExecutor? executor])
    : super(executor ?? ouvrirConnexion());

  /// À augmenter de 1 à chaque changement du schéma (voir docs/ARCHITECTURE.md, section 7).
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: stepByStep(
      from1To2: (m, schema) async {
        await m.createTable(schema.voie);
        await m.createTable(schema.passeur);
        await m.createTable(schema.saison);
        await m.createTable(schema.route);
        await m.createTable(schema.traversee);
      },
    ),
    beforeOpen: (details) async {
      // SQLite n'applique les clés étrangères que si on le lui demande, à chaque ouverture.
      await customStatement('PRAGMA foreign_keys = ON');
      await initialiserVoies();
    },
  );

  /// Insère les quatre références officielles sans modifier les lignes existantes.
  Future<void> initialiserVoies() async {
    const references = [
      ('veneur', 30, 10, 5, 1, 0, 0),
      ('pisteur', 22, 8, 1, 5, 0, 0),
      ('lanternier', 16, 6, 0, 1, 5, 1),
      ('heraut', 24, 8, 1, 0, 1, 5),
    ];
    await batch((b) {
      for (final (code, souffle, gain, bete, terrain, mirage, faction)
          in references) {
        b.insert(
          voies,
          VoiesCompanion.insert(
            code: code,
            nom: code,
            souffleRang1: souffle,
            gainSouffleParRang: gain,
            aptitudeBete: bete,
            aptitudeTerrain: terrain,
            aptitudeMirage: mirage,
            aptitudeFaction: faction,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }
}

