import 'package:flutter/material.dart';

import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid.dart';

class MealsPage extends StatefulWidget {
  final String category;

  const MealsPage({super.key, required this.category});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  List<Meal> _meals = [];
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  bool _hasError = false;
  String _searchQuery = '';
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: Text(widget.category),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
          ? const Center(child: Text('Could not load the meals.'))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search meal by name...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: _filterMeals,
                  ),
                ),
                Expanded(
                  child: _filteredMeals.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('No meals found'),
                              TextButton(
                                onPressed: _isSearching ? null : _searchMeals,
                                child: _isSearching
                                    ? const CircularProgressIndicator()
                                    : const Text('Search in API'),
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: MealGrid(meals: _filteredMeals),
                        ),
                ),
              ],
            ),
    );
  }

  Future<void> _loadMeals() async {
    try {
      final meals = await _apiService.loadMealsByCategory(widget.category);
      _meals = meals;
      _filteredMeals = meals;
    } catch (e) {
      _hasError = true;
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _filterMeals(String value) {
    setState(() {
      _searchQuery = value.trim();
      _filteredMeals = _meals
          .where(
            (meal) =>
                meal.name.toLowerCase().contains(_searchQuery.toLowerCase()),
          )
          .toList();
    });
  }

  // Used when nothing is found in the list, e.g. "creme" finds "Crème"
  Future<void> _searchMeals() async {
    final query = _searchQuery;
    setState(() {
      _isSearching = true;
    });
    try {
      final meals = await _apiService.searchMeals(query, widget.category);
      // Ignore the answer if the user typed something else in the meantime
      if (query == _searchQuery) {
        _filteredMeals = meals;
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not search the meals.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSearching = false;
        });
      }
    }
  }
}
