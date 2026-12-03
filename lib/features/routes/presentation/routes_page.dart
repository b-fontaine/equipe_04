import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/presentation/selecteur_de_role.dart';
import 'routes_cubit.dart';

class RoutesPage extends StatefulWidget {
  const RoutesPage({super.key});

  @override
  State<RoutesPage> createState() => _RoutesPageState();
}

class _RoutesPageState extends State<RoutesPage> {
  final _nom = TextEditingController();
  final _nature = TextEditingController(text: 'bete');
  final _peril = TextEditingController(text: '17');
  final _usure = TextEditingController(text: '2');
  final _renom = TextEditingController(text: '3');

  @override
  void dispose() {
    _nom.dispose();
    _nature.dispose();
    _peril.dispose();
    _usure.dispose();
    _renom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RoutesCubit>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Routes du comptoir'),
        actions: const [SelecteurDeRole()],
      ),
      body: ListView(
        padding: const .all(16),
        children: [
          const Text('Prototype en mémoire — données fictives uniquement.'),
          const Text('Meneur = futur greffier ; joueur = futur passeur.'),
          TextField(
            key: const Key('nom_route'),
            controller: _nom,
            decoration: const InputDecoration(labelText: 'Nom de la route'),
          ),
          _champ(_nature, 'Nature du péril'),
          _champ(_peril, 'Péril', numerique: true),
          _champ(_usure, 'Usure du souffle', numerique: true),
          _champ(_renom, 'Renom promis', numerique: true),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () async {
              await cubit.ouvrir(
                nom: _nom.text,
                nature: _nature.text,
                peril: _peril.text,
                usure: _usure.text,
                renom: _renom.text,
              );
              if (mounted && cubit.state.erreur == null) _nom.clear();
            },
            child: const Text('Ouvrir la route'),
          ),
          const SizedBox(height: 16),
          BlocBuilder<RoutesCubit, RoutesState>(
            builder: (context, state) => Column(
              crossAxisAlignment: .start,
              children: [
                if (state.erreur case final erreur?) Text(erreur),
                if (state.routes.isEmpty)
                  const Text('Aucune route ouverte.'),
                for (final route in state.routes)
                  Card(
                    child: ListTile(
                      title: Text(route.nom),
                      subtitle: Text(
                        '${route.nature} · Péril ${route.peril} · '
                        'Usure ${route.usure} · Renom ${route.renomPromis}',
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

  Widget _champ(
    TextEditingController controleur,
    String libelle, {
    bool numerique = false,
  }) => TextField(
    controller: controleur,
    decoration: InputDecoration(labelText: libelle),
    keyboardType: numerique ? TextInputType.number : TextInputType.text,
  );
}
