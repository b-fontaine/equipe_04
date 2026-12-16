/// Issue du jugement initial (règle 3 uniquement).
enum Passage { tenue, rompue }

/// Calcule le total à partir de valeurs métier fournies par l'appelant.
/// Les autres règles (lunes franches, souffle, renom et rang) sont hors périmètre.
({int total, Passage passage}) jugerTraversee({
  required int eclat,
  required int bonusTotal,
  required int peril,
}) {
  final total = eclat + bonusTotal;
  return (
    total: total,
    passage: total >= peril ? Passage.tenue : Passage.rompue,
  );
}
