import '../entities/passeur.dart';

abstract interface class PasseursRepository {
  Future<List<Passeur>> lire();

  Future<Passeur> creer({
    required String pseudonyme,
    required String voie,
    required String proprietaire,
  });

  Future<void> modifier(int id, {required String pseudonyme});

  Future<void> supprimer(int id);
}
