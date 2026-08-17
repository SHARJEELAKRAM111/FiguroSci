import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/app.dart';
import 'features/calculator/presentation/calculator_controller.dart';
import 'features/history/data/history_repository.dart';
import 'features/settings/data/settings_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final historyRepo = HistoryRepository(prefs);
  final settingsRepo = SettingsRepository(prefs);

  final controller = CalculatorController(
    historyRepository: historyRepo,
    settingsRepository: settingsRepo,
  );

  runApp(FiguroSciApp(controller: controller));
}
