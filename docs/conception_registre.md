# Conception du registre — référence de travail

Sources : [PROJET.md](../PROJET.md), [ARCHITECTURE.md](ARCHITECTURE.md), [Thème A](https://github.com/b-fontaine/master-1-iti-dev/blob/main/cours/projets/themes.md).
Nom retenu : CendrePass – Le Comptoir des Trois Lunes. Document actualisé le 04/12/2026, à relire par l'équipe.

## Modèle officiel

| Table | Champs métier | Relations |
|---|---|---|
| voie | code, nom, souffle_rang_1, gain_souffle_par_rang, aptitude_bete, aptitude_terrain, aptitude_mirage, aptitude_faction | plusieurs passeurs |
| passeur | nom, voie_code, rang, renom, souffle_actuel, proprietaire | référence voie ; plusieurs traversées |
| saison | titre, annee | plusieurs routes |
| route | saison, titre, nature, peril, usure, renom_promis, statut | référence saison ; plusieurs traversées |
| traversee | passeur, route, eclat, total, issue, souffle_perdu, renom_gagne, rang_avant, rang_apres | référence passeur et route |

Le propriétaire est un identifiant simulé, pas une sixième table imposée. Le souffle maximum est calculé. Statuts de route : ouverte, fermee.

## Barème officiel

| Voie | bete | terrain | mirage | faction | Souffle initial | Gain par rang |
|---|---:|---:|---:|---:|---:|---:|
| veneur | 5 | 1 | 0 | 0 | 30 | 10 |
| pisteur | 1 | 5 | 0 | 0 | 22 | 8 |
| lanternier | 0 | 1 | 5 | 1 | 16 | 6 |
| heraut | 1 | 0 | 1 | 5 | 24 | 8 |

Seuils de renom : 0, 100, 300, 600, 1000 ; rang maximum 5.
Le jugement est déterministe. La règle 3 isolée calcule éclat + aptitude + rang et compare au péril. Elle est validée en branche d'intégration (PR #12). Les règles restantes ne seront implémentées qu'après rédaction des sept cas d'acceptation humains par le gardien produit.

## Droits

| Action | Greffier | Passeur |
|---|---|---|
| Lecture du registre | Oui | Oui |
| Création et suppression d'un passeur (S1) | Oui | Non par défaut |
| Modification d'une fiche | Oui | Seulement si propriétaire |
| Ouvrir une route | Oui | Non |
| Juger ou corriger une traversée | Oui | Non |
| Accorder un repos | Oui | Non |
| Import CSV | Oui | Non |

Garde RequireRole dans les cas d'usage, plus contrôle d'identité du propriétaire avant toute modification. Le sélecteur de rôle est une simulation, pas une authentification. Les tests de refus doivent vérifier qu'aucune donnée ne change.

Les anciens codes meneur/joueur des prototypes doivent être remplacés par greffier/passeur. Le repos manuel remet le souffle au maximum.

## Stockage et migrations

La PR #9 ajoute les cinq tables métier en version 2, conserve jets, génère les instantanés Drift et raccorde le registre des passeurs à SQLite. CI complète verte (47298206599), relecture et fusion encore attendues. Les routes restent en mémoire. Ne pas modifier les instantanés déjà fusionnés. L'effacement et l'intégrité référentielle doivent être vérifiés.

## Démonstration et import

Seed reproductible à graine fixe : quatre voies officielles, 60 passeurs, trois saisons, 30 routes, environ 600 traversées jugées. Noms originaux, fictifs, issus du lexique commun ; aucun aléa dans le domaine.

CSV : un fichier via file_picker, 200 Ko maximum, parseur dans data ; colonnes nom,voie_code,rang,renom,souffle_actuel,proprietaire. Motifs officiels : voie_inconnue, rang_hors_bornes (y compris renom sous le seuil), souffle_incoherent, nom_en_double, colonnes_manquantes (ou dépassement de taille). Vérifier les doublons en base et dans le fichier, refuser les caractères de contrôle et utiliser les requêtes paramétrées. Le prototype PR #10 doit être adapté. Export de saison : une ligne par traversée.

## Tableau de bord et clôture

Fiche passeur, registre chronologique filtrable par route, état du comptoir (épuisement et rang), taux de réussite par voie/nature. À la clôture : export CSV, anonymisation ou suppression des pseudonymes, arrêt du service et archivage.

## Priorités

- Faire relire et intégrer la migration puis la fiche de conformité.
- Documenter le monde original et le lexique, préparer les garde-fous et la publication.
- Attendre les cas d'acceptation humains avant le code des cinq règles restantes.
- Compléter autorisations, persistance, seed, CSV et tableaux de bord.

Ce document est une conception assistée par IA, non une attestation de conformité ou d'implémentation complète.
