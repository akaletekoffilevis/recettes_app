import 'package:flutter/material.dart';

/// Écran d'état vide réutilisable.
///
/// Affiché quand la recherche ou le filtre ne renvoie aucun résultat.
class EtatVide extends StatelessWidget {
  const EtatVide({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off,
              size: 64, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 12),
          const Text('Aucune recette trouvée'),
          const SizedBox(height: 4),
          Text(
            'Essayez un autre mot-clé ou une autre catégorie.',
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
