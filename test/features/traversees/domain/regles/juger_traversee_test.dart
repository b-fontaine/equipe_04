import 'package:flutter_test/flutter_test.dart';
import 'package:projet_fil_rouge/features/traversees/domain/regles/juger_traversee.dart';

void main() {
  group('Règle 3 : jugement initial', () {
    const cas = [
      (eclat: 11, bonus: 6, peril: 17, total: 17, passage: Passage.tenue),
      (eclat: 10, bonus: 6, peril: 17, total: 16, passage: Passage.rompue),
      (eclat: 10, bonus: 6, peril: 10, total: 16, passage: Passage.tenue),
    ];

    for (final c in cas) {
      test('éclat ${c.eclat}, bonus ${c.bonus}, péril ${c.peril}', () {
        final resultat = jugerTraversee(
          eclat: c.eclat,
          bonusTotal: c.bonus,
          peril: c.peril,
        );
        expect(resultat.total, c.total);
        expect(resultat.passage, c.passage);
      });
    }
  });
}
