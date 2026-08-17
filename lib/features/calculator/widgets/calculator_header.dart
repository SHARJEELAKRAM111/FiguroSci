import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../presentation/calculator_controller.dart';
import '../../history/presentation/history_sheet.dart';
import '../../settings/presentation/settings_screen.dart';
import '../../../shared/widgets/figuro_logo.dart';

class CalculatorHeader extends StatelessWidget {
  final CalculatorController controller;

  const CalculatorHeader({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final figuroColors = theme.extension<FiguroColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            const FiguroLogo(size: 24),

            const SizedBox(width: 12),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Angle Mode Badge (DEG / RAD / GRAD)
                InkWell(
                  onTap: controller.toggleAngleMode,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: figuroColors.scientificButton,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: figuroColors.border, width: 1),
                    ),
                    child: Text(
                      controller.angleMode.label,
                      style: TextStyle(
                        color: figuroColors.scientificText,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 6),

                // Mode Toggle (Basic / Sci)
                InkWell(
                  onTap: controller.toggleCalculatorMode,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: figuroColors.operatorButton,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: figuroColors.border, width: 1),
                    ),
                    child: Text(
                      controller.calculatorMode == CalculatorMode.basic ? 'Basic' : 'Sci',
                      style: TextStyle(
                        color: figuroColors.operatorText,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 2),

                // History Button
                IconButton(
                  icon: const Icon(Icons.history_rounded, size: 20),
                  tooltip: 'Calculation History',
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => HistorySheet(controller: controller),
                    );
                  },
                ),

                const SizedBox(width: 2),

                // Settings Button
                IconButton(
                  icon: const Icon(Icons.settings_outlined, size: 20),
                  tooltip: 'Settings',
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => SettingsScreen(controller: controller),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
