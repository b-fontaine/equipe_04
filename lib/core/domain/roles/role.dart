// Rôles applicatifs du comptoir (utilisateurs simulés).
enum Role {
  greffier('Meneur'),
  passeur('Joueur');

  const Role(this.libelle);

  // Alias de transition : les tests et la feature jets du squelette
  // utilisent encore les anciens noms. Ils ne créent pas de nouveaux rôles.
  static const meneur = greffier;
  static const joueur = passeur;

  /// Libellé historique provisoire, conservé pour les écrans existants.
  /// La migration des libellés doit être coordonnée avec les tests humains.
  final String libelle;
}
