import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../entities/passeur.dart';
import '../repositories/passeurs_repository.dart';

/// Les rôles du squelette seront renommés lors de l'intégration du thème.
class GererPasseurs {
  GererPasseurs(this._repository, this._utilisateur);

  final PasseursRepository _repository;
  final UtilisateurCourant _utilisateur;
  static const _garde = RequireRole({Role.meneur});

  Future<List<Passeur>> lire() => _repository.lire();

  Future<Passeur> creer({
    required String pseudonyme,
    required String voie,
    required String proprietaire,
  }) async {
    _garde.verifier(_utilisateur);
    return _repository.creer(
      pseudonyme: _nonVide(pseudonyme),
      voie: _nonVide(voie),
      proprietaire: _nonVide(proprietaire),
    );
  }

  Future<void> modifier(int id, {required String pseudonyme}) async {
    final fiches = await _repository.lire();
    final fiche = fiches.firstWhere((f) => f.id == id);
    if (_utilisateur.identifiant != fiche.proprietaire) {
      _garde.verifier(_utilisateur);
    }
    await _repository.modifier(id, pseudonyme: _nonVide(pseudonyme));
  }

  Future<void> supprimer(int id) async {
    _garde.verifier(_utilisateur);
    await _repository.supprimer(id);
  }

  String _nonVide(String valeur) {
    final texte = valeur.trim();
    if (texte.isEmpty) throw ArgumentError('Champ obligatoire.');
    return texte;
  }
}
