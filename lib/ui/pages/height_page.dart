import 'package:flutter/material.dart';
import 'package:meal_application/app/routes.dart';
import 'package:meal_application/app/theme.dart';
import 'package:meal_application/state/form_data.dart';
import 'package:meal_application/ui/widgets/app_scaffold.dart';

class HeightPage extends StatefulWidget {
  const HeightPage({super.key});

  @override
  State<HeightPage> createState() => _HeightPageState();
}

class _HeightPageState extends State<HeightPage> {
  double heightCm = 175.0;

  // Range (عدلها إذا تحب)
  static const double minH = 140;
  static const double maxH = 200;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      question: 'How tall are you?',
      subtitle: 'This helps us calculate your daily need',
      onNext: () {
        // ✅ حفظ القيمة للـ API
        FormData.heightCm = heightCm;
        Navigator.pushNamed(context, AppRoutes.weight);
      },
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final boxW = c.maxWidth;
                final boxH = c.maxHeight;

                // منطقة المسطرة داخل الصورة (قيم تقريبية قابلة للتعديل)
                final rulerTop = boxH * 0.12;
                final rulerBottom = boxH * 0.88;

                // تحويل الطول إلى نسبة ثم إلى مكان Y داخل المسطرة
                final t = (heightCm - minH) / (maxH - minH);
                final y = rulerBottom - (rulerBottom - rulerTop) * t;
                final yClamped = y.clamp(rulerTop, rulerBottom);

                return Stack(
                  children: [
                    // ✅ صورة واحدة فقط + قص/تكبير مرتب
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Align(
                        alignment: Alignment.topCenter,
                        heightFactor: 0.95, // قللها إذا تبغى تقص النص أكثر
                        child: Image.asset(
                          'assets/ui/height.jpeg',
                          fit: BoxFit.cover,
                          width: boxW,
                          height: boxH,
                        ),
                      ),
                    ),

                    // الخط (المؤشر) فوق المسطرة
                    Positioned(
                      top: yClamped - 2,
                      right: boxW * 0.06,
                      child: Container(
                        width: boxW * 0.55,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    // مربع القيمة (175.0 cm)
                    Positioned(
                      top: yClamped - 28,
                      right: boxW * 0.08,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppTheme.softFill,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppTheme.border, width: 1.2),
                        ),
                        child: Text(
                          '${heightCm.toStringAsFixed(1)} cm',
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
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

          // Slider للتحكم
          Slider(
            value: heightCm,
            min: minH,
            max: maxH,
            divisions: (maxH - minH).toInt(),
            onChanged: (v) => setState(() => heightCm = v),
            activeColor: AppTheme.primary,
            inactiveColor: AppTheme.border.withOpacity(0.35),
          ),
        ],
      ),
    );
  }
}
