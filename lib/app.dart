// Racine de l'interface : thème, cubits partagés et page d'accueil.
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection.dart';
import 'core/presentation/role_cubit.dart';
import 'features/jets/presentation/jets_cubit.dart';
import 'features/jets/presentation/jets_page.dart';
import 'features/passeurs/presentation/passeurs_cubit.dart';
import 'features/passeurs/presentation/passeurs_page.dart';
import 'features/routes/presentation/routes_cubit.dart';
import 'features/routes/presentation/routes_page.dart';
import 'features/traversees/presentation/jugement_cubit.dart';
import 'features/traversees/presentation/jugement_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<RoleCubit>()),
        BlocProvider(create: (_) => sl<JetsCubit>()..charger()),
      ],
      child: MaterialApp(
        title: 'CendrePass',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigo)),
        // Libellés internes de Material (boutons, infobulles, dates) en français.
        locale: const Locale('fr', 'FR'),
        supportedLocales: const [Locale('fr', 'FR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: const JetsPage(),
        routes: {
          '/passeurs': (_) => BlocProvider(
            create: (_) => sl<PasseursCubit>()..charger(),
            child: const PasseursPage(),
          ),
          '/routes': (_) => BlocProvider(
            create: (_) => sl<RoutesCubit>()..charger(),
            child: const RoutesPage(),
          ),
          '/jugement': (_) => BlocProvider(
            create: (_) => sl<JugementCubit>(),
            child: const JugementPage(),
          ),
        },
      ),
    );
  }
}
