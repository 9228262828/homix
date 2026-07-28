import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'data/inventory_controller.dart';
import 'features/home_shell.dart';
import 'features/onboarding_page.dart';

class HomixApp extends StatelessWidget {
  const HomixApp({super.key, required this.controller});

  final InventoryController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Homix',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: controller.themeMode,
          home: controller.onboardingCompleted
              ? HomeShell(controller: controller)
              : OnboardingPage(controller: controller),
        );
      },
    );
  }
}
