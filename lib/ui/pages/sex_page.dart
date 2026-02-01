import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/state/form_data.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'package:meal_application/ui/widgets/option_tile.dart';

class SexPage extends StatefulWidget {
  const SexPage({super.key});

  @override
  State<SexPage> createState() => _SexPageState();
}

class _SexPageState extends State<SexPage> {
  String selected = FormData.sex; // "male" / "female"

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'Select your gender',
      subtitle: 'This improves accuracy of the calculation',
      buttonText: 'Next',
      onNext: () {
        FormData.sex = selected;
        Navigator.pushNamed(context, AppRoutes.age);
      },
      child: Column(
        children: [
          OptionTile(
            title: 'Male',
            icon: Icons.male,
            selected: selected == "male",
            onTap: () => setState(() => selected = "male"),
          ),
          const SizedBox(height: 12),
          OptionTile(
            title: 'Female',
            icon: Icons.female,
            selected: selected == "female",
            onTap: () => setState(() => selected = "female"),
          ),
        ],
      ),
    );
  }
}
