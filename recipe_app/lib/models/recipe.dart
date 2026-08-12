/// Modèle de données immuable représentant une recette.
///
/// Toutes les données affichées dans l'UI proviennent de ce modèle,
/// lui-même alimenté par [RecipeRepository] (fichier JSON), afin de
/// respecter la séparation UI / données : aucun widget ne contient
/// de texte de recette codé en dur.
class Recipe {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final int prepTimeMinutes;
  final int servings;
  final String difficulty;
  final String description;
  final List<String> ingredients;
  final List<String> steps;

  const Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.prepTimeMinutes,
    required this.servings,
    required this.difficulty,
    required this.description,
    required this.ingredients,
    required this.steps,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String,
      prepTimeMinutes: json['prepTimeMinutes'] as int,
      servings: json['servings'] as int,
      difficulty: json['difficulty'] as String,
      description: json['description'] as String,
      ingredients: List<String>.from(json['ingredients'] as List),
      steps: List<String>.from(json['steps'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'imageUrl': imageUrl,
      'prepTimeMinutes': prepTimeMinutes,
      'servings': servings,
      'difficulty': difficulty,
      'description': description,
      'ingredients': ingredients,
      'steps': steps,
    };
  }
}
