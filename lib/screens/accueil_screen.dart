import 'package:flutter/material.dart';

import '../data/recettes_data.dart';
import '../models/recette.dart';
import '../widgets/barre_recherche.dart';
import '../widgets/etat_vide.dart';
import '../widgets/recette_card.dart';

/// Écran d'accueil : liste des recettes avec recherche et filtres.
class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  // Données de l'application (jamais hardcodées dans les widgets).
  final List<Recette> _recettes = List.of(recettesExemple);

  // Liste des catégories proposées dans les filtres.
  static const _categories = ['Toutes', 'Entrée', 'Plat', 'Dessert', 'Petit-déjeuner'];

  String _recherche = '';
  String _categorie = _categories.first;

  /// Renvoie les recettes filtrées selon la recherche et la catégorie.
  List<Recette> get _recettesFiltrees {
    return _recettes.where((recette) {
      // Filtre par catégorie.
      final correspondCategorie =
          _categorie == 'Toutes' || recette.categorie == _categorie;

      // Filtre par texte de recherche (nom ou catégorie).
      final texte = _recherche.toLowerCase();
      final correspondTexte = _recherche.isEmpty ||
          recette.nom.toLowerCase().contains(texte) ||
          recette.categorie.toLowerCase().contains(texte);

      return correspondCategorie && correspondTexte;
    }).toList();
  }

  /// Ouvre l'écran d'ajout et récupère la nouvelle recette si elle est créée.
  Future<void> _ouvrirAjout() async {
    final nouvelleRecette = await Navigator.pushNamed(context, '/ajout');
    if (nouvelleRecette != null && mounted) {
      setState(() => _recettes.add(nouvelleRecette as Recette));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recette ajoutée avec succès !')),
      );
    }
  }

  /// Demande confirmation puis supprime la recette (appui long sur la carte).
  Future<void> _supprimerRecette(Recette recette) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer la recette ?'),
        content: Text('Voulez-vous vraiment supprimer « ${recette.nom} » ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmation == true && mounted) {
      setState(() => _recettes.remove(recette));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recette supprimée')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final recettesFiltrees = _recettesFiltrees;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Recettes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Réglages',
            onPressed: () => Navigator.pushNamed(context, '/reglages'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Recherche + filtres.
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                BarreRecherche(
                  onChanged: (valeur) =>
                      setState(() => _recherche = valeur.trim()),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final categorie in _categories)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(categorie),
                            selected: _categorie == categorie,
                            onSelected: (_) =>
                                setState(() => _categorie = categorie),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Liste des recettes (responsive : grille sur tablette, liste sur mobile).
          Expanded(
            child: recettesFiltrees.isEmpty
                ? const EtatVide()
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final estTablette = constraints.maxWidth > 600;
                      if (estTablette) {
                        return GridView.builder(
                          padding: const EdgeInsets.all(16),
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 240,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: recettesFiltrees.length,
                          itemBuilder: (context, index) {
                            final recette = recettesFiltrees[index];
                            return RecetteCard(
                              recette: recette,
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/detail',
                                arguments: recette,
                              ),
                              onLongPress: () => _supprimerRecette(recette),
                            );
                          },
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: recettesFiltrees.length,
                        itemBuilder: (context, index) {
                          final recette = recettesFiltrees[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: RecetteCard(
                              recette: recette,
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/detail',
                                arguments: recette,
                              ),
                              onLongPress: () => _supprimerRecette(recette),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ouvrirAjout,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
    );
  }
}
