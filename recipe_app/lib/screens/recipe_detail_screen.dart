import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/section_title.dart';

/// Écran 2 : Détail d'une recette. Le paramètre [recipeId] est passé
/// via la route GoRouter '/recipe/:id' et sert à retrouver la recette
/// correspondante dans le [RecipeProvider] (aucune donnée dupliquée).
class RecipeDetailScreen extends StatelessWidget {
  final String recipeId;

  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<RecipeProvider>(
      builder: (context, provider, _) {
        final recipe = provider.recipeById(recipeId);

        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(
              leading: BackButton(onPressed: () => context.pop()),
            ),
            body: const Center(child: Text('Recette introuvable.')),
          );
        }

        final isFavorite = provider.isFavorite(recipe.id);
        final isTablet = MediaQuery.of(context).size.width >= 600;

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () => provider.toggleFavorite(recipe.id),
            child: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.redAccent : null,
            ),
          ),
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 260,
                leading: IconButton(
                  icon: const CircleAvatar(
                    backgroundColor: Colors.black45,
                    child: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  onPressed: () => context.pop(),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: 'recipe-image-${recipe.id}',
                        child: Image.network(
                          recipe.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            color: theme.colorScheme.surfaceContainerHighest,
                          ),
                        ),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black54],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isTablet ? 800 : double.infinity,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(recipe.title, style: theme.textTheme.headlineSmall),
                          const SizedBox(height: 4),
                          Text(
                            recipe.category,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.colorScheme.primary),
                          ),
                          const SizedBox(height: 16),
                          _InfoChipsRow(
                            prepTime: recipe.prepTimeMinutes,
                            servings: recipe.servings,
                            difficulty: recipe.difficulty,
                          ),
                          const SectionTitle(
                              title: 'Description', icon: Icons.info_outline),
                          Text(recipe.description, style: theme.textTheme.bodyMedium),
                          const SectionTitle(
                              title: 'Ingrédients', icon: Icons.shopping_basket_outlined),
                          ...recipe.ingredients.map(
                            (ingredient) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.circle,
                                      size: 6, color: theme.colorScheme.primary),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(ingredient)),
                                ],
                              ),
                            ),
                          ),
                          const SectionTitle(
                              title: 'Étapes', icon: Icons.checklist_outlined),
                          ...recipe.steps.asMap().entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: theme.colorScheme.primary,
                                    child: Text(
                                      '${entry.key + 1}',
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.white),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(entry.value)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoChipsRow extends StatelessWidget {
  final int prepTime;
  final int servings;
  final String difficulty;

  const _InfoChipsRow({
    required this.prepTime,
    required this.servings,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        Chip(
          avatar: const Icon(Icons.timer_outlined, size: 18),
          label: Text('$prepTime min'),
        ),
        Chip(
          avatar: const Icon(Icons.people_outline, size: 18),
          label: Text('$servings pers.'),
        ),
        Chip(
          avatar: const Icon(Icons.bar_chart, size: 18),
          label: Text(difficulty),
        ),
      ],
    );
  }
}
