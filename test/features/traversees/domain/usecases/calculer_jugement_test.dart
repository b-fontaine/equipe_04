import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';
import 'package:projet_fil_rouge/features/traversees/domain/usecases/calculer_jugement.dart';

void main() {
  test('le meneur peut calculer le jugement initial', () {
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final calculer = CalculerJugement(utilisateur);

    final resultat = calculer(eclat: 11, bonusTotal: 6, peril: 17);

    expect(resultat.total, 17);
    expect(resultat.passage, Passage.tenue);
  });

  test('le joueur ne peut pas juger', () {
    final utilisateur = UtilisateurCourantSimule(role: Role.joueur);
    final calculer = CalculerJugement(utilisateur);

    expect(
      () => calculer(eclat: 11, bonusTotal: 6, peril: 17),
      throwsA(isA<AccesRefuse>()),
    );
  });
}
