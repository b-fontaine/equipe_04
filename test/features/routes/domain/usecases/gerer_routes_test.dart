import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/routes/data/routes_en_memoire.dart';
import 'package:projet_fil_rouge/features/routes/domain/usecases/gerer_routes.dart';

void main() {
  test('le meneur peut ouvrir une route et le joueur peut la lire', () async {
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final gerer = GererRoutes(RoutesEnMemoire(), utilisateur);
    final route = await gerer.ouvrir(
      nom: 'Sentier des brumes',
      nature: 'bete',
      peril: 17,
      usure: 2,
      renomPromis: 3,
    );

    utilisateur.role = Role.joueur;
    expect((await gerer.lire()).single.id, route.id);
    expect(route.nature, 'bete');
    expect(route.peril, 17);
    expect(route.usure, 2);
    expect(route.renomPromis, 3);

    await expectLater(
      gerer.ouvrir(
        nom: 'Autre route',
        nature: 'faction',
        peril: 10,
        usure: 1,
        renomPromis: 2,
      ),
      throwsA(isA<AccesRefuse>()),
    );
    expect(await gerer.lire(), hasLength(1));
  });

  test('une route avec des valeurs invalides est rejetée', () async {
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final gerer = GererRoutes(RoutesEnMemoire(), utilisateur);
    await expectLater(
      gerer.ouvrir(
        nom: 'Sentier',
        nature: 'bete',
        peril: 0,
        usure: -1,
        renomPromis: 2,
      ),
      throwsArgumentError,
    );
    expect(await gerer.lire(), isEmpty);
  });
}
