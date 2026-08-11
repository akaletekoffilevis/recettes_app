import 'package:flutter/material.dart';

/// Champ de recherche réutilisable.
///
/// Il appelle [onChanged] à chaque frappe pour filtrer la liste.
class BarreRecherche extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const BarreRecherche({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Rechercher une recette...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}
