import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../entities/route.dart';
import '../repositories/routes_repository.dart';

/// Rôles du squelette conservés provisoirement.
class GererRoutes {
  GererRoutes(this._repository, this._utilisateur);

  final RoutesRepository _repository;
  final UtilisateurCourant _utilisateur;
  static const _garde = RequireRole({Role.meneur});

  Future<List<RouteDuComptoir>> lire() => _repository.lire();

  Future<RouteDuComptoir> ouvrir({
    required String nom,
    required String nature,
    required int peril,
    required int usure,
    required int renomPromis,
  }) async {
    _garde.verifier(_utilisateur);
    // Bornes minimales provisoires : le barème officiel reste à confirmer.
    if (nom.trim().isEmpty ||
        nature.trim().isEmpty ||
        peril < 1 ||
        usure < 0 ||
        renomPromis < 0) {
      throw ArgumentError('Paramètres de route invalides.');
    }

    return _repository.ouvrir(
      nom: nom.trim(),
      nature: nature.trim(),
      peril: peril,
      usure: usure,
      renomPromis: renomPromis,
    );
  }
}
