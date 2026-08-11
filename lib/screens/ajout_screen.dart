import 'package:flutter/material.dart';

import '../models/recette.dart';

/// Écran formulaire : ajouter une nouvelle recette.
///
/// Contient 4 champs avec validation. Quand la recette est valide,
/// l'écran se ferme et renvoie la recette créée via `Navigator.pop`.
class AjoutScreen extends StatefulWidget {
  const AjoutScreen({super.key});

  @override
  State<AjoutScreen> createState() => _AjoutScreenState();
}

class _AjoutScreenState extends State<AjoutScreen> {
  // Contrôleurs de champs (permettent de lire le texte saisi).
  final _formulaire = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _ingredientsController = TextEditingController();

  String _categorie = 'Plat';
  String _duree = '';

  @override
  void dispose() {
    _nomController.dispose();
    _ingredientsController.dispose();
    super.dispose();
  }

  /// Valide le formulaire, crée la recette et la renvoie à l'écran d'accueil.
  void _enregistrer() {
    if (!_formulaire.currentState!.validate()) return;

    // Sépare la liste d'ingrédients (un par ligne) en liste Dart.
    final ingredients = _ingredientsController.text
        .split('\n')
        .map((ligne) => ligne.trim())
        .where((ligne) => ligne.isNotEmpty)
        .toList();

    final recette = Recette(
      nom: _nomController.text.trim(),
      categorie: _categorie,
      emoji: '🍽️',
      description: 'Une recette maison ajoutée depuis l\'application.',
      duree: int.parse(_duree),
      couleur: 0xFFEF6C00,
      ingredients: ingredients,
      etapes: const ['Suivre votre propre méthode de préparation !'],
    );

    // Ferme l'écran en renvoyant la nouvelle recette.
    Navigator.pop(context, recette);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter une recette')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formulaire,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Champ 1 : nom de la recette (obligatoire).
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom de la recette',
                  prefixIcon: Icon(Icons.restaurant),
                ),
                validator: (valeur) {
                  if (valeur == null || valeur.trim().isEmpty) {
                    return 'Le nom est obligatoire';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Champ 2 : catégorie (obligatoire).
              DropdownButtonFormField<String>(
                initialValue: _categorie,
                decoration: const InputDecoration(
                  labelText: 'Catégorie',
                  prefixIcon: Icon(Icons.category),
                ),
                items: const [
                  DropdownMenuItem(value: 'Entrée', child: Text('Entrée')),
                  DropdownMenuItem(value: 'Plat', child: Text('Plat')),
                  DropdownMenuItem(value: 'Dessert', child: Text('Dessert')),
                  DropdownMenuItem(
                      value: 'Petit-déjeuner', child: Text('Petit-déjeuner')),
                ],
                onChanged: (valeur) => setState(() => _categorie = valeur!),
              ),
              const SizedBox(height: 16),

              // Champ 3 : durée en minutes (nombre obligatoire).
              TextFormField(
                keyboardType: TextInputType.number,
                onChanged: (valeur) => _duree = valeur.trim(),
                decoration: const InputDecoration(
                  labelText: 'Durée (en minutes)',
                  prefixIcon: Icon(Icons.timer),
                ),
                validator: (valeur) {
                  final nombre = int.tryParse(valeur ?? '');
                  if (nombre == null) {
                    return 'La durée doit être un nombre';
                  }
                  if (nombre <= 0) {
                    return 'La durée doit être supérieure à 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Champ 4 : ingrédients (un par ligne, obligatoire).
              TextFormField(
                controller: _ingredientsController,
                minLines: 3,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'Ingrédients (un par ligne)',
                  prefixIcon: Icon(Icons.shopping_basket),
                  alignLabelWithHint: true,
                ),
                validator: (valeur) {
                  if (valeur == null || valeur.trim().isEmpty) {
                    return 'Ajoutez au moins un ingrédient';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Bouton d'enregistrement.
              FilledButton.icon(
                onPressed: _enregistrer,
                icon: const Icon(Icons.save),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Enregistrer la recette'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
