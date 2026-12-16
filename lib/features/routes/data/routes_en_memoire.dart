import '../domain/entities/route.dart';
import '../domain/repositories/routes_repository.dart';

/// Adaptateur temporaire, sans persistance après redémarrage.
class RoutesEnMemoire implements RoutesRepository {
  final List<RouteDuComptoir> _routes = [];
  int _prochainId = 1;

  @override
  Future<List<RouteDuComptoir>> lire() async => List.unmodifiable(_routes);

  @override
  Future<RouteDuComptoir> ouvrir({
    required String nom,
    required String nature,
    required int peril,
    required int usure,
    required int renomPromis,
  }) async {
    final route = RouteDuComptoir(
      id: _prochainId++,
      nom: nom,
      nature: nature,
      peril: peril,
      usure: usure,
      renomPromis: renomPromis,
    );
    _routes.add(route);
    return route;
  }
}
