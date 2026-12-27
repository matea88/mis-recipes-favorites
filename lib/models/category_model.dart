class MealCategory {
  final String name;
  final String img;
  final String description;

  MealCategory({
    required this.name,
    required this.img,
    required this.description,
  });

  MealCategory.fromJson(Map<String, dynamic> data)
    : name = data['strCategory'],
      img = data['strCategoryThumb'],
      description = data['strCategoryDescription'];
}
