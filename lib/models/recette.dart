/// Modèle de données d'une recette.
///
/// C'est un simple objet qui stocke toutes les informations d'une recette.
/// Il ne contient aucun widget : c'est la séparation UI / données.
class Recette {
  final String nom;
  final String categorie;
  final String emoji;
  final String description;

  /// Durée de préparation en minutes.
  final int duree;

  /// Couleur d'affichage (valeur d'un int, ex: 0xFFE53935).
  final int couleur;

  final List<String> ingredients;
  final List<String> etapes;

  const Recette({
    required this.nom,
    required this.categorie,
    required this.emoji,
    required this.description,
    required this.duree,
    required this.couleur,
    required this.ingredients,
    required this.etapes,
  });
}
