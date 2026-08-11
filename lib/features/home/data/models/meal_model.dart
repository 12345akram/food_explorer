class MealModel {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;
  final String? strCategory;
  final String? strArea;
  final String? strInstructions;
  final String? strYoutube;
  final List<String> ingredients;

  MealModel({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    this.strYoutube,
    this.ingredients = const [],
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    // تجميع المقادير (Ingredients + Measures) من الـ JSON إن وجدت
    List<String> extractedIngredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null &&
          ingredient.toString().trim().isNotEmpty) {
        final measureText = (measure != null && measure.toString().trim().isNotEmpty)
            ? ' - $measure'
            : '';
        extractedIngredients.add('${ingredient.toString().trim()}$measureText');
      }
    }

    return MealModel(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strMealThumb: json['strMealThumb'] ?? '',
      strCategory: json['strCategory'],
      strArea: json['strArea'],
      strInstructions: json['strInstructions'],
      strYoutube: json['strYoutube'],
      ingredients: extractedIngredients,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'idMeal': idMeal,
      'strMeal': strMeal,
      'strMealThumb': strMealThumb,
      'addedAt': DateTime.now().toIso8601String(),
    };
  }
}