import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:recettes_app/main.dart';

void main() {
  /// Lance l'application avant chaque test.
  Future<void> lancerApplication(WidgetTester tester) async {
    // Simule une mémoire partagée vide (pour la sauvegarde du thème).
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const RecettesApp());
    await tester.pumpAndSettle();
  }

  group('Écran d\'accueil', () {
    testWidgets('affiche le titre et les recettes', (tester) async {
      await lancerApplication(tester);

      expect(find.text('Mes Recettes'), findsOneWidget);
      expect(find.text('Pâtes à la tomate'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('filtre les recettes par recherche', (tester) async {
      await lancerApplication(tester);

      await tester.enterText(find.byType(TextField), 'omelette');
      await tester.pump();

      expect(find.text('Omelette au fromage'), findsOneWidget);
      expect(find.text('Pâtes à la tomate'), findsNothing);
    });

    testWidgets('filtre les recettes par catégorie', (tester) async {
      await lancerApplication(tester);

      await tester.tap(find.text('Dessert'));
      await tester.pump();

      expect(find.text('Salade de fruits'), findsOneWidget);
      expect(find.text('Crêpes sucrées'), findsOneWidget);
      expect(find.text('Pâtes à la tomate'), findsNothing);
    });

    testWidgets('affiche un état vide quand aucun résultat', (tester) async {
      await lancerApplication(tester);

      await tester.enterText(find.byType(TextField), 'pizza');
      await tester.pump();

      expect(find.text('Aucune recette trouvée'), findsOneWidget);
    });
  });

  group('Navigation', () {
    testWidgets('ouvre l\'écran de détail en passant la recette', (tester) async {
      await lancerApplication(tester);

      await tester.tap(find.text('Pâtes à la tomate'));
      await tester.pumpAndSettle();

      // Le titre de l'AppBar est le nom de la recette.
      expect(find.widgetWithText(AppBar, 'Pâtes à la tomate'), findsOneWidget);
      // Les sections du détail sont affichées.
      expect(find.text('Ingrédients'), findsOneWidget);
      expect(find.text('Préparation'), findsOneWidget);
      // Les ingrédients de cette recette sont présents.
      expect(find.text('200g de pâtes'), findsOneWidget);
    });

    testWidgets('revient en arrière avec le bouton retour', (tester) async {
      await lancerApplication(tester);

      await tester.tap(find.text('Pâtes à la tomate'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(find.text('Mes Recettes'), findsOneWidget);
    });
  });

  group('Formulaire', () {
    testWidgets('affiche des erreurs quand les champs sont vides', (tester) async {
      await lancerApplication(tester);

      await tester.tap(find.text('Ajouter'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Enregistrer la recette'));
      await tester.pump();

      expect(find.text('Le nom est obligatoire'), findsOneWidget);
      expect(find.text('La durée doit être un nombre'), findsOneWidget);
      expect(find.text('Ajoutez au moins un ingrédient'), findsOneWidget);
    });

    testWidgets('ajoute une recette avec des champs valides', (tester) async {
      await lancerApplication(tester);

      await tester.tap(find.text('Ajouter'));
      await tester.pumpAndSettle();

      // Remplit les 3 champs de texte.
      await tester.enterText(find.byType(TextFormField).at(0), 'Pizza maison');
      await tester.enterText(find.byType(TextFormField).at(1), '30');
      await tester.enterText(find.byType(TextFormField).at(2), 'Pâte\nFromage');
      await tester.tap(find.text('Enregistrer la recette'));
      await tester.pumpAndSettle();

      // On revient à l'accueil avec un message de confirmation.
      expect(find.text('Recette ajoutée avec succès !'), findsOneWidget);
      expect(find.text('Mes Recettes'), findsOneWidget);
    });

    testWidgets('refuse une durée qui n\'est pas un nombre', (tester) async {
      await lancerApplication(tester);

      await tester.tap(find.text('Ajouter'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'Soupe');
      await tester.enterText(find.byType(TextFormField).at(1), 'trente');
      await tester.enterText(find.byType(TextFormField).at(2), 'Légumes');
      await tester.tap(find.text('Enregistrer la recette'));
      await tester.pump();

      expect(find.text('La durée doit être un nombre'), findsOneWidget);
    });
  });

  group('Suppression', () {
    testWidgets('supprime une recette après confirmation', (tester) async {
      await lancerApplication(tester);

      // Appui long sur la carte de la recette.
      await tester.longPress(find.text('Pâtes à la tomate'));
      await tester.pumpAndSettle();

      // La boîte de confirmation s'affiche, on confirme.
      expect(find.text('Supprimer la recette ?'), findsOneWidget);
      await tester.tap(find.text('Supprimer'));
      await tester.pumpAndSettle();

      expect(find.text('Pâtes à la tomate'), findsNothing);
      expect(find.text('Recette supprimée'), findsOneWidget);
    });

    testWidgets('ne supprime pas la recette si on annule', (tester) async {
      await lancerApplication(tester);

      await tester.longPress(find.text('Pâtes à la tomate'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Annuler'));
      await tester.pumpAndSettle();

      expect(find.text('Pâtes à la tomate'), findsOneWidget);
    });
  });

  group('Thème', () {
    testWidgets('bascule entre le thème clair et sombre', (tester) async {
      await lancerApplication(tester);

      // Vérifie que l'application démarre en thème clair.
      MaterialApp application =
          tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(application.themeMode, ThemeMode.light);

      // Ouvre les réglages.
      await tester.tap(find.byIcon(Icons.settings));
      await tester.pumpAndSettle();
      expect(find.text('Réglages'), findsOneWidget);

      // Active le thème sombre.
      await tester.tap(find.byType(SwitchListTile));
      await tester.pumpAndSettle();

      application = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(application.themeMode, ThemeMode.dark);
    });
  });
}
