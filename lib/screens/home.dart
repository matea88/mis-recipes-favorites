import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../services/api_service.dart';
import '../widgets/category_list.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<MealCategory> _categories = [];
  List<MealCategory> _filteredCategories = [];
  bool _isLoading = true;
  bool _hasError = false;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: Text(widget.title),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            onPressed: () => Navigator.pushNamed(context, "/favorites"),
            icon: const Icon(Icons.favorite),
          ),
          IconButton(
            tooltip: 'Random recipe',
            onPressed: () => Navigator.pushNamed(context, "/details"),
            icon: const Icon(Icons.shuffle),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
          ? const Center(child: Text('Could not load the categories.'))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search category by name...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: _filterCategories,
                  ),
                ),
                Expanded(
                  child: _filteredCategories.isEmpty
                      ? const Center(child: Text('No categories found'))
                      : CategoryList(categories: _filteredCategories),
                ),
              ],
            ),
    );
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await _apiService.loadCategories();
      _categories = categories;
      _filteredCategories = categories;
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

  void _filterCategories(String value) {
    final query = value.trim().toLowerCase();
    setState(() {
      _filteredCategories = _categories
          .where((category) => category.name.toLowerCase().contains(query))
          .toList();
    });
  }
}
