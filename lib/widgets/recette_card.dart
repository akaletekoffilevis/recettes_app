import 'package:flutter/material.dart';

import '../models/recette.dart';

/// Carte réutilisable qui affiche une recette.
///
/// Utilisée dans la liste (ListView) et dans la grille (GridView).
class RecetteCard extends StatelessWidget {
  final Recette recette;

  /// Action appelée quand on tape sur la carte.
  final VoidCallback onTap;

  /// Action appelée quand on appuie longtemps sur la carte.
  final VoidCallback? onLongPress;

  const RecetteCard({
    super.key,
    required this.recette,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Partie colorée avec l'emoji de la recette.
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                color: Color(recette.couleur),
                alignment: Alignment.center,
                child: Text(recette.emoji, style: const TextStyle(fontSize: 56)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recette.nom,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.schedule,
                          size: 16, color: theme.colorScheme.primary),
                      const SizedBox(width: 4),
                      Text(
                        '${recette.duree} min',
                        style: theme.textTheme.bodySmall,
                      ),
                      const Spacer(),
                      Icon(Icons.arrow_forward_ios,
                          size: 16, color: theme.colorScheme.primary),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
