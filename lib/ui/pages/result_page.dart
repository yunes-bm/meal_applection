import 'package:flutter/material.dart';
import 'package:meal_application/app/theme.dart';
import 'package:meal_application/services/api_service.dart';
import 'package:meal_application/services/db_service.dart';
import 'package:meal_application/state/form_data.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  bool loading = true;
  String? error;
  bool fromCache = false;

  double? calories;
  double? protein;
  double? carbs;
  double? fat;

  List<Map<String, dynamic>> meals = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Map<String, dynamic> _buildRequestBody() {
    return {
      "weight_kg": FormData.weightKg,
      "height_cm": FormData.heightCm,
      "age": FormData.age,
      "sex": FormData.sex,
      "activity": FormData.activity,
      "goal": FormData.goal,
      "allergies": FormData.allergies,
      "conditions": FormData.conditions,
      "meals_per_day": 3,
      "top_n": 5,
    };
  }

  Future<void> _load() async {
    setState(() {
      loading = true;
      error = null;
    });

    try {
      final data = await ApiService.recommend(_buildRequestBody());

      // ✅ Save profile
      await DBService.saveProfile(
        sex: FormData.sex,
        age: FormData.age,
        heightCm: FormData.heightCm,
        weightKg: FormData.weightKg,
        activity: FormData.activity,
        goal: FormData.goal,
        allergies: FormData.allergies,
        conditions: FormData.conditions,
      );

      final daily = (data["need"]?["daily"] as Map?) ?? {};
      final list = (data["meals"] as List?) ?? [];

      final calVal = (daily["calories"] as num?)?.toDouble() ?? 0;
      final proVal = (daily["protein_g"] as num?)?.toDouble() ?? 0;
      final carbVal = (daily["carbs_g"] as num?)?.toDouble() ?? 0;
      final fatVal = (daily["fat_g"] as num?)?.toDouble() ?? 0;

      final mealsList =
      list.map((e) => (e as Map).cast<String, dynamic>()).toList();

      // ✅ Save last result
      await DBService.saveLastResult(
        calories: calVal,
        protein: proVal,
        carbs: carbVal,
        fat: fatVal,
        meals: mealsList,
      );

      setState(() {
        fromCache = false;
        calories = calVal;
        protein = proVal;
        carbs = carbVal;
        fat = fatVal;
        meals = mealsList;
        loading = false;
      });
    } catch (e, _) {
      // ❗ We can't use async directly in catch
      _loadFromCache(e);
    }
  }

  Future<void> _loadFromCache(Object e) async {
    final cached = await DBService.loadLastResult();

    if (cached != null) {
      setState(() {
        fromCache = true;
        calories = (cached["calories"] as num?)?.toDouble();
        protein = (cached["protein"] as num?)?.toDouble();
        carbs = (cached["carbs"] as num?)?.toDouble();
        fat = (cached["fat"] as num?)?.toDouble();

        meals = (cached["meals"] as List)
            .map((x) => (x as Map).cast<String, dynamic>())
            .toList();

        loading = false;
        error = null;
      });
      return;
    }

    setState(() {
      error = e.toString();
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: loading
              ? const Center(child: CircularProgressIndicator())
              : error != null
              ? _ErrorView(error: error!, onRetry: _load)
              : ListView(
            children: [
              if (fromCache)
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Offline mode: showing saved result',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

              const Text(
                'Your Daily Needs',
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _StatCard(
                  title: 'Calories', value: '${_fmt(calories)} kcal'),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                      child: _StatCard(
                          title: 'Protein',
                          value: '${_fmt(protein)} g')),
                  const SizedBox(width: 10),
                  Expanded(
                      child: _StatCard(
                          title: 'Carbs', value: '${_fmt(carbs)} g')),
                ],
              ),
              const SizedBox(height: 10),
              _StatCard(title: 'Fat', value: '${_fmt(fat)} g'),
              const SizedBox(height: 18),
              const Text(
                'Recommended Meals',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ...meals.map((m) {
                final id = (m["id"] as num?)?.toInt() ?? 0;
                final name = (m["name"] ?? '').toString();
                final cal = (m["calories"] as num?)?.toDouble();

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/meals/$id.jpg',
                          width: 52,
                          height: 52,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 52,
                            height: 52,
                            color: AppTheme.softFill,
                            alignment: Alignment.center,
                            child: Icon(Icons.image_not_supported,
                                color: AppTheme.primary),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'ID: $id   •   ${cal == null ? '' : '${cal.toStringAsFixed(0)} kcal'}',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );

  }

  String _fmt(double? v) {
    if (v == null) return '-';
    return v.round().toString();
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(fontSize: 14, color: Colors.black54)),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const _ErrorView({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 40),
            const SizedBox(height: 10),
            const Text(
              'Something went wrong',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 14),
            OutlinedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
