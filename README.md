# 🍽️ Recettes App

Application Flutter multi-écrans sur le thème de la **cuisine**, réalisée dans le cadre d'un projet d'apprentissage.

Elle permet de consulter une liste de recettes, de les rechercher et filtrer par catégorie, de voir le détail d'une recette et d'en ajouter de nouvelles via un formulaire validé.

## ✨ Fonctionnalités

- 🏠 **Écran d'accueil** : liste des recettes avec **recherche** par texte, **filtrage** par catégorie et **suppression** d'une recette (appui long + confirmation)
- 📖 **Écran de détail** : affiche les ingrédients et les étapes de préparation (passage de paramètres via la navigation)
- ➕ **Écran formulaire** : ajout d'une recette avec **validation** de 4 champs
- 🌙 **Écran réglages** : bascule entre **thème clair et sombre** (choix sauvegardé entre les lancements)

## 📱 Écrans

| Écran | Route | Description |
|-------|-------|-------------|
| Accueil | `/` | Liste + recherche + filtres + suppression (liste sur mobile, grille sur tablette) |
| Détail | `/detail` | Détail d'une recette (reçoit la recette en paramètre) |
| Ajout | `/ajout` | Formulaire validé (nom, catégorie, durée, ingrédients) |
| Réglages | `/reglages` | Bascule du thème clair/sombre (sauvegardé) |

## 🛠️ Exigences techniques couvertes

- ✅ **4 écrans distincts** et **routes nommées** (navigateur standard)
- ✅ **8+ widgets différents** : `ListView`, `GridView`, `Stack`, `Card`, `TextField`, `TextFormField`, `DropdownButtonFormField`, `FilterChip`, `SwitchListTile`, `AlertDialog`, `FloatingActionButton`, etc.
- ✅ **3 widgets réutilisables** dans `lib/widgets/` : `RecetteCard`, `BarreRecherche`, `EtatVide`
- ✅ **Responsive** : `LayoutBuilder` pour passer d'une liste à une grille sur tablette (accueil) et d'un affichage vertical à deux colonnes (détail)
- ✅ **Séparation UI / données** : les données sont dans `lib/models/` et `lib/data/`, aucun widget ne contient de données en dur
- ✅ **Bonus** : suppression d'une recette (appui long + `AlertDialog`) et thème **sauvegardé** sur l'appareil (`shared_preferences`)

## 📂 Structure du projet

```
lib/
├── main.dart               # Point d'entrée : thème + routes nommées
├── models/
│   └── recette.dart        # Modèle de données d'une recette
├── data/
│   └── recettes_data.dart  # Recettes d'exemple
├── screens/
│   ├── accueil_screen.dart # Liste + recherche + filtres
│   ├── detail_screen.dart  # Détail d'une recette
│   ├── ajout_screen.dart   # Formulaire avec validation
│   └── reglages_screen.dart# Thème clair/sombre
└── widgets/
    ├── recette_card.dart   # Carte réutilisable
    ├── barre_recherche.dart# Champ de recherche réutilisable
    └── etat_vide.dart      # État vide réutilisable

test/
└── app_test.dart           # Tests (navigation, recherche, formulaire, thème)
```

## 🚀 Installation et lancement

**Prérequis** : [Flutter SDK](https://docs.flutter.dev/get-started/install) installé (version stable récente).

```bash
# 1. Récupérer le projet
git clone https://github.com/akaletekoffilevis/recettes_app.git
cd recettes_app

# 2. Récupérer les dépendances
flutter pub get

# 3. Lancer sur un appareil connecté (ou un émulateur)
flutter run

# 3 bis. Pour tester sur une cible précise
flutter run -d android   # ou ios, web, linux...
```

## 🧪 Tests

```bash
flutter analyze   # Vérifie le code (aucune erreur)
flutter test      # Lance les 13 tests (accueil, navigation, recherche, formulaire, suppression, thème)
```

Les tests couvrent :
- L'affichage des recettes sur l'accueil
- La recherche et le filtrage par catégorie
- La navigation vers le détail et le retour
- La validation du formulaire (champs vides, durée invalide, ajout réussi)
- La suppression d'une recette (confirmation et annulation)
- La bascule du thème clair/sombre

## 📸 Captures d'écran

### Mobile

| Accueil (liste + recherche) | Détail d'une recette | Ajout (formulaire) |
|:---:|:---:|:---:|
| <img src="screenshots/accueil_mobile.png" width="200"> | <img src="screenshots/detail_mobile.png" width="200"> | <img src="screenshots/ajout_mobile.png" width="200"> |

| Réglages (thème) | Accueil en thème sombre |
|:---:|:---:|
| <img src="screenshots/reglages_mobile.png" width="200"> | <img src="screenshots/accueil_sombre_mobile.png" width="200"> |

### Tablette (adaptation responsive)

| Accueil (grille) | Détail (deux colonnes) |
|:---:|:---:|
| <img src="screenshots/accueil_tablette.png" width="400"> | <img src="screenshots/detail_tablette.png" width="400"> |
## 📄 Licence

Projet d'apprentissage personnel.

## Licence

DistribuÃ© sous licence **MIT**. Voir le fichier [LICENSE](LICENSE).
