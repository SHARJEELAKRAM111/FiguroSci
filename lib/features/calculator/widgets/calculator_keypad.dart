import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../presentation/calculator_controller.dart';
import 'keypad_button.dart';

class CalculatorKeypad extends StatelessWidget {
  final CalculatorController controller;

  const CalculatorKeypad({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isScientific = controller.calculatorMode == CalculatorMode.scientific;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final isWide = availableWidth >= 600;

        if (isWide) {
          // On wide screens (tablets / desktop), show Scientific panel side-by-side with Basic panel
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 5,
                child: _buildScientificPanel(context, fontSize: 15),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 4,
                child: _buildBasicPanel(context),
              ),
            ],
          );
        }

        // On portrait mobile screens, dynamically flex scientific panel and basic panel
        return Column(
          children: [
            if (isScientific)
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 6.0),
                  child: _buildScientificPanel(context, fontSize: 12),
                ),
              ),
            Expanded(
              flex: 5,
              child: _buildBasicPanel(context),
            ),
          ],
        );
      },
    );
  }

  Widget _buildScientificPanel(BuildContext context, {double fontSize = 13}) {
    final buttons = [
      ['sin', 'cos', 'tan', 'ln', 'log'],
      ['sin⁻¹', 'cos⁻¹', 'tan⁻¹', 'e', 'π'],
      ['sinh', 'cosh', 'tanh', 'x²', '√'],
      ['x³', 'xʸ', '10ˣ', 'eˣ', '∛'],
      ['!', '%', 'abs', '1/x', 'mod'],
    ];

    return Column(
      children: buttons.map((row) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: row.map((label) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: label,
                      fontSize: fontSize,
                      type: ButtonType.scientific,
                      onTap: () => controller.appendToken(label),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBasicPanel(BuildContext context) {
    return Column(
      children: [
        // Row 1: C, (, ), ⌫, ÷
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: 'C',
                      type: ButtonType.clear,
                      onTap: controller.clear,
                      onLongPress: controller.clearAll,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '(',
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken('('),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: ')',
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken(')'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '⌫',
                      type: ButtonType.clear,
                      icon: const Icon(Icons.backspace_outlined, size: 18),
                      onTap: controller.backspace,
                      onLongPress: controller.clear,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '÷',
                      fontSize: 20,
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken('÷'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Row 2: 7, 8, 9, ×
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '7',
                      onTap: () => controller.appendToken('7'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '8',
                      onTap: () => controller.appendToken('8'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '9',
                      onTap: () => controller.appendToken('9'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '×',
                      fontSize: 20,
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken('×'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Row 3: 4, 5, 6, -
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '4',
                      onTap: () => controller.appendToken('4'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '5',
                      onTap: () => controller.appendToken('5'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '6',
                      onTap: () => controller.appendToken('6'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '−',
                      fontSize: 20,
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken('−'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Row 4: 1, 2, 3, +
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '1',
                      onTap: () => controller.appendToken('1'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '2',
                      onTap: () => controller.appendToken('2'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '3',
                      onTap: () => controller.appendToken('3'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '+',
                      fontSize: 20,
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken('+'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Row 5: ±, 0, ., =
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '±',
                      type: ButtonType.operator,
                      onTap: () => controller.appendToken('±'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '0',
                      onTap: () => controller.appendToken('0'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '.',
                      fontSize: 20,
                      onTap: () => controller.appendToken('.'),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: KeypadButton(
                      label: '=',
                      fontSize: 22,
                      type: ButtonType.equals,
                      onTap: controller.evaluateEquals,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
