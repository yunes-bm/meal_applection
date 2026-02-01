import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'package:meal_application/ui/widgets/option_tile.dart';
import 'package:meal_application/state/form_data.dart';

String selectedGoal = "maintain";

enum GoalType { lose, gain, maintain, healthy }

class GoalPage extends StatefulWidget {
  const GoalPage({super.key});

  @override
  State<GoalPage> createState() => _GoalPageState();
}

class _GoalPageState extends State<GoalPage> {
  GoalType selected = GoalType.healthy;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'what is your goal?',
      subtitle: 'Select your primary object',
      buttonText: 'Sign Up',
      onNext: () {
        FormData.goal = selectedGoal;
        Navigator.pushNamed(context, AppRoutes.result);
      },

      child: Column(
        children: [
          OptionTile(
            title: 'Lose Weight',
            icon: Icons.trending_down,
            selected: selected == GoalType.lose,
            onTap: () => setState(() => selected = GoalType.lose),
          ),
          const SizedBox(height: 12),
          OptionTile(
            title: 'Gain Weight',
            icon: Icons.trending_up,
            selected: selected == GoalType.gain,
            onTap: () => setState(() => selected = GoalType.gain),
          ),
          const SizedBox(height: 12),
          OptionTile(
            title: 'Maintain Weight',
            icon: Icons.balance,
            selected: selected == GoalType.maintain,
            onTap: () => setState(() => selected = GoalType.maintain),
          ),
          const SizedBox(height: 12),
          OptionTile(
            title: 'Follow a Healthy Diet',
            icon: Icons.eco,
            selected: selected == GoalType.healthy,
            onTap: () => setState(() => selected = GoalType.healthy),
          ),
        ],
      ),
    );
  }
}
