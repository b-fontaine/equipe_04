/// Route fictive du registre, indépendante de Flutter et de la base.
class RouteDuComptoir {
  const RouteDuComptoir({
    required this.id,
    required this.nom,
    required this.nature,
    required this.peril,
    required this.usure,
    required this.renomPromis,
  });

  final int id;
  final String nom;
  final String nature;
  final int peril;
  final int usure;
  final int renomPromis;
}
