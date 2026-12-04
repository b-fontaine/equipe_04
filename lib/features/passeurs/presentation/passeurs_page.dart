import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/selecteur_de_role.dart';
import '../domain/entities/passeur.dart';
import 'passeurs_cubit.dart';

class PasseursPage extends StatefulWidget {
  const PasseursPage({super.key});

  @override
  State<PasseursPage> createState() => _PasseursPageState();
}

class _PasseursPageState extends State<PasseursPage> {
  final _pseudo = TextEditingController();
  final _voie = TextEditingController(text: 'veneur');
  final _proprietaire = TextEditingController(text: 'pseudo-demo-1');

  @override
  void dispose() {
    _pseudo.dispose();
    _voie.dispose();
    _proprietaire.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasseursCubit>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registre des passeurs'),
        actions: const [SelecteurDeRole()],
      ),
      body: ListView(
        padding: const .all(16),
        children: [
          const Text('Prototype en mémoire — données fictives uniquement.'),
          const Text('Meneur = futur greffier ; joueur = futur passeur.'),
          TextField(
            key: const Key('pseudonyme'),
            controller: _pseudo,
            decoration: const InputDecoration(labelText: 'Pseudonyme fictif'),
          ),
          TextField(
            controller: _voie,
            decoration: const InputDecoration(labelText: 'Code de voie'),
          ),
          TextField(
            controller: _proprietaire,
            decoration: const InputDecoration(labelText: 'Propriétaire fictif'),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () async {
              await cubit.inscrire(
                _pseudo.text,
                _voie.text,
                _proprietaire.text,
              );
              if (mounted && cubit.state.erreur == null) _pseudo.clear();
            },
            child: const Text('Inscrire'),
          ),
          OutlinedButton(
            onPressed: () => _importerCsv(cubit),
            child: const Text('Importer un CSV'),
          ),
          const SizedBox(height: 16),
          BlocBuilder<PasseursCubit, PasseursState>(
            builder: (context, state) => Column(
              crossAxisAlignment: .start,
              children: [
                if (state.erreur case final erreur?) Text(erreur),
                if (state.rapport case final rapport?) ...[
                  Text('Lignes importées : ${rapport.importees}'),
                  Text('Lignes rejetées : ${rapport.rejets.length}'),
                  for (final rejet in rapport.rejets)
                    Text('Ligne ${rejet.ligne} : ${rejet.motif}'),
                ],
                if (state.fiches.isEmpty)
                  const Text('Aucun passeur enregistré.'),
                for (final fiche in state.fiches)
                  Card(
                    child: ListTile(
                      title: Text(fiche.pseudonyme),
                      subtitle: Text(fiche.voie),
                      trailing: Row(
                        mainAxisSize: .min,
                        children: [
                          IconButton(
                            tooltip: 'Modifier',
                            onPressed: () => _modifier(cubit, fiche),
                            icon: const Icon(Icons.edit),
                          ),
                          IconButton(
                            tooltip: 'Supprimer',
                            onPressed: () => _supprimer(cubit, fiche),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _importerCsv(PasseursCubit cubit) async {
    try {
      final resultat = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
        allowMultiple: false,
        withData: true,
      );
      if (!mounted || resultat == null) return;
      final fichier = resultat.files.single;
      final octets = fichier.bytes;
      if (fichier.size > 1024 * 1024 || octets == null) {
        cubit.signalerErreurImport('Fichier illisible ou trop volumineux.');
        return;
      }
      await cubit.importer(utf8.decode(octets));
    } catch (erreur) {
      if (mounted) cubit.signalerErreurImport('Lecture du CSV impossible.');
    }
  }

  Future<void> _modifier(PasseursCubit cubit, Passeur fiche) async {
    final pseudo = await showDialog<String>(
      context: context,
      builder: (_) => _ModifierDialog(fiche.pseudonyme),
    );
    if (pseudo != null && mounted) await cubit.modifier(fiche.id, pseudo);
  }

  Future<void> _supprimer(PasseursCubit cubit, Passeur fiche) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer la fiche ?'),
        content: Text(fiche.pseudonyme),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
    if (confirme == true && mounted) await cubit.supprimer(fiche.id);
  }
}

class _ModifierDialog extends StatefulWidget {
  const _ModifierDialog(this.pseudonyme);

  final String pseudonyme;

  @override
  State<_ModifierDialog> createState() => _ModifierDialogState();
}

class _ModifierDialogState extends State<_ModifierDialog> {
  late final _controller = TextEditingController(text: widget.pseudonyme);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Modifier le pseudonyme'),
    content: TextField(
      key: const Key('nouveau_pseudonyme'),
      controller: _controller,
      decoration: const InputDecoration(labelText: 'Pseudonyme fictif'),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Annuler'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _controller.text),
        child: const Text('Enregistrer'),
      ),
    ],
  );
}
