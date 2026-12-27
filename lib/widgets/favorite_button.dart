import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/meal_model.dart';
import '../providers/favorites_provider.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, provider, child) {
        return IconButton(
          tooltip: 'Favorite',
          style: IconButton.styleFrom(backgroundColor: Colors.white),
          onPressed: () => _toggleFavorite(context, provider),
          icon: Icon(
            provider.isFavorite(meal) ? Icons.favorite : Icons.favorite_border,
            color: Colors.red,
          ),
        );
      },
    );
  }

  Future<void> _toggleFavorite(
    BuildContext context,
    FavoritesProvider provider,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await provider.toggleFavorite(meal);
    } catch (e) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save the favorite.')),
      );
    }
  }
}
