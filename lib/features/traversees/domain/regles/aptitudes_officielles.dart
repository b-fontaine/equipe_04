import 'juger_traversee.dart';

enum Voie { veneur, pisteur, lanternier, heraut }

enum NaturePeril { bete, terrain, mirage, faction }

/// Barème du thème A, indépendant de la présentation.
int aptitude(Voie voie, NaturePeril nature) {
  const tableau = [
    [5, 1, 0, 0],
    [1, 5, 0, 0],
    [0, 1, 5, 1],
    [1, 0, 1, 5],
  ];
  return tableau[voie.index][nature.index];
}

/// Règle 3 isolée : aucune usure, progression ou exception lunaire.
({int total, Passage passage}) jugerAvecAptitude({
  required Voie voie,
  required NaturePeril nature,
  required int rang,
  required int eclat,
  required int peril,
}) {
  if (rang < 1 || rang > 5) {
    throw ArgumentError.value(rang, 'rang');
  }
  return jugerTraversee(
    eclat: eclat,
    bonusTotal: aptitude(voie, nature) + rang,
    peril: peril,
  );
}
