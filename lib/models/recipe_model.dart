class Recipe {
  final String id;
  final String name;
  final String img;
  final String instructions;
  final String youtube;
  final List<String> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.img,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  Recipe.fromJson(Map<String, dynamic> data)
    : id = data['idMeal'],
      name = data['strMeal'],
      img = data['strMealThumb'],
      instructions = data['strInstructions'] ?? '',
      youtube = (data['strYoutube'] ?? '').trim(),
      ingredients = _readIngredients(data);

  // The API sends strIngredient1..20 and strMeasure1..20, the unused are empty
  static List<String> _readIngredients(Map<String, dynamic> data) {
    List<String> ingredients = [];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (data['strIngredient$i'] ?? '').trim();
      final measure = (data['strMeasure$i'] ?? '').trim();
      if (ingredient.isNotEmpty) {
        ingredients.add('$measure $ingredient'.trim());
      }
    }
    return ingredients;
  }
}
