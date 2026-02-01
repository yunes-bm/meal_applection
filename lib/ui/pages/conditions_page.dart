import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/state/form_data.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'package:meal_application/ui/widgets/option_tile.dart';
import 'package:meal_application/state/form_data.dart';

class ConditionsPage extends StatefulWidget {
  const ConditionsPage({super.key});

  @override
  State<ConditionsPage> createState() => _ConditionsPageState();
}

class _ConditionsPageState extends State<ConditionsPage> {
  final Map<String, IconData> items = const {
    'Diabetes': Icons.bloodtype,
    'High Blood Pressure': Icons.favorite,
    'High Cholesterol': Icons.monitor_heart,
    'Heart Disease': Icons.heart_broken,
    'Kidney Disease': Icons.water_drop,
    'None': Icons.block,
  };

  late final Set<String> selected;

  @override
  void initState() {
    super.initState();
    selected = FormData.conditions.isEmpty ? {'None'} : {...FormData.conditions};
  }

  void toggle(String name) {
    setState(() {
      if (name == 'None') {
        selected
          ..clear()
          ..add('None');
      } else {
        selected.remove('None');
        if (selected.contains(name)) {
          selected.remove(name);
          if (selected.isEmpty) selected.add('None');
        } else {
          selected.add(name);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'Any health conditions?',
      subtitle: 'We will adjust recommendations accordingly',
      buttonText: 'Next',
      onNext: () {
        FormData.conditions =
        selected.contains('None') ? [] : selected.toList();

        Navigator.pushNamed(context, AppRoutes.goal);
      },

      child: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final name = items.keys.elementAt(index);
          final icon = items[name]!;
          return OptionTile(
            title: name,
            icon: icon,
            selected: selected.contains(name),
            onTap: () => toggle(name),
          );
        },
      ),
    );
  }
}
