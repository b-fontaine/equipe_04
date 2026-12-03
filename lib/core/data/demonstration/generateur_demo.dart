import 'dart:math';

typedef PasseurDemo = ({int id, String pseudonyme, String voie});
typedef RouteDemo = ({
  int id,
  String nom,
  String saison,
  String nature,
  int peril,
  int usure,
  int renomPromis,
});
typedef TraverseeDemo = ({
  int id,
  int passeurId,
  int routeId,
  int eclat,
});

class JeuDemo {
  JeuDemo({
    required List<String> voies,
    required List<String> saisons,
    required List<PasseurDemo> passeurs,
    required List<RouteDemo> routes,
    required List<TraverseeDemo> traversees,
  }) : voies = List.unmodifiable(voies),
       saisons = List.unmodifiable(saisons),
       passeurs = List.unmodifiable(passeurs),
       routes = List.unmodifiable(routes),
       traversees = List.unmodifiable(traversees);

  final List<String> voies;
  final List<String> saisons;
  final List<PasseurDemo> passeurs;
  final List<RouteDemo> routes;
  final List<TraverseeDemo> traversees;
}

/// Génère des entrées fictives, sans calculer de résultat métier.
/// Les codes et bornes non documentés sont provisoires.
/// L'aléa sert exclusivement au jeu de démonstration, pas au jugement.
JeuDemo genererDemo({int graine = 2026}) {
  final aleatoire = Random(graine);
  const voies = ['veneur', 'heraut', 'voie_demo_3', 'voie_demo_4'];
  const saisons = ['saison_demo_1', 'saison_demo_2', 'saison_demo_3'];
  final passeurs = List<PasseurDemo>.generate(
    60,
    (i) => (
      id: i + 1,
      pseudonyme: 'Brume-${(i + 1).toString().padLeft(2, '0')}',
      voie: voies[i % voies.length],
    ),
  );
  final routes = List<RouteDemo>.generate(
    30,
    (i) => (
      id: i + 1,
      nom: 'Route fictive ${i + 1}',
      saison: saisons[i ~/ 10],
      nature: i.isEven ? 'bete' : 'faction',
      peril: 10 + aleatoire.nextInt(11),
      usure: 1 + aleatoire.nextInt(3),
      renomPromis: 1 + aleatoire.nextInt(5),
    ),
  );
  final traversees = List<TraverseeDemo>.generate(
    600,
    (i) => (
      id: i + 1,
      passeurId: passeurs[i % passeurs.length].id,
      routeId: routes[aleatoire.nextInt(routes.length)].id,
      eclat: 1 + aleatoire.nextInt(20),
    ),
  );

  return JeuDemo(
    voies: voies,
    saisons: saisons,
    passeurs: passeurs,
    routes: routes,
    traversees: traversees,
  );
}
