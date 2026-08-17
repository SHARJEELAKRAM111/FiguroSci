import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../presentation/calculator_controller.dart';

class MemoryBar extends StatelessWidget {
  final CalculatorController controller;

  const MemoryBar({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final figuroColors = theme.extension<FiguroColors>()!;
    final hasMem = controller.hasMemory;

    Widget buildMemoryBtn(String label, VoidCallback onPressed, {bool highlight = false}) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Material(
            color: highlight && hasMem
                ? figuroColors.operatorButton
                : figuroColors.numberButton,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                height: 36,
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: highlight && hasMem
                        ? figuroColors.operatorText
                        : (hasMem ? figuroColors.numberText : figuroColors.numberText.withValues(alpha: 0.5)),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        buildMemoryBtn('MC', controller.memoryClear),
        buildMemoryBtn('MR', controller.memoryRecall, highlight: true),
        buildMemoryBtn('M+', controller.memoryAdd),
        buildMemoryBtn('M−', controller.memorySubtract),
      ],
    );
  }
}
