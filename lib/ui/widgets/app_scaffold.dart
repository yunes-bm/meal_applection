import 'package:flutter/material.dart';
import 'package:meal_application/app/theme.dart';
import 'package:meal_application/ui/widgets/primary_button.dart';

class AppScaffold extends StatelessWidget {
  final String question;
  final String subtitle;
  final Widget child;
  final String buttonText;
  final VoidCallback onNext;

  const AppScaffold({
    super.key,
    required this.question,
    required this.subtitle,
    required this.child,
    required this.onNext,
    this.buttonText = 'Next',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(), // فقط سهم رجوع
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              const SizedBox(height: 18),
              Text(
                question,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 10),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 28),
              Expanded(child: child),
              const SizedBox(height: 18),
              PrimaryButton(text: buttonText, onPressed: onNext),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
