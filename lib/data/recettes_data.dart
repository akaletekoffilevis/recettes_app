import '../models/recette.dart';

/// Liste des recettes de démonstration.
///
/// Toutes les données sont regroupées ici, à part des widgets.
/// Chaque recette a une couleur propre affichée dans les cartes.
const List<Recette> recettesExemple = [
  Recette(
    nom: 'Pâtes à la tomate',
    categorie: 'Plat',
    emoji: '🍝',
    description:
        'Un plat simple et rapide, parfait pour un repas du soir gourmand.',
    duree: 20,
    couleur: 0xFFE53935,
    ingredients: ['200g de pâtes', 'Une boîte de tomates concassées', '1 oignon', '2 cuillères d\'huile d\'olive'],
    etapes: [
      'Faire cuire les pâtes dans de l\'eau bouillante salée.',
      'Faire revenir l\'oignon émincé dans l\'huile d\'olive.',
      'Ajouter les tomates et laisser mijoter 10 minutes.',
      'Mélanger la sauce avec les pâtes et servir chaud.',
    ],
  ),
  Recette(
    nom: 'Salade de fruits',
    categorie: 'Dessert',
    emoji: '🍎',
    description: 'Une salade fraîche et colorée, idéale pour le goûter.',
    duree: 10,
    couleur: 0xFF43A047,
    ingredients: ['1 pomme', '1 banane', '1 orange', 'Quelques fraises'],
    etapes: [
      'Laver et éplucher les fruits.',
      'Couper les fruits en petits morceaux.',
      'Mélanger le tout dans un grand bol.',
      'Servir bien frais.',
    ],
  ),
  Recette(
    nom: 'Omelette au fromage',
    categorie: 'Petit-déjeuner',
    emoji: '🍳',
    description: 'Une omelette moelleuse, parfaite pour bien démarrer la journée.',
    duree: 10,
    couleur: 0xFFF9A825,
    ingredients: ['3 œufs', '50g de fromage râpé', 'Un peu de sel et de poivre'],
    etapes: [
      'Battre les œufs avec le sel et le poivre.',
      'Verser dans une poêle chaude et beurrée.',
      'Ajouter le fromage râpé et plier en deux.',
      'Servir dès que l\'omelette est dorée.',
    ],
  ),
  Recette(
    nom: 'Poulet rôti',
    categorie: 'Plat',
    emoji: '🍗',
    description: 'Un poulet doré et tendre, très simple à réussir.',
    duree: 60,
    couleur: 0xFF8D6E63,
    ingredients: ['1 poulet entier', '2 gousses d\'ail', 'Thym', 'Sel et poivre'],
    etapes: [
      'Préchauffer le four à 200°C.',
      'Badigeonner le poulet d\'huile et d\'ail.',
      'Enfourner pendant 50 minutes en arrosant régulièrement.',
      'Laisser reposer 5 minutes avant de découper.',
    ],
  ),
  Recette(
    nom: 'Crêpes sucrées',
    categorie: 'Dessert',
    emoji: '🥞',
    description: 'Des crêpes fines et légères pour toute la famille.',
    duree: 25,
    couleur: 0xFFFB8C00,
    ingredients: ['250g de farine', '3 œufs', '50cl de lait', '1 pincée de sel'],
    etapes: [
      'Mélanger la farine avec les œufs et le lait.',
      'Laisser reposer la pâte 30 minutes.',
      'Cuire chaque crêpe dans une poêle chaude.',
      'Garnir selon votre envie : sucre, chocolat, confiture.',
    ],
  ),
  Recette(
    nom: 'Soupe de légumes',
    categorie: 'Entrée',
    emoji: '🥣',
    description: 'Une soupe réconfortante, pleine de vitamines.',
    duree: 35,
    couleur: 0xFF66BB6A,
    ingredients: ['2 carottes', '1 poireau', '1 pomme de terre', '1 cube de bouillon'],
    etapes: [
      'Éplucher et couper tous les légumes.',
      'Mettre les légumes dans une grande casserole.',
      'Ajouter le bouillon et l\'eau, cuire 25 minutes.',
      'Mixer jusqu\'à obtenir une texture lisse.',
    ],
  ),
];
