import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/app/theme.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';
import 'dart:math' as Math;
import 'package:meal_application/state/form_data.dart';


class WeightPage extends StatefulWidget {
  const WeightPage({super.key});

  @override
  State<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends State<WeightPage> {
  double weightKg = 55.5;

  // نطاق الوزن
  static const double minW = 40;
  static const double maxW = 120;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'What is your current weight?',
      subtitle: 'Used to estimate calories and BMI',
      onNext: () {
        FormData.weightKg = weightKg;  // 🔴 حفظ الوزن
        Navigator.pushNamed(context, AppRoutes.activity);
      },

      child: Column(
        children: [
          // ✅ الصورة + المؤشر + مربع القيمة
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final boxW = c.maxWidth;
                final boxH = c.maxHeight;

                // تحويل الوزن إلى نسبة 0..1
                final t = (weightKg - minW) / (maxW - minW);

                final tt = t.clamp(0.0, 1.0);

// مركز القوس داخل الصورة (قد تحتاج تعديل بسيط بعد التجربة)
                final cx = boxW * 0.50;
                final cy = boxH * 0.38;

// نصف قطر القوس
                final r = boxW * 0.22;

// زاوية القوس: يسار -> يمين (بالراديان)
                final startAngle = -2.35; // يسار
                final endAngle   = -0.80; // يمين
                final angle = startAngle + (endAngle - startAngle) * tt;

// نقطة الإبرة على القوس
                final needleX = cx + r * Math.cos(angle);
                final needleY = cy + r * Math.sin(angle);


                return Stack(
                  children: [
                    // صورة العداد
                    Center(
                      child: Image.asset(
                        'assets/ui/weight.jpeg',
                        fit: BoxFit.contain,
                        width: boxW,
                        height: boxH,
                      ),
                    ),

                    // الإبرة (مؤشر الوزن)
                    Positioned(
                      top: needleY,
                      left: needleX,
                      child: Transform.rotate(
                        angle: angle + 1.57, // تدوير بسيط ليصير عمودي على القوس
                        child: Container(
                          width: 4,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    // مربع القيمة (55.5 kg)
                    Positioned(
                      top: boxH * 0.58,
                      left: (boxW / 2) - 45,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppTheme.softFill,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppTheme.border, width: 1.2),
                        ),
                        child: Text(
                          '${weightKg.toStringAsFixed(1)} kg',
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Slider للتحكم بالوزن
          Slider(
            value: weightKg,
            min: minW,
            max: maxW,
            divisions: ((maxW - minW) * 2).toInt(), // كل 0.5 كغ تقريبًا
            onChanged: (v) => setState(() => weightKg = v),
            activeColor: AppTheme.primary,
            inactiveColor: AppTheme.border.withOpacity(0.35),
          ),
        ],
      ),
    );
  }
}
