import '../entities/route.dart';

abstract interface class RoutesRepository {
  Future<List<RouteDuComptoir>> lire();

  Future<RouteDuComptoir> ouvrir({
    required String nom,
    required String nature,
    required int peril,
    required int usure,
    required int renomPromis,
  });
}
