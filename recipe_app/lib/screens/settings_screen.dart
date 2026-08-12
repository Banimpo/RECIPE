import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/section_title.dart';

/// Écran 5 : Réglages. Gère le thème clair/sombre de l'application via
/// [ThemeProvider], appliqué globalement dans main.dart.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionTitle(title: 'Apparence', icon: Icons.palette_outlined),
          Card(
            child: SwitchListTile(
              title: const Text('Mode sombre'),
              subtitle: const Text('Basculer entre le thème clair et sombre'),
              secondary: Icon(
                themeProvider.isDarkMode
                    ? Icons.dark_mode
                    : Icons.light_mode_outlined,
              ),
              value: themeProvider.isDarkMode,
              onChanged: themeProvider.toggleDarkMode,
            ),
          ),
          const SectionTitle(title: 'À propos', icon: Icons.info_outline),
          const Card(
            child: ListTile(
              leading: Icon(Icons.restaurant_menu),
              title: Text('Mes Recettes'),
              subtitle: Text(
                'Application Flutter de démonstration : GoRouter, Provider, '
                'formulaires validés et design responsive.',
              ),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.code),
              title: Text('Version'),
              subtitle: Text('1.0.0'),
            ),
          ),
        ],
      ),
    );
  }
}
