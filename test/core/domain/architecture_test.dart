import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('le domaine ne tire pas directement de hasard', () {
    final fichiers = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) {
          final chemin = f.path.replaceAll(Platform.pathSeparator, '/');
          return chemin.contains('/domain/') && chemin.endsWith('.dart');
        })
        .toList();
    expect(fichiers, isNotEmpty);

    final interdits = <String>[];
    final importHasard = RegExp(r'''\bimport\s+['"]dart:math['"]''');
    for (final fichier in fichiers) {
      if (importHasard.hasMatch(fichier.readAsStringSync())) {
        interdits.add(fichier.path);
      }
    }
    expect(interdits, isEmpty, reason: 'Injecter une source de hasard.');
  });
}
