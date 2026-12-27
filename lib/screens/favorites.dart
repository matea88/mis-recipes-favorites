import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../widgets/meal_grid.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: const Text('Favorites'),
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!provider.isConnected) {
            return const Center(child: Text('Could not load the favorites.'));
          }
          if (provider.favorites.isEmpty) {
            return const Center(child: Text('No favorites yet'));
          }
          return Padding(
            padding: const EdgeInsets.all(12),
            child: MealGrid(meals: provider.favorites),
          );
        },
      ),
    );
  }
}
