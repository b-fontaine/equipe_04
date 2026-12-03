import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_en_memoire.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/gerer_passeurs.dart';

void main() {
  test('le meneur peut créer, modifier et supprimer une fiche', () async {
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final gerer = GererPasseurs(PasseursEnMemoire(), utilisateur);

    final fiche = await gerer.creer(
      pseudonyme: 'Brume-01',
      voie: 'veneur',
      proprietaire: 'pseudo-demo-1',
    );
    expect(await gerer.lire(), hasLength(1));

    await gerer.modifier(fiche.id, pseudonyme: 'Brume-02');
    expect((await gerer.lire()).single.pseudonyme, 'Brume-02');

    await gerer.supprimer(fiche.id);
    expect(await gerer.lire(), isEmpty);
  });

  test('le joueur ne peut modifier que sa propre fiche', () async {
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final gerer = GererPasseurs(PasseursEnMemoire(), utilisateur);
    final fiche = await gerer.creer(
      pseudonyme: 'Brume-01',
      voie: 'veneur',
      proprietaire: 'pseudo-demo-1',
    );
    final autre = await gerer.creer(
      pseudonyme: 'Brume-02',
      voie: 'veneur',
      proprietaire: 'pseudo-demo-2',
    );
    utilisateur.role = Role.joueur;
    await gerer.modifier(fiche.id, pseudonyme: 'Brume-03');
    await expectLater(
      gerer.modifier(autre.id, pseudonyme: 'Brume-04'),
      throwsA(isA<AccesRefuse>()),
    );
    expect((await gerer.lire()).last.pseudonyme, 'Brume-02');
    await expectLater(gerer.supprimer(fiche.id), throwsA(isA<AccesRefuse>()));
    expect(await gerer.lire(), hasLength(2));
  });
}
