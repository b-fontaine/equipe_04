import '../domain/entities/passeur.dart';
import '../domain/repositories/passeurs_repository.dart';

/// Adaptateur provisoire : les fiches disparaissent au redémarrage.
class PasseursEnMemoire implements PasseursRepository {
  final Map<int, Passeur> _fiches = {};
  int _prochainId = 1;

  @override
  Future<List<Passeur>> lire() async => List.unmodifiable(_fiches.values);

  @override
  Future<Passeur> creer({
    required String pseudonyme,
    required String voie,
    required String proprietaire,
  }) async {
    final fiche = Passeur(
      id: _prochainId++,
      pseudonyme: pseudonyme,
      voie: voie,
      proprietaire: proprietaire,
    );
    _fiches[fiche.id] = fiche;
    return fiche;
  }

  @override
  Future<void> modifier(int id, {required String pseudonyme}) async {
    final fiche = _fiches[id];
    if (fiche == null) throw StateError('Fiche introuvable.');
    _fiches[id] = Passeur(
      id: id,
      pseudonyme: pseudonyme,
      voie: fiche.voie,
      proprietaire: fiche.proprietaire,
    );
  }

  @override
  Future<void> supprimer(int id) async {
    if (_fiches.remove(id) == null) {
      throw StateError('Fiche introuvable.');
    }
  }
}
