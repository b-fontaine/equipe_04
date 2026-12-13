import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_en_memoire.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/gerer_passeurs.dart';

void main() {
  test('les deux codes du thème sont greffier et passeur', () {
    expect(Role.values.map((r) => r.name), ['greffier', 'passeur']);
    expect(UtilisateurCourantSimule().role, Role.passeur);
  });

  test('un passeur ne peut pas inscrire une fiche', () async {
    final utilisateur = UtilisateurCourantSimule(role: Role.passeur);
    final gerer = GererPasseurs(PasseursEnMemoire(), utilisateur);

    await expectLater(
      gerer.creer(
        pseudonyme: 'Brume-01',
        voie: 'veneur',
        proprietaire: utilisateur.identifiant,
      ),
      throwsA(isA<AccesRefuse>()),
    );
    expect(await gerer.lire(), isEmpty);
  });
}
