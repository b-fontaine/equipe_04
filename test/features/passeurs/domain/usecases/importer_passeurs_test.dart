import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/domain/roles/require_role.dart';
import 'package:projet_fil_rouge/core/domain/roles/role.dart';
import 'package:projet_fil_rouge/core/domain/roles/utilisateur_courant.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_en_memoire.dart';
import 'package:projet_fil_rouge/features/passeurs/domain/usecases/importer_passeurs.dart';

void main() {
  const entete = 'pseudonyme;voie;proprietaire\n';

  test('importe les lignes valides et motive les rejets', () async {
    final depot = PasseursEnMemoire();
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final importer = ImporterPasseurs(depot, utilisateur);
    final rapport = await importer(
      '${entete}Brume-01;veneur;pseudo-demo-1\n'
      'Brume-02;;pseudo-demo-2\n'
      'Brume-01;veneur;pseudo-demo-1\n',
    );

    expect(rapport.importees, 1);
    expect(rapport.rejets.map((r) => r.ligne), [3, 4]);
    expect(rapport.rejets.every((r) => r.motif.isNotEmpty), isTrue);
    expect(await depot.lire(), hasLength(1));
  });

  test('une ligne entre guillemets accepte un point-virgule', () async {
    final depot = PasseursEnMemoire();
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final importer = ImporterPasseurs(depot, utilisateur);
    final rapport = await importer(
      '${entete}"Brume;01";veneur;pseudo-demo-1',
    );

    expect(rapport.importees, 1);
    expect((await depot.lire()).single.pseudonyme, 'Brume;01');
  });

  test('une entête invalide ne modifie pas le registre', () async {
    final depot = PasseursEnMemoire();
    final utilisateur = UtilisateurCourantSimule(role: Role.meneur);
    final importer = ImporterPasseurs(depot, utilisateur);

    await expectLater(importer('nom;voie'), throwsFormatException);
    expect(await depot.lire(), isEmpty);
  });

  test('le joueur ne peut rien importer', () async {
    final depot = PasseursEnMemoire();
    final utilisateur = UtilisateurCourantSimule(role: Role.joueur);
    final importer = ImporterPasseurs(depot, utilisateur);

    await expectLater(
      importer('${entete}Brume-01;veneur;pseudo-demo-1'),
      throwsA(isA<AccesRefuse>()),
    );
    expect(await depot.lire(), isEmpty);
  });
}
