# 🍲 Mes Recettes — Application Flutter multi-écrans

Application Flutter de démonstration sur le thème des recettes de cuisine.
Elle illustre une navigation avec **GoRouter** (routes nommées), la gestion
d'état avec **Provider**, un thème clair/sombre, un formulaire validé, et
une mise en page responsive mobile/tablette.

## ✨ Fonctionnalités

- **5 écrans** : Liste des recettes, Détail, Formulaire d'ajout, Favoris, Réglages
- **Navigation GoRouter** avec routes nommées et `StatefulShellRoute` (barre
  de navigation persistante entre les 3 onglets principaux)
- **Écran Liste** avec recherche texte en temps réel + filtres par catégorie
  (chips)
- **Écran Détail** recevant l'identifiant de la recette en paramètre de
  route (`/recipe/:id`)
- **Formulaire d'ajout** avec validation sur 4 champs (titre, catégorie,
  temps de préparation, description) + un `Slider` pour le nombre de
  personnes
- **Thème clair / sombre** basculable depuis l'écran Réglages
  (`ThemeProvider` + `MaterialApp.router(themeMode: ...)`)
- **Responsive** : `ListView` sur mobile, `GridView` (2 à 4 colonnes selon
  la largeur) sur tablette, via `LayoutBuilder` / `MediaQuery`
- **Aucune donnée codée en dur** dans les widgets : toutes les recettes
  viennent de `assets/data/recipes.json`, chargé par `RecipeRepository`
  et exposé via `RecipeProvider`

## 🗂️ Structure du projet

```
lib/
├── main.dart                     # Point d'entrée, MultiProvider + MaterialApp.router
├── models/
│   └── recipe.dart               # Modèle de données Recipe
├── data/
│   └── recipe_repository.dart    # Chargement du JSON (assets/data/recipes.json)
├── providers/
│   ├── recipe_provider.dart      # État : recettes, recherche, filtres, favoris
│   └── theme_provider.dart       # État : thème clair/sombre
├── router/
│   └── app_router.dart           # Configuration GoRouter (routes nommées)
├── theme/
│   └── app_theme.dart            # ThemeData clair / sombre
├── screens/
│   ├── main_shell.dart           # Shell avec BottomNavigationBar (NavigationBar)
│   ├── home_screen.dart          # Écran 1 : Liste + recherche + filtres
│   ├── recipe_detail_screen.dart # Écran 2 : Détail (paramètre de route)
│   ├── add_recipe_screen.dart    # Écran 3 : Formulaire avec validation
│   ├── favorites_screen.dart     # Écran 4 : Favoris (GridView)
│   └── settings_screen.dart      # Écran 5 : Réglages (thème clair/sombre)
└── widgets/                      # Widgets réutilisables
    ├── recipe_card.dart          # Card + Stack + Hero (mode liste ou grille)
    ├── search_field.dart         # Champ de recherche
    ├── category_filter_chips.dart# Rangée de ChoiceChip
    ├── empty_state.dart          # État vide générique
    └── section_title.dart        # Titre de section

assets/
└── data/
    └── recipes.json              # Données des recettes (source unique de vérité)
```

## 🧱 Widgets Flutter utilisés (≥ 8 différents)

`ListView`, `GridView`, `Stack`, `Card`, `Form` / `TextFormField`,
`DropdownButtonFormField`, `Slider`, `Chip` / `ChoiceChip`, `Hero`,
`CustomScrollView` / `SliverAppBar`, `NavigationBar` (bottom nav),
`SwitchListTile`, `CircleAvatar`, `FloatingActionButton`, `LayoutBuilder`.

## 🚀 Lancement du projet

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) ≥ 3.22 (Dart ≥ 3.3)
- Un émulateur Android/iOS, un navigateur (pour Flutter Web) ou un appareil connecté

### Étapes

```bash
# 1. Cloner le dépôt
git clone https://github.com/<votre-utilisateur>/<nom-du-repo>.git
cd <nom-du-repo>

# 2. Installer les dépendances
flutter pub get

# 3. Vérifier les appareils disponibles
flutter devices

# 4. Lancer l'application (exemples)
flutter run                 # sur l'appareil/émulateur par défaut
flutter run -d chrome       # sur navigateur (Flutter Web)
flutter run -d macos        # sur macOS (si configuré)
```

Pour tester le comportement responsive, redimensionnez la fenêtre en mode
web/desktop, ou utilisez un émulateur tablette (largeur ≥ 600 dp bascule
automatiquement la liste en grille).

## 📦 Dépendances principales

| Package      | Rôle                                            |
|--------------|--------------------------------------------------|
| `go_router`  | Navigation déclarative, routes nommées, paramètres |
| `provider`   | Gestion d'état (recettes, favoris, thème)        |

## 📸 Captures d'écran

> À ajouter après le premier lancement : placez vos images dans un dossier
> `screenshots/` à la racine et référencez-les ci-dessous.

| Liste (mobile) | Détail | Formulaire | Favoris (tablette) | Réglages |
|---|---|---|---|---|
| ![Liste](screenshots/home.png) | ![Détail](screenshots/detail.png) | ![Formulaire](screenshots/form.png) | ![Favoris](screenshots/favorites_tablet.png) | ![Réglages](screenshots/settings.png) |

## 🧩 Choix techniques

- **GoRouter + `StatefulShellRoute.indexedStack`** : conserve l'état de
  chaque onglet (Recettes / Favoris / Réglages) indépendamment, tout en
  gardant les écrans Détail et Formulaire en plein écran au-dessus de la
  barre de navigation (`parentNavigatorKey`).
- **Provider** plutôt qu'un gestionnaire plus lourd (Bloc/Riverpod) : le
  besoin ici (recherche, filtre, favoris, thème) reste simple et
  `ChangeNotifier` suffit à illustrer la séparation UI / logique métier.
- **Séparation UI / données** : aucun widget n'importe de texte de recette
  en dur. Toute donnée transite par `RecipeRepository` → `RecipeProvider`
  → widgets, via `Consumer` / `context.watch`.

## 👤 Auteur

Projet réalisé par Abdias, étudiant en Télécommunications et Informatique
(ESMT), dans le cadre d'un exercice pratique Flutter.

## 📄 Licence

Projet pédagogique — libre d'utilisation.
