import 'package:flutter/material.dart';

/// Écran réglages : bascule entre le thème clair et le thème sombre.
///
/// Reçoit l'état actuel [modeSombre] et le moyen de le changer
/// ([onChangementTheme]).
class ReglagesScreen extends StatelessWidget {
  final bool modeSombre;
  final ValueChanged<bool> onChangementTheme;

  const ReglagesScreen({
    super.key,
    required this.modeSombre,
    required this.onChangementTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        children: [
          // Bascule du thème clair/sombre.
          SwitchListTile(
            secondary: Icon(
              modeSombre ? Icons.dark_mode : Icons.light_mode,
            ),
            title: const Text('Thème sombre'),
            subtitle: const Text('Changer l\'apparence de l\'application'),
            value: modeSombre,
            onChanged: onChangementTheme,
          ),
          const Divider(),
          // Informations sur l'application.
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('À propos'),
            subtitle: Text('Application de recettes réalisée avec Flutter'),
          ),
        ],
      ),
    );
  }
}
