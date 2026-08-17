import 'package:figuro_sci/app/app.dart';
import 'package:figuro_sci/features/calculator/presentation/calculator_controller.dart';
import 'package:figuro_sci/features/history/data/history_repository.dart';
import 'package:figuro_sci/features/settings/data/settings_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('FiguroSci app launches cleanly', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final controller = CalculatorController(
      historyRepository: HistoryRepository(prefs),
      settingsRepository: SettingsRepository(prefs),
    );

    await tester.pumpWidget(FiguroSciApp(controller: controller));
    await tester.pumpAndSettle();

    // Verify title and initial zero result
    expect(find.text('FiguroSci'), findsOneWidget);
    expect(find.text('0'), findsWidgets);
  });
}
