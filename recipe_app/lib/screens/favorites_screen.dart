import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_card.dart';

/// Écran 4 : Mes favoris. Illustre GridView + réutilisation du même
/// RecipeCard que l'écran Liste, alimenté par le même RecipeProvider.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: Consumer<RecipeProvider>(
        builder: (context, provider, _) {
          final favorites = provider.favoriteRecipes;

          if (favorites.isEmpty) {
            return const EmptyState(
              icon: Icons.favorite_border,
              title: 'Aucun favori pour le moment',
              subtitle:
                  'Appuyez sur le cœur d\'une recette pour l\'ajouter ici.',
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth >= 600;
              final crossAxisCount = isTablet
                  ? (constraints.maxWidth >= 1000 ? 4 : 3)
                  : 2;
              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.78,
                ),
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final recipe = favorites[index];
                  return RecipeCard(
                    recipe: recipe,
                    isFavorite: true,
                    onTap: () => context.go('/recipe/${recipe.id}'),
                    onFavoriteToggle: () =>
                        provider.toggleFavorite(recipe.id),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
