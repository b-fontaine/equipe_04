import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../regles/aptitudes_officielles.dart';
import '../regles/juger_traversee.dart';

/// Utilise provisoirement le rôle meneur du squelette (futur greffier).
class CalculerJugement {
  CalculerJugement(this._utilisateur);

  static const garde = RequireRole({Role.meneur});

  final UtilisateurCourant _utilisateur;

  ({int total, Passage passage}) avecAptitude({
    required Voie voie,
    required NaturePeril nature,
    required int rang,
    required int eclat,
    required int peril,
  }) {
    garde.verifier(_utilisateur);
    return jugerAvecAptitude(
      voie: voie,
      nature: nature,
      rang: rang,
      eclat: eclat,
      peril: peril,
    );
  }

  ({int total, Passage passage}) call({
    required int eclat,
    required int bonusTotal,
    required int peril,
  }) {
    garde.verifier(_utilisateur);
    return jugerTraversee(eclat: eclat, bonusTotal: bonusTotal, peril: peril);
  }
}
