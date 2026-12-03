import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/passeur.dart';
import '../domain/usecases/gerer_passeurs.dart';

class PasseursState {
  const PasseursState({this.fiches = const [], this.erreur});

  final List<Passeur> fiches;
  final String? erreur;
}

class PasseursCubit extends Cubit<PasseursState> {
  PasseursCubit(this._gerer) : super(const PasseursState());

  final GererPasseurs _gerer;

  Future<void> charger() => _agir(() async {});

  Future<void> inscrire(String pseudo, String voie, String proprietaire) =>
      _agir(() async {
        await _gerer.creer(
          pseudonyme: pseudo,
          voie: voie,
          proprietaire: proprietaire,
        );
      });

  Future<void> modifier(int id, String pseudo) =>
      _agir(() => _gerer.modifier(id, pseudonyme: pseudo));

  Future<void> supprimer(int id) => _agir(() => _gerer.supprimer(id));

  Future<void> _agir(Future<void> Function() action) async {
    try {
      await action();
      final fiches = await _gerer.lire();
      if (!isClosed) emit(PasseursState(fiches: fiches));
    } catch (erreur) {
      if (!isClosed) {
        emit(PasseursState(fiches: state.fiches, erreur: erreur.toString()));
      }
    }
  }
}
