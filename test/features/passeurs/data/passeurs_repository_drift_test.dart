import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/base_de_donnees.dart';
import 'package:projet_fil_rouge/features/passeurs/data/passeurs_repository_drift.dart';

void main() {
  late BaseDeDonnees base;
  late PasseursRepositoryDrift depot;

  setUp(() {
    base = BaseDeDonnees(NativeDatabase.memory());
    depot = PasseursRepositoryDrift(base);
  });
  tearDown(() => base.close());

  test('les quatre voies officielles sont présentes', () async {
    final voies = await base.select(base.voies).get();
    expect(
      {for (final v in voies) v.code: v.souffleRang1},
      {'veneur': 30, 'pisteur': 22, 'lanternier': 16, 'heraut': 24},
    );
  });

  test('une inscription conserve les caractéristiques initiales', () async {
    final fiche = await depot.creer(
      pseudonyme: 'Brume-01',
      voie: 'pisteur',
      proprietaire: 'pseudo-demo-1',
    );
    final ligne = await base.select(base.passeurs).getSingle();
    expect(ligne.id, fiche.id);
    expect(ligne.rang, 1);
    expect(ligne.renom, 0);
    expect(ligne.souffleActuel, 22);
    expect(ligne.proprietaire, 'pseudo-demo-1');
    final autreDepot = PasseursRepositoryDrift(base);
    expect((await autreDepot.lire()).single.pseudonyme, 'Brume-01');

    await autreDepot.modifier(fiche.id, pseudonyme: 'Brume-02');
    expect((await depot.lire()).single.pseudonyme, 'Brume-02');
    await depot.supprimer(fiche.id);
    expect(await autreDepot.lire(), isEmpty);
  });

  test('une voie inconnue est refusée', () async {
    await expectLater(
      depot.creer(
        pseudonyme: 'Brume-01',
        voie: 'inconnue',
        proprietaire: 'pseudo-demo-1',
      ),
      throwsArgumentError,
    );
    expect(await depot.lire(), isEmpty);
  });
}
