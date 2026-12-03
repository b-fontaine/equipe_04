import 'dart:convert';

import '../../../../core/domain/roles/require_role.dart';
import '../../../../core/domain/roles/role.dart';
import '../../../../core/domain/roles/utilisateur_courant.dart';
import '../repositories/passeurs_repository.dart';

class RejetCsv {
  const RejetCsv(this.ligne, this.motif);

  final int ligne;
  final String motif;
}

class RapportImport {
  RapportImport(this.importees, List<RejetCsv> rejets)
    : rejets = List.unmodifiable(rejets);

  final int importees;
  final List<RejetCsv> rejets;
}

/// Format provisoire : UTF-8, trois colonnes séparées par un point-virgule.
/// Les champs entre guillemets sont acceptés sur une seule ligne.
class ImporterPasseurs {
  ImporterPasseurs(this._repository, this._utilisateur);

  final PasseursRepository _repository;
  final UtilisateurCourant _utilisateur;
  static const _garde = RequireRole({Role.meneur});
  static const tailleMax = 1024 * 1024;

  Future<RapportImport> call(String contenu) async {
    _garde.verifier(_utilisateur);
    if (utf8.encode(contenu).length > tailleMax) {
      throw const FormatException('Fichier trop volumineux (1 Mio maximum).');
    }

    final texte = contenu.startsWith('\uFEFF')
        ? contenu.substring(1)
        : contenu;
    final lignes = const LineSplitter().convert(texte);
    if (lignes.isEmpty ||
        lignes.first.trim() != 'pseudonyme;voie;proprietaire') {
      throw const FormatException('En-tête CSV invalide.');
    }

    final existants = (await _repository.lire())
        .map((fiche) => fiche.pseudonyme.toLowerCase())
        .toSet();
    final rejets = <RejetCsv>[];
    var importees = 0;

    for (var i = 1; i < lignes.length; i++) {
      if (lignes[i].trim().isEmpty) continue;
      final champs = _lireLigne(lignes[i]);
      if (champs == null || champs.length != 3) {
        rejets.add(RejetCsv(i + 1, 'Trois colonnes attendues.'));
        continue;
      }
      final valeurs = champs.map((v) => v.trim()).toList();
      if (valeurs.any((v) => v.isEmpty)) {
        rejets.add(RejetCsv(i + 1, 'Champ obligatoire manquant.'));
        continue;
      }
      final cle = valeurs[0].toLowerCase();
      if (existants.contains(cle)) {
        rejets.add(RejetCsv(i + 1, 'Pseudonyme déjà présent.'));
        continue;
      }

      _garde.verifier(_utilisateur);
      await _repository.creer(
        pseudonyme: valeurs[0],
        voie: valeurs[1],
        proprietaire: valeurs[2],
      );
      existants.add(cle);
      importees++;
    }

    return RapportImport(importees, rejets);
  }

  List<String>? _lireLigne(String ligne) {
    final champs = <String>[];
    var tampon = StringBuffer();
    var entreGuillemets = false;
    var ferme = false;

    for (var i = 0; i < ligne.length; i++) {
      final caractere = ligne[i];
      if (entreGuillemets) {
        if (caractere == '"') {
          if (i + 1 < ligne.length && ligne[i + 1] == '"') {
            tampon.write('"');
            i++;
          } else {
            entreGuillemets = false;
            ferme = true;
          }
        } else {
          tampon.write(caractere);
        }
      } else if (caractere == ';') {
        champs.add(tampon.toString());
        tampon = StringBuffer();
        ferme = false;
      } else if (ferme) {
        return null;
      } else if (caractere == '"') {
        if (tampon.isNotEmpty) return null;
        entreGuillemets = true;
      } else {
        tampon.write(caractere);
      }
    }

    if (entreGuillemets) return null;
    champs.add(tampon.toString());
    return champs;
  }
}
