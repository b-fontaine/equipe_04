import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/core/data/demonstration/generateur_demo.dart';

void main() {
  test('le jeu de démonstration contient les volumes demandés', () {
    final jeu = genererDemo();

    expect(jeu.voies, hasLength(4));
    expect(jeu.passeurs, hasLength(60));
    expect(jeu.saisons, hasLength(3));
    expect(jeu.routes, hasLength(30));
    expect(jeu.traversees, hasLength(600));
    expect(jeu.passeurs.map((p) => p.pseudonyme).toSet(), hasLength(60));

    for (final p in jeu.passeurs) {
      expect(jeu.voies, contains(p.voie));
    }
    for (final r in jeu.routes) {
      expect(jeu.saisons, contains(r.saison));
    }
    for (final t in jeu.traversees) {
      expect(jeu.passeurs.map((p) => p.id), contains(t.passeurId));
      expect(jeu.routes.map((r) => r.id), contains(t.routeId));
      expect(t.eclat, inInclusiveRange(1, 20));
    }
  });

  test('la même graine reproduit les mêmes données', () {
    final premier = genererDemo(graine: 42);
    final second = genererDemo(graine: 42);

    expect(premier.passeurs, second.passeurs);
    expect(premier.routes, second.routes);
    expect(premier.traversees, second.traversees);
  });
}
