import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../models/recipe_model.dart';

class ApiService {
  final String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealCategory>> loadCategories() async {
    final data = await _get('categories.php');
    List<MealCategory> categories = [];
    for (var category in data['categories']) {
      categories.add(MealCategory.fromJson(category));
    }
    return categories;
  }

  Future<List<Meal>> loadMealsByCategory(String category) async {
    final data = await _get('filter.php?c=$category');
    List<Meal> meals = [];
    for (var meal in data['meals'] ?? []) {
      meals.add(Meal.fromJson(meal));
    }
    return meals;
  }

  // The search returns meals from all categories, so we keep only the chosen one
  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    List<Meal> meals = [];
    for (var meal in data['meals'] ?? []) {
      if (meal['strCategory'] == category) {
        meals.add(Meal.fromJson(meal));
      }
    }
    return meals;
  }

  Future<Recipe> loadRecipe(String id) async {
    final data = await _get('lookup.php?i=$id');
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Recipe> loadRandomRecipe() async {
    final data = await _get('random.php');
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http
        .get(Uri.parse('$_baseUrl/$path'))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }
    return json.decode(response.body);
  }
}
