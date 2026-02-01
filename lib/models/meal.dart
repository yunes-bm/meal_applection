class Meal {
  final int id;
  final String name;
  final double calories;
  final double protein;

  Meal({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: (json['id'] as num).toInt(),
      name: (json['name'] ?? '').toString(),
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein_g'] as num).toDouble(),
    );
  }
}
