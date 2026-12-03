# Migration SQLite — préparation de la version 2

Cette branche prépare les deux tables correspondant aux prototypes actuels.
Elles ne sont pas encore enregistrées dans la base. La version 1 et ses
instantanés restent intacts.

## Procédure à exécuter sur un poste Flutter 3.50.1

1. Confirmer les champs du modèle et les barèmes avec l'énoncé.
2. Ajouter les imports des tables et les déclarer avec Jets dans
   @DriftDatabase(tables: [Jets, Passeurs, Routes]).
3. Passer schemaVersion à 2.
4. Exécuter flutter pub get --enforce-lockfile, puis
   dart run build_runner build --delete-conflicting-outputs et
   dart run drift_dev make-migrations.
5. Importer le fichier d'étapes généré avant la directive part, puis
   implémenter from1To2 avec m.createTable(schema.passeurs) et
   m.createTable(schema.routes). Conserver jets et ses données.
6. Ajouter les adaptateurs Drift et les tests d'intégrité et de migration.
   Remplacer les adaptateurs en mémoire dans injection.dart seulement après
   validation.
7. Exécuter dart format ., puis les six contrôles du README.
8. Versionner uniquement les fichiers générés par les outils officiels et
   vérifier qu'aucun instantané déjà fusionné n'a changé.

Les tables candidates ne comportent pas encore le souffle, le renom et le
rang du passeur : ces champs seront définis avec leurs valeurs initiales et
leurs contraintes officielles. Aucun résultat de migration n'est attesté.

Blocage : Flutter/Dart ne sont pas disponibles dans l'environnement
d'exécution de l'assistant. Ne pas fabriquer les instantanés ni les étapes
générées à la main.
