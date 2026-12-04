import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/selecteur_de_role.dart';
import '../domain/regles/aptitudes_officielles.dart';
import '../domain/regles/juger_traversee.dart';
import 'jugement_cubit.dart';

class JugementPage extends StatefulWidget {
  const JugementPage({super.key});

  @override
  State<JugementPage> createState() => _JugementPageState();
}

class _JugementPageState extends State<JugementPage> {
  final _eclat = TextEditingController(text: '11');
  final _rang = TextEditingController(text: '1');
  Voie _voie = Voie.veneur;
  NaturePeril _nature = NaturePeril.bete;
  final _peril = TextEditingController(text: '17');

  @override
  void dispose() {
    _eclat.dispose();
    _rang.dispose();
    _peril.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CendrePass'),
        actions: const [SelecteurDeRole()],
      ),
      body: ListView(
        padding: const .all(16),
        children: [
          Text(
            'Jugement des traversées',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const Text('Prototype : règle 3 uniquement, données fictives.'),
          const Text('Meneur = futur greffier ; joueur = futur passeur.'),
          const SizedBox(height: 16),
          _champ(_eclat, 'Éclat de la lune (1 à 20)'),
          DropdownButton<Voie>(
            value: _voie,
            items: [
              for (final voie in Voie.values)
                DropdownMenuItem(value: voie, child: Text(voie.name)),
            ],
            onChanged: (voie) {
              if (voie != null) setState(() => _voie = voie);
            },
          ),
          DropdownButton<NaturePeril>(
            value: _nature,
            items: [
              for (final nature in NaturePeril.values)
                DropdownMenuItem(value: nature, child: Text(nature.name)),
            ],
            onChanged: (nature) {
              if (nature != null) setState(() => _nature = nature);
            },
          ),
          _champ(_rang, 'Rang (1 à 5)'),
          _champ(_peril, 'Péril'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => context.read<JugementCubit>().calculerAvecAptitude(
              _eclat.text,
              _voie,
              _nature,
              _rang.text,
              _peril.text,
            ),
            child: const Text('Calculer le jugement'),
          ),
          const SizedBox(height: 16),
          BlocBuilder<JugementCubit, JugementState>(
            builder: (context, state) {
              final resultat = state.resultat;
              final erreur = state.erreur;
              if (erreur != null) return Text(erreur);
              if (resultat == null) return const Text('Aucun calcul.');
              return Card(
                child: ListTile(
                  title: Text('Total : ${resultat.total}'),
                  subtitle: Text(
                    resultat.passage == Passage.tenue
                        ? 'Passage tenu'
                        : 'Passage rompu',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _champ(TextEditingController controleur, String libelle) {
    return Padding(
      padding: const .only(bottom: 8),
      child: TextField(
        controller: controleur,
        decoration: InputDecoration(labelText: libelle),
        keyboardType: TextInputType.number,
      ),
    );
  }
}
