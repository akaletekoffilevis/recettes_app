import 'package:flutter/material.dart';

import 'models/recette.dart';
import 'screens/accueil_screen.dart';
import 'screens/ajout_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/reglages_screen.dart';

/// Point d'entrée de l'application.
void main() {
  runApp(const RecettesApp());
}

/// Widget racine : gère le thème clair/sombre et les routes nommées.
class RecettesApp extends StatefulWidget {
  const RecettesApp({super.key});

  @override
  State<RecettesApp> createState() => _RecettesAppState();
}

class _RecettesAppState extends State<RecettesApp> {
  /// C'est un simple booléen qui indique si le thème sombre est actif.
  bool _modeSombre = false;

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
              onChangementTheme: (valeur) =>
                  setState(() => _modeSombre = valeur),
            ),
      },
    );
  }
}
