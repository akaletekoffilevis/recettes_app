import 'package:flutter/material.dart';

import '../models/recette.dart';

/// Écran de détail d'une recette.
///
/// Reçoit la recette en paramètre (passée via `arguments` de la route).
class DetailScreen extends StatelessWidget {
  final Recette recette;

  const DetailScreen({super.key, required this.recette});

  /// Affiche une section avec un titre, pour les ingrédients ou les étapes.
  Widget _titreSection(BuildContext context, String texte) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(texte, style: Theme.of(context).textTheme.titleLarge),
    );
  }

  /// Partie colorée avec l'emoji et le badge de durée.
  Widget _enTete(BuildContext context) {
    return Stack(
      children: [
        // Fond coloré avec l'emoji au centre.
        Container(
          height: 200,
          color: Color(recette.couleur),
          alignment: Alignment.center,
          child: Text(recette.emoji, style: const TextStyle(fontSize: 80)),
        ),
        // Badge avec la durée en bas à droite.
        Positioned(
          right: 16,
          bottom: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.schedule, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${recette.duree} min',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Contenu détaillé (description, ingrédients, étapes).
  Widget _contenu(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nom et catégorie.
          Text(recette.nom, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Chip(
            label: Text(recette.categorie),
            backgroundColor: Color(recette.couleur).withValues(alpha: 0.2),
          ),
          const SizedBox(height: 12),
          Text(recette.description),
          // Ingrédients.
          _titreSection(context, 'Ingrédients'),
          for (final ingredient in recette.ingredients)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(ingredient)),
                ],
              ),
            ),
          // Étapes de préparation.
          _titreSection(context, 'Préparation'),
          for (var i = 0; i < recette.etapes.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(radius: 12, child: Text('${i + 1}')),
                  const SizedBox(width: 10),
                  Expanded(child: Text(recette.etapes[i])),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recette.nom)),
      body: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final estTablette = constraints.maxWidth > 600;
            // Sur tablette : image à gauche, contenu à droite.
            if (estTablette) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 320, child: _enTete(context)),
                  Expanded(child: _contenu(context)),
                ],
              );
            }
            // Sur mobile : image en haut, contenu en dessous.
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _enTete(context),
                _contenu(context),
              ],
            );
          },
        ),
      ),
    );
  }
}
