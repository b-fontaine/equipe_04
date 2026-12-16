import 'package:drift/drift.dart';

import '../../../core/data/base_de_donnees.dart';
import '../domain/entities/passeur.dart';
import '../domain/repositories/passeurs_repository.dart';

class PasseursRepositoryDrift implements PasseursRepository {
  PasseursRepositoryDrift(this._base);

  final BaseDeDonnees _base;

  Passeur _fiche(PasseurLigne ligne) => Passeur(
    id: ligne.id,
    pseudonyme: ligne.nom,
    voie: ligne.voieCode,
    proprietaire: ligne.proprietaire,
  );

  @override
  Future<List<Passeur>> lire() async {
    final lignes = await _base.select(_base.passeurs).get();
    return List.unmodifiable(lignes.map(_fiche));
  }

  @override
  Future<Passeur> creer({
    required String pseudonyme,
    required String voie,
    required String proprietaire,
  }) async {
    final caracteristiques = await (_base.select(
      _base.voies,
    )..where((v) => v.code.equals(voie))).getSingleOrNull();
    if (caracteristiques == null) {
      throw ArgumentError('Voie inconnue.');
    }
    final ligne = await _base
        .into(_base.passeurs)
        .insertReturning(
          PasseursCompanion.insert(
            nom: pseudonyme,
            voieCode: voie,
            rang: 1,
            renom: 0,
            souffleActuel: caracteristiques.souffleRang1,
            proprietaire: proprietaire,
          ),
        );
    return _fiche(ligne);
  }

  @override
  Future<void> modifier(int id, {required String pseudonyme}) async {
    final nombre =
        await (_base.update(_base.passeurs)..where((p) => p.id.equals(id)))
            .write(PasseursCompanion(nom: Value(pseudonyme)));
    if (nombre == 0) throw StateError('Fiche introuvable.');
  }

  @override
  Future<void> supprimer(int id) async {
    final nombre = await (_base.delete(
      _base.passeurs,
    )..where((p) => p.id.equals(id))).go();
    if (nombre == 0) throw StateError('Fiche introuvable.');
  }
}
