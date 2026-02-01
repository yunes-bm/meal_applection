import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'package:meal_application/ui/widgets/option_tile.dart';
import 'package:meal_application/state/form_data.dart';

class AllergiesPage extends StatefulWidget {
  const AllergiesPage({super.key});

  @override
  State<AllergiesPage> createState() => _AllergiesPageState();
}

class _AllergiesPageState extends State<AllergiesPage> {
  final Map<String, IconData> items = const {
    'Eggs': Icons.egg_alt,
    'Dairy': Icons.icecream,
    'Gluten': Icons.grain,
    'Nuts': Icons.spa,
    'Seafood': Icons.set_meal,
    'Soy': Icons.grass,
    'Sesame': Icons.bubble_chart,
    'None': Icons.block,
  };

  final Set<String> selected = {'None'};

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
      question: 'Do you have any allergies?',
      subtitle: 'Select any that apply',
      buttonText: 'Next',
      onNext: () {
        FormData.allergies =
        selected.contains('None') ? [] : selected.toList();

        Navigator.pushNamed(context, AppRoutes.conditions);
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
