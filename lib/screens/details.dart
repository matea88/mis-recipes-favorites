import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/api_service.dart';
import '../widgets/detail_data.dart';
import '../widgets/detail_image.dart';
import '../widgets/detail_title.dart';

// Shows the recipe with the given id, or a random recipe when there is no id
class DetailsPage extends StatefulWidget {
  final String? id;

  const DetailsPage({super.key, this.id});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  Recipe? _recipe;
  bool _isLoading = true;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadRecipe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: const Text('Recipe'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _recipe == null
          ? const Center(child: Text('Could not load the recipe.'))
          : SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  DetailImage(image: _recipe!.img),
                  const SizedBox(height: 20),
                  DetailTitle(name: _recipe!.name),
                  const SizedBox(height: 20),
                  DetailData(recipe: _recipe!),
                ],
              ),
            ),
    );
  }

  Future<void> _loadRecipe() async {
    try {
      _recipe = widget.id == null
          ? await _apiService.loadRandomRecipe()
          : await _apiService.loadRecipe(widget.id!);
    } catch (e) {
      _recipe = null;
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
