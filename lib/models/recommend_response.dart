import 'meal.dart';

class RecommendResponse {
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final List<Meal> meals;

  RecommendResponse({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.meals,
  });

  factory RecommendResponse.fromJson(Map<String, dynamic> json) {
    final need = json['need']?['daily'] ?? {};
    final mealsJson = (json['meals'] as List? ?? []);

    return RecommendResponse(
      calories: (need['calories'] as num).toDouble(),
      protein: (need['protein_g'] as num).toDouble(),
      carbs: (need['carbs_g'] as num).toDouble(),
      fat: (need['fat_g'] as num).toDouble(),
      meals: mealsJson.map((m) => Meal.fromJson(m)).toList().cast<Meal>(),
    );
  }
}
