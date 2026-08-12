import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';

/// Écran 3 : Formulaire d'ajout de recette avec validation.
/// Champs validés : titre, catégorie, temps de préparation, description
/// (4 champs validés + un Slider pour le nombre de personnes).
class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _prepTimeController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ingredientsController = TextEditingController();

  String? _category;
  double _servings = 2;

  static const _categories = [
    'Entrée',
    'Plat principal',
    'Dessert',
    'Boisson',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _prepTimeController.dispose();
    _descriptionController.dispose();
    _ingredientsController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<RecipeProvider>();
    final id = 'custom-${DateTime.now().millisecondsSinceEpoch}';

    final ingredients = _ingredientsController.text
        .split(RegExp(r'[\n,]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final recipe = Recipe(
      id: id,
      title: _titleController.text.trim(),
      category: _category!,
      imageUrl: 'https://picsum.photos/seed/$id/800/600',
      prepTimeMinutes: int.parse(_prepTimeController.text.trim()),
      servings: _servings.round(),
      difficulty: 'Facile',
      description: _descriptionController.text.trim(),
      ingredients: ingredients.isEmpty ? ['Non renseigné'] : ingredients,
      steps: const ['Étapes à compléter.'],
    );

    provider.addRecipe(recipe);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('"${recipe.title}" a été ajoutée !')),
    );
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouvelle recette'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Titre de la recette',
                      prefixIcon: Icon(Icons.title),
                    ),
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'Le titre est obligatoire.';
                      if (v.length < 3) {
                        return 'Le titre doit contenir au moins 3 caractères.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _category,
                    decoration: const InputDecoration(
                      labelText: 'Catégorie',
                      prefixIcon: Icon(Icons.category_outlined),
                    ),
                    items: _categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (value) => setState(() => _category = value),
                    validator: (value) =>
                        value == null ? 'Veuillez choisir une catégorie.' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _prepTimeController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Temps de préparation (minutes)',
                      prefixIcon: Icon(Icons.timer_outlined),
                    ),
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'Le temps de préparation est obligatoire.';
                      final n = int.tryParse(v);
                      if (n == null) return 'Veuillez entrer un nombre entier.';
                      if (n <= 0) return 'Le temps doit être supérieur à 0.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Nombre de personnes : ${_servings.round()}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Slider(
                    value: _servings,
                    min: 1,
                    max: 12,
                    divisions: 11,
                    label: '${_servings.round()}',
                    onChanged: (value) => setState(() => _servings = value),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      alignLabelWithHint: true,
                      prefixIcon: Icon(Icons.description_outlined),
                    ),
                    validator: (value) {
                      final v = value?.trim() ?? '';
                      if (v.isEmpty) return 'La description est obligatoire.';
                      if (v.length < 10) {
                        return 'Ajoutez au moins 10 caractères.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _ingredientsController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Ingrédients (séparés par des virgules)',
                      alignLabelWithHint: true,
                      prefixIcon: Icon(Icons.shopping_basket_outlined),
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.check),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text('Enregistrer la recette'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
