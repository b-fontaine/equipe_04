# Conception du registre — proposition à valider

Sources : [PROJET.md](../PROJET.md), [ARCHITECTURE.md](ARCHITECTURE.md).
Le barème détaillé du clou niveau 1 reste à obtenir. Ce document ne remplace pas l'énoncé.

## Données

| Entité | Champs proposés | Relations |
|---|---|---|
| Utilisateur fictif | id numérique, pseudonyme unique, rôle | propriétaire des fiches |
| Voie | code, paramètres de progression (à préciser) | plusieurs passeurs |
| Passeur | id, pseudonyme, voie, propriétaire, souffle, renom, rang | plusieurs traversées |
| Saison | id, code | plusieurs routes (association à confirmer) |
| Route | id, nom fictif, nature, péril, usure, renom promis | plusieurs traversées |
| Traversée | id, passeur, route, éclat, total, issue, état avant/après | référence le passeur et la route |

Les types, bornes, valeurs initiales et modalités de correction doivent être confrontés à l'énoncé avant création des tables. Le rang et le souffle ne sont jamais déduits d'un barème inventé.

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

## Stockage et migrations

Une base Drift unique ; conserver jets pendant le premier incrément. Préparer la version 2 seulement quand les tables seront validées. Générer les instantanés et les étapes via les outils officiels ; ne jamais retoucher les anciens instantanés. Activer les clés étrangères, tester en mémoire et gérer l'effacement des relations sans laisser d'orphelins. Les décisions de conservation de l'historique et d'effacement sont à valider.

## Démonstration et import

Seed reproductible avec une graine fixe : 4 voies, 60 passeurs, 3 saisons, 30 routes, environ 600 traversées. Réserver l'aléa à la génération de démonstration, jamais au jugement métier. Les éclats sont transmis en paramètres au domaine.

Import : un seul CSV de passeurs ; validation des en-têtes et champs, contrôle de taille, contrôle des références et doublons, rapport numéroté des lignes rejetées avec motif. Format exact, taille maximale et politique des doublons à valider. Aucun renseignement réel.

## Ordre proposé

1. Obtenir l'énoncé complet et valider les cas d'acceptation humains.
2. Implémenter les entités et cas d'usage avec tests.
3. Définir les tables et générer la migration.
4. Mettre en place seed et import.
5. Intégrer les écrans et tester les parcours.

Statut : conception préparée avec IA, à relire par l'équipe. Aucun test ni migration exécuté pour cette proposition.
