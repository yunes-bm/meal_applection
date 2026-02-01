class RecommendRequest {
  final double weightKg;
  final double heightCm;
  final int age;
  final String sex;        // "male" / "female"
  final String activity;   // "light" / "moderate" / "active"
  final String goal;       // "lose" / "gain" / "maintain"
  final List<String> allergies;
  final List<String> conditions;
  final int mealsPerDay;
  final int topN;

  RecommendRequest({
    required this.weightKg,
    required this.heightCm,
    required this.age,
    required this.sex,
    required this.activity,
    required this.goal,
    this.allergies = const [],
    this.conditions = const [],
    this.mealsPerDay = 3,
    this.topN = 5,
  });

  Map<String, dynamic> toJson() => {
    "weight_kg": weightKg,
    "height_cm": heightCm,
    "age": age,
    "sex": sex,
    "activity": activity,
    "goal": goal,
    "allergies": allergies,
    "conditions": conditions,
    "meals_per_day": mealsPerDay,
    "top_n": topN,
  };
}
