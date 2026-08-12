import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/category_filter_chips.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_card.dart';
import '../widgets/search_field.dart';

/// Écran 1 : Liste des recettes avec recherche + filtrage par catégorie.
/// Responsive : ListView sur mobile, GridView sur tablette (largeur >= 600).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().loadRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Recettes'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/add'),
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      body: Consumer<RecipeProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.errorMessage != null) {
            return EmptyState(
              icon: Icons.error_outline,
              title: 'Une erreur est survenue',
              subtitle: provider.errorMessage!,
            );
          }

          final recipes = provider.filteredRecipes;

          return Column(
            children: [
              SearchField(
                hintText: 'Rechercher une recette, une catégorie...',
                onChanged: provider.updateSearchQuery,
              ),
              CategoryFilterChips(
                categories: provider.categories,
                selectedCategory: provider.selectedCategory,
                onCategorySelected: provider.selectCategory,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: recipes.isEmpty
                    ? const EmptyState(
                        icon: Icons.search_off,
                        title: 'Aucune recette trouvée',
                        subtitle:
                            'Essayez un autre mot-clé ou une autre catégorie.',
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final isTablet = constraints.maxWidth >= 600;
                          if (isTablet) {
                            final crossAxisCount =
                                constraints.maxWidth >= 1000 ? 4 : 3;
                            return GridView.builder(
                              padding: const EdgeInsets.fromLTRB(
                                  16, 8, 16, 90),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                mainAxisSpacing: 14,
                                crossAxisSpacing: 14,
                                childAspectRatio: 0.78,
                              ),
                              itemCount: recipes.length,
                              itemBuilder: (context, index) {
                                final recipe = recipes[index];
                                return RecipeCard(
                                  recipe: recipe,
                                  isFavorite: provider.isFavorite(recipe.id),
                                  onTap: () =>
                                      context.go('/recipe/${recipe.id}'),
                                  onFavoriteToggle: () =>
                                      provider.toggleFavorite(recipe.id),
                                );
                              },
                            );
                          }

                          return ListView.builder(
                            padding: const EdgeInsets.only(bottom: 90, top: 4),
                            itemCount: recipes.length,
                            itemBuilder: (context, index) {
                              final recipe = recipes[index];
                              return RecipeCard(
                                horizontal: true,
                                recipe: recipe,
                                isFavorite: provider.isFavorite(recipe.id),
                                onTap: () =>
                                    context.go('/recipe/${recipe.id}'),
                                onFavoriteToggle: () =>
                                    provider.toggleFavorite(recipe.id),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
