# Migration du registre — version 2

La version 2 ajoute les cinq tables métier voie, passeur, saison, route et traversee.
La table jets de la version 1 est conservée. Les clés étrangères sont activées à
l'ouverture et les quatre voies officielles sont initialisées sans doublon.

Les instantanés et les étapes de migration ont été générés par drift_dev dans
GitHub Actions. Aucun instantané v1 n'a été modifié manuellement.

## Vérification

Sur la branche, exécuter :

```sh
flutter pub get --enforce-lockfile
dart run build_runner build --delete-conflicting-outputs
dart run drift_dev make-migrations
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

Le contrôle des instantanés a réussi avant les corrections de formatage.
La génération et le formatage ciblé ont réussi (run 47294183940).
La CI du commit généré demandait une action (run 47294455931, aucun job).
La validation complète de la migration et des tests de persistance reste requise.

Le dépôt des passeurs est raccordé à SQLite ; les routes restent en mémoire.
Ne pas fusionner avant CI verte et revue humaine.
