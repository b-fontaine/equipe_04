import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/domain/roles/require_role.dart';
import '../domain/regles/aptitudes_officielles.dart';
import '../domain/regles/juger_traversee.dart';
import '../domain/usecases/calculer_jugement.dart';

class JugementCubit extends Cubit<JugementState> {
  JugementCubit(this._calculer) : super(const JugementState());

  final CalculerJugement _calculer;

  void calculerAvecAptitude(
    String eclat,
    Voie voie,
    NaturePeril nature,
    String rang,
    String peril,
  ) {
    final e = int.tryParse(eclat);
    final r = int.tryParse(rang);
    final p = int.tryParse(peril);
    if (e == null ||
        r == null ||
        p == null ||
        e < 1 ||
        e > 20 ||
        r < 1 ||
        r > 5 ||
        p < 1) {
      emit(const JugementState(erreur: 'Saisie invalide.'));
      return;
    }
    try {
      final resultat = _calculer.avecAptitude(
        voie: voie,
        nature: nature,
        rang: r,
        eclat: e,
        peril: p,
      );
      emit(JugementState(resultat: resultat));
    } on AccesRefuse catch (refus) {
      emit(JugementState(erreur: refus.toString()));
    }
  }

  void calculer(String eclat, String bonus, String peril) {
    final e = int.tryParse(eclat);
    final b = int.tryParse(bonus);
    final p = int.tryParse(peril);
    if (e == null || b == null || p == null || e < 1 || e > 20 || p < 1) {
      emit(const JugementState(erreur: 'Saisie invalide.'));
      return;
    }
    try {
      final resultat = _calculer(eclat: e, bonusTotal: b, peril: p);
      emit(JugementState(resultat: resultat));
    } on AccesRefuse catch (refus) {
      emit(JugementState(erreur: refus.toString()));
    }
  }
}

class JugementState {
  const JugementState({this.resultat, this.erreur});

  final ({int total, Passage passage})? resultat;
  final String? erreur;
}
