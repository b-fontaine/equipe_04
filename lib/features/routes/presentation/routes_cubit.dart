import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/route.dart';
import '../domain/usecases/gerer_routes.dart';

class RoutesState {
  const RoutesState({this.routes = const [], this.erreur});

  final List<RouteDuComptoir> routes;
  final String? erreur;
}

class RoutesCubit extends Cubit<RoutesState> {
  RoutesCubit(this._gerer) : super(const RoutesState());

  final GererRoutes _gerer;

  Future<void> charger() => _agir(() async {});

  Future<void> ouvrir({
    required String nom,
    required String nature,
    required String peril,
    required String usure,
    required String renom,
  }) => _agir(() async {
    final p = int.tryParse(peril);
    final u = int.tryParse(usure);
    final r = int.tryParse(renom);
    if (p == null || u == null || r == null) {
      throw ArgumentError('Saisir des nombres entiers.');
    }
    await _gerer.ouvrir(
      nom: nom,
      nature: nature,
      peril: p,
      usure: u,
      renomPromis: r,
    );
  });

  Future<void> _agir(Future<void> Function() action) async {
    try {
      await action();
      final routes = await _gerer.lire();
      if (!isClosed) emit(RoutesState(routes: routes));
    } catch (erreur) {
      if (!isClosed) {
        emit(RoutesState(routes: state.routes, erreur: erreur.toString()));
      }
    }
  }
}
