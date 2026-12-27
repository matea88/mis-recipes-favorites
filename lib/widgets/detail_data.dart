import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe_model.dart';

class DetailData extends StatelessWidget {
  final Recipe recipe;

  const DetailData({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Ingredients'),
          for (var ingredient in recipe.ingredients) Text('• $ingredient'),
          const SizedBox(height: 20),
          _title('Instructions'),
          Text(recipe.instructions),
          if (recipe.youtube.isNotEmpty) ...[
            const SizedBox(height: 20),
            _title('YouTube'),
            TextButton.icon(
              onPressed: () => launchUrl(Uri.parse(recipe.youtube)),
              icon: const Icon(Icons.play_circle, color: Colors.red),
              label: Text(recipe.youtube),
            ),
          ],
        ],
      ),
    );
  }

  Widget _title(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}
