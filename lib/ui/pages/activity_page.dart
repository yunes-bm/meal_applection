import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'package:meal_application/ui/widgets/option_tile.dart';
import 'package:meal_application/state/form_data.dart';

String selectedActivity = "moderate";

enum ActivityLevel { light, moderate, active }

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  ActivityLevel selected = ActivityLevel.moderate;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'How active are you?',
      subtitle: 'Select what best describes your activity level',
      buttonText: 'Next',
      onNext: () {
        FormData.activity = selectedActivity;
        Navigator.pushNamed(context, AppRoutes.allergies);
      },
      child: Column(
        children: [
          OptionTile(
            title: 'Light',
            icon: Icons.directions_walk,
            selected: selected == ActivityLevel.light,
            onTap: () => setState(() => selected = ActivityLevel.light),
          ),
          const SizedBox(height: 12),
          OptionTile(
            title: 'Moderate',
            icon: Icons.fitness_center,
            selected: selected == ActivityLevel.moderate,
            onTap: () => setState(() => selected = ActivityLevel.moderate),
          ),
          const SizedBox(height: 12),
          OptionTile(
            title: 'Active',
            icon: Icons.local_fire_department,
            selected: selected == ActivityLevel.active,
            onTap: () => setState(() => selected = ActivityLevel.active),
          ),
        ],
      ),
    );
  }
}
