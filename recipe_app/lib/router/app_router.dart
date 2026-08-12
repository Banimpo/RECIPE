import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/add_recipe_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/main_shell.dart';
import '../screens/recipe_detail_screen.dart';
import '../screens/settings_screen.dart';

/// Route names — utilisées partout dans l'app plutôt que des chemins
/// codés en dur, conformément à l'exigence "routes nommées".
class AppRoutes {
  static const home = 'home';
  static const favorites = 'favorites';
  static const settings = 'settings';
  static const recipeDetail = 'recipeDetail';
  static const addRecipe = 'addRecipe';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    // Onglets principaux avec BottomNavigationBar persistante.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/',
            name: AppRoutes.home,
            builder: (context, state) => const HomeScreen(),
          ),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/favorites',
            name: AppRoutes.favorites,
            builder: (context, state) => const FavoritesScreen(),
          ),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/settings',
            name: AppRoutes.settings,
            builder: (context, state) => const SettingsScreen(),
          ),
        ]),
      ],
    ),

    // Écran de détail : reçoit l'id de la recette via un paramètre
    // de route ("passage de paramètres").
    GoRoute(
      path: '/recipe/:id',
      name: AppRoutes.recipeDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return RecipeDetailScreen(recipeId: id);
      },
    ),

    // Formulaire d'ajout, ouvert au-dessus des onglets (plein écran).
    GoRoute(
      path: '/add',
      name: AppRoutes.addRecipe,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AddRecipeScreen(),
    ),
  ],
);
