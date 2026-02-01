import 'package:flutter/material.dart';
import 'package:meal_application/app/theme.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/ui/pages/sex_page.dart';
import 'package:meal_application/ui/pages/conditions_page.dart';

import 'package:meal_application/ui/pages/login_page.dart';
import 'package:meal_application/ui/pages/age_page.dart';
import 'package:meal_application/ui/pages/height_page.dart';
import 'package:meal_application/ui/pages/weight_page.dart';
import 'package:meal_application/ui/pages/activity_page.dart';
import 'package:meal_application/ui/pages/allergies_page.dart';
import 'package:meal_application/ui/pages/goal_page.dart';
import 'package:meal_application/ui/pages/result_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Healthy Meal App',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (_) => const LoginPage(),
        AppRoutes.sex: (_) => const SexPage(),
        AppRoutes.age: (_) => const AgePage(),
        AppRoutes.height: (_) => const HeightPage(),
        AppRoutes.weight: (_) => const WeightPage(),
        AppRoutes.activity: (_) => const ActivityPage(),
        AppRoutes.allergies: (_) => const AllergiesPage(),
        AppRoutes.conditions: (_) => const ConditionsPage(),
        AppRoutes.goal: (_) => const GoalPage(),
        AppRoutes.result: (_) => const ResultPage(),



      },
    );
  }
}
