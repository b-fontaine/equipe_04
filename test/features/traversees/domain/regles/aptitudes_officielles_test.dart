import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/aptitudes_officielles.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

void main() {
  test('les seize aptitudes correspondent au tableau officiel', () {
    const valeurs = [
      [5, 1, 0, 0],
      [1, 5, 0, 0],
      [0, 1, 5, 1],
      [1, 0, 1, 5],
    ];
    for (final voie in Voie.values) {
      for (final nature in NaturePeril.values) {
        expect(aptitude(voie, nature), valeurs[voie.index][nature.index]);
      }
    }
  });

  test('veneur rang 1 : seuil atteint avec un éclat de 11', () {
    final resultat = jugerAvecAptitude(
      voie: Voie.veneur,
      nature: NaturePeril.bete,
      rang: 1,
      eclat: 11,
      peril: 17,
    );
    expect(resultat.total, 17);
    expect(resultat.passage, Passage.tenue);
  });

  test('veneur rang 1 : seuil manqué avec un éclat de 10', () {
    final resultat = jugerAvecAptitude(
      voie: Voie.veneur,
      nature: NaturePeril.bete,
      rang: 1,
      eclat: 10,
      peril: 17,
    );
    expect(resultat.total, 16);
    expect(resultat.passage, Passage.rompue);
  });

  test('héraut rang 1 contre une faction', () {
    final resultat = jugerAvecAptitude(
      voie: Voie.heraut,
      nature: NaturePeril.faction,
      rang: 1,
      eclat: 10,
      peril: 10,
    );
    expect(resultat.total, 16);
    expect(resultat.passage, Passage.tenue);
  });

  test('le rang doit être compris entre 1 et 5', () {
    for (final rang in [0, 6]) {
      expect(
        () => jugerAvecAptitude(
          voie: Voie.veneur,
          nature: NaturePeril.bete,
          rang: rang,
          eclat: 11,
          peril: 17,
        ),
        throwsArgumentError,
      );
    }
  });
}
