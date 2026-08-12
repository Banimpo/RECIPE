import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/recipe.dart';

/// Source de données unique pour les recettes.
///
/// Charge le fichier `assets/data/recipes.json` : c'est le SEUL endroit
/// de l'application qui connaît l'origine des données. Les écrans et
/// widgets ne font que consommer des objets [Recipe] fournis par
/// [RecipeProvider], jamais de texte codé en dur.
class RecipeRepository {
  static const String _assetPath = 'assets/data/recipes.json';

  Future<List<Recipe>> loadRecipes() async {
    final String raw = await rootBundle.loadString(_assetPath);
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
