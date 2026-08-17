import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../features/calculator/presentation/calculator_controller.dart';
import '../features/splash/presentation/splash_screen.dart';
import 'theme/app_theme.dart';

class FiguroSciApp extends StatelessWidget {
  final CalculatorController controller;

  const FiguroSciApp({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: controller.themeMode,
          home: SplashScreen(controller: controller),
        );
      },
    );
  }
}
