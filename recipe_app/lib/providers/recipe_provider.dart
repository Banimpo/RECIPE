import 'package:flutter/foundation.dart';
import '../data/recipe_repository.dart';
import '../models/recipe.dart';

/// État global des recettes : chargement, recherche, filtre par
/// catégorie, favoris et ajout de nouvelles recettes via le formulaire.
class RecipeProvider extends ChangeNotifier {
  RecipeProvider({RecipeRepository? repository})
      : _repository = repository ?? RecipeRepository();

  final RecipeRepository _repository;

  List<Recipe> _recipes = [];
  final Set<String> _favoriteIds = {};

  String _searchQuery = '';
  String _selectedCategory = 'Toutes';

  bool _isLoading = true;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<Recipe> get allRecipes => List.unmodifiable(_recipes);

  /// Liste des catégories disponibles, calculée à partir des données
  /// (jamais codée en dur dans un widget).
  List<String> get categories {
    final set = <String>{'Toutes', ..._recipes.map((r) => r.category)};
    return set.toList();
  }

  /// Recettes filtrées par recherche texte + catégorie sélectionnée.
  List<Recipe> get filteredRecipes {
    return _recipes.where((recipe) {
      final matchesQuery = _searchQuery.isEmpty ||
          recipe.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          recipe.category.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == 'Toutes' || recipe.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<Recipe> get favoriteRecipes =>
      _recipes.where((r) => _favoriteIds.contains(r.id)).toList();

  bool isFavorite(String id) => _favoriteIds.contains(id);

  Recipe? recipeById(String id) {
    try {
      return _recipes.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> loadRecipes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _recipes = await _repository.loadRecipes();
    } catch (e) {
      _errorMessage = "Impossible de charger les recettes : $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  /// Ajoute une recette créée depuis le formulaire (AddRecipeScreen).
  void addRecipe(Recipe recipe) {
    _recipes = [recipe, ..._recipes];
    notifyListeners();
  }
}
