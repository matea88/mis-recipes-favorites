import 'package:flutter/material.dart';

import '../models/meal_model.dart';
import '../services/favorites_service.dart';

class FavoritesProvider extends ChangeNotifier {
  final FavoritesService _favoritesService = FavoritesService();

  List<Meal> _favorites = [];
  bool _isLoading = false;
  bool _isConnected = false;

  List<Meal> get favorites => _favorites;
  bool get isLoading => _isLoading;
  bool get isConnected => _isConnected;

  bool isFavorite(Meal meal) {
    return _favorites.any((favorite) => favorite.id == meal.id);
  }

  Future<void> loadFavorites() async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      await _favoritesService.signIn();
      // Called again every time the favorites change in Firestore
      _favoritesService.loadFavorites().listen((favorites) {
        _favorites = favorites;
        notifyListeners();
      });
      _isConnected = true;
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Meal meal) async {
    if (!_isConnected) {
      await loadFavorites();
    }
    if (isFavorite(meal)) {
      await _favoritesService.removeFavorite(meal);
    } else {
      await _favoritesService.addFavorite(meal);
    }
  }
}
