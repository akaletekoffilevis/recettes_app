import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/recette.dart';
import 'screens/accueil_screen.dart';
import 'screens/ajout_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/reglages_screen.dart';

/// Point d'entrée de l'application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Recharge le choix de thème sauvegardé sur l'appareil.
  final preferences = await SharedPreferences.getInstance();
  final modeSombre = preferences.getBool('modeSombre') ?? false;
  runApp(RecettesApp(modeSombreInitial: modeSombre));
}

/// Widget racine : gère le thème clair/sombre et les routes nommées.
class RecettesApp extends StatefulWidget {
  /// Thème au démarrage (rechargé depuis la sauvegarde).
  final bool modeSombreInitial;

  const RecettesApp({super.key, this.modeSombreInitial = false});

  @override
  State<RecettesApp> createState() => _RecettesAppState();
}

class _RecettesAppState extends State<RecettesApp> {
  /// C'est un simple booléen qui indique si le thème sombre est actif.
  late bool _modeSombre;

  @override
  void initState() {
    super.initState();
    _modeSombre = widget.modeSombreInitial;
  }

  /// Change le thème et sauvegarde le choix pour la prochaine ouverture.
  void _changerTheme(bool valeur) {
    setState(() => _modeSombre = valeur);
    SharedPreferences.getInstance().then(
      (preferences) => preferences.setBool('modeSombre', valeur),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mes Recettes',
      debugShowCheckedModeBanner: false,
      // Choix du thème selon le réglage.
      themeMode: _modeSombre ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      // Route initiale : l'écran d'accueil.
      initialRoute: '/',
      // Les routes nommées de l'application.
      routes: {
        '/': (context) => const AccueilScreen(),
        '/detail': (context) => DetailScreen(
              // La recette est reçue en paramètre de la route.
              recette: ModalRoute.of(context)!.settings.arguments as Recette,
            ),
        '/ajout': (context) => const AjoutScreen(),
        '/reglages': (context) => ReglagesScreen(
              modeSombre: _modeSombre,
              onChangementTheme: _changerTheme,
            ),
      },
    );
  }
}
