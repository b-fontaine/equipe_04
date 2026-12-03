import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/selecteur_de_role.dart';
import '../domain/regles/juger_traversee.dart';
import 'jugement_cubit.dart';

class JugementPage extends StatefulWidget {
  const JugementPage({super.key});

  @override
  State<JugementPage> createState() => _JugementPageState();
}

class _JugementPageState extends State<JugementPage> {
  final _eclat = TextEditingController(text: '11');
  final _bonus = TextEditingController(text: '6');
  final _peril = TextEditingController(text: '17');

  @override
  void dispose() {
    _eclat.dispose();
    _bonus.dispose();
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
          _champ(_bonus, 'Bonus total'),
          _champ(_peril, 'Péril'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => context.read<JugementCubit>().calculer(
              _eclat.text,
              _bonus.text,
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
