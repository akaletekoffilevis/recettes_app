import 'package:flutter_test/flutter_test.dart';

import 'package:recettes_app/main.dart';

void main() {
  testWidgets('L\'écran d\'accueil affiche les recettes', (tester) async {
    // Lance l'application et dessine un premier écran.
    await tester.pumpWidget(const RecettesApp());

    // Le titre de l'application est visible.
    expect(find.text('Mes Recettes'), findsOneWidget);

    // Au moins une recette de démonstration est affichée.
    expect(find.text('Pâtes à la tomate'), findsOneWidget);

    // Le champ de recherche est présent.
    expect(find.text('Rechercher une recette...'), findsOneWidget);
  });
}
