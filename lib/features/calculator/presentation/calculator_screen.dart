import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/calculator_display.dart';
import '../widgets/calculator_header.dart';
import '../widgets/calculator_keypad.dart';
import '../widgets/memory_bar.dart';
import 'calculator_controller.dart';

class CalculatorScreen extends StatefulWidget {
  final CalculatorController controller;

  const CalculatorScreen({
    super.key,
    required this.controller,
  });

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return;

    final controller = widget.controller;

    if (event.logicalKey == LogicalKeyboardKey.enter || event.logicalKey == LogicalKeyboardKey.numpadEnter || event.character == '=') {
      controller.evaluateEquals();
    } else if (event.logicalKey == LogicalKeyboardKey.backspace) {
      controller.backspace();
    } else if (event.logicalKey == LogicalKeyboardKey.escape) {
      controller.clear();
    } else if (event.character != null && event.character!.isNotEmpty) {
      final char = event.character!;
      if (RegExp(r'[0-9\.\+\-\*\/\^\(\)\%]').hasMatch(char)) {
        String token = char;
        if (char == '*') token = '×';
        if (char == '/') token = '÷';
        if (char == '-') token = '−';
        controller.appendToken(token);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;

    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        body: SafeArea(
          child: ListenableBuilder(
            listenable: controller,
            builder: (context, _) {
              return Column(
                children: [
                  // App Header
                  CalculatorHeader(controller: controller),

                  // Display Area
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                      child: CalculatorDisplay(controller: controller),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Memory Action Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: MemoryBar(controller: controller),
                  ),

                  const SizedBox(height: 10),

                  // Keypad Area
                  Expanded(
                    flex: 7,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
                      child: CalculatorKeypad(controller: controller),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
