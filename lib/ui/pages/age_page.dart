import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/app/theme.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'package:meal_application/state/form_data.dart';

class AgePage extends StatefulWidget {
  const AgePage({super.key});

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  // نبدأ على 19 مثل الصورة
  int selectedAge = 19;

  late final FixedExtentScrollController _controller;

  @override
  void initState() {
    super.initState();
    // range: 10..100 => index = age - 10
    _controller = FixedExtentScrollController(initialItem: selectedAge - 10);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'How old are you?',
      subtitle: 'To personalize your nutrition and plan',
      buttonText: 'Next',
      onNext: () => Navigator.pushNamed(context, AppRoutes.height),
      child: Center(
        child: SizedBox(
          width: 240,
          height: 230,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Highlight rectangle (مثل الصورة)
              Container(
                width: 210,
                height: 54,
                decoration: BoxDecoration(
                  color: AppTheme.softFill,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border, width: 1.2),
                ),
              ),

              // Wheel
              ListWheelScrollView.useDelegate(
                controller: _controller,
                physics: const FixedExtentScrollPhysics(),
                itemExtent: 54,
                diameterRatio: 1.2,
                squeeze: 1.05,
                perspective: 0.003,
                onSelectedItemChanged: (index) {
                  setState(() => selectedAge = 10 + index);
                },
                childDelegate: ListWheelChildBuilderDelegate(
                  childCount: 91, // 10..100
                  builder: (context, index) {
                    final age = 10 + index;
                    final isSelected = age == selectedAge;

                    return Center(
                      child: Text(
                        '$age',
                        style: TextStyle(
                          fontSize: isSelected ? 30 : 26,
                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                          color: isSelected ? AppTheme.primary : const Color(0xFFB7C4C6),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
