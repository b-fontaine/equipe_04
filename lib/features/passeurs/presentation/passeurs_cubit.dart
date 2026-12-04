import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/passeur.dart';
import '../domain/usecases/gerer_passeurs.dart';
import '../domain/usecases/importer_passeurs.dart';

class PasseursState {
  const PasseursState({this.fiches = const [], this.erreur, this.rapport});

  final List<Passeur> fiches;
  final String? erreur;
  final RapportImport? rapport;
}

class PasseursCubit extends Cubit<PasseursState> {
  PasseursCubit(this._gerer, this._importer) : super(const PasseursState());

  final GererPasseurs _gerer;
  final ImporterPasseurs _importer;

  Future<void> charger() => _agir(() async {});

  Future<void> importer(String contenu) async {
    try {
      final rapport = await _importer(contenu);
      final fiches = await _gerer.lire();
      if (!isClosed) emit(PasseursState(fiches: fiches, rapport: rapport));
    } catch (erreur) {
      final fiches = await _gerer.lire();
      if (!isClosed) {
        emit(PasseursState(fiches: fiches, erreur: erreur.toString()));
      }
    }
  }

  void signalerErreurImport(String message) {
    emit(PasseursState(fiches: state.fiches, erreur: message));
  }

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
