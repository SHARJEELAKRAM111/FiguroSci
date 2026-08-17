import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../app/theme/app_colors.dart';
import '../presentation/calculator_controller.dart';

class CalculatorDisplay extends StatefulWidget {
  final CalculatorController controller;

  const CalculatorDisplay({
    super.key,
    required this.controller,
  });

  @override
  State<CalculatorDisplay> createState() => _CalculatorDisplayState();
}

class _CalculatorDisplayState extends State<CalculatorDisplay> {
  final ScrollController _exprScrollController = ScrollController();

  @override
  void didUpdateWidget(covariant CalculatorDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_exprScrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_exprScrollController.hasClients) {
          _exprScrollController.animateTo(
            _exprScrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _exprScrollController.dispose();
    super.dispose();
  }

  void _copyToClipboard(BuildContext context, String text, String label) {
    if (text.isEmpty) return;
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final controller = widget.controller;

    final errorColor = isDark ? AppColors.darkError : AppColors.lightError;
    final textPrimary = isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final textMuted = isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted;

    // Show expression line if expression contains operators/functions or differs from result
    final bool showExpressionLine = controller.expression.isNotEmpty &&
        (controller.expression != controller.result ||
            RegExp(r'[\+\-\*\/\^\(\)\%\!\=\sa-zA-Z]').hasMatch(controller.expression));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Action bar (Memory badge & Copy buttons)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (controller.hasMemory)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkAccent.withValues(alpha: 0.2)
                        : AppColors.lightPrimary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.memory,
                        size: 12,
                        color: isDark ? AppColors.darkAccent : AppColors.lightPrimary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'M',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkAccent : AppColors.lightPrimary,
                        ),
                      ),
                    ],
                  ),
                )
              else
                const SizedBox.shrink(),

              Row(
                children: [
                  if (controller.expression.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      tooltip: 'Copy expression',
                      color: textMuted,
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(4),
                      onPressed: () => _copyToClipboard(context, controller.expression, 'Expression'),
                    ),
                  IconButton(
                    icon: const Icon(Icons.content_copy_outlined, size: 16),
                    tooltip: 'Copy result',
                    color: textMuted,
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(4),
                    onPressed: () => _copyToClipboard(context, controller.result, 'Result'),
                  ),
                ],
              ),
            ],
          ),

          // Main Display Text Area wrapped in FittedBox so it NEVER overflows
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Previous calculation line
                  if (controller.previousCalculation.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        controller.previousCalculation,
                        style: TextStyle(
                          color: textMuted,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                  // Active Expression Line
                  if (showExpressionLine)
                    Container(
                      height: 26,
                      alignment: Alignment.centerRight,
                      child: SingleChildScrollView(
                        controller: _exprScrollController,
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: Text(
                          controller.expression,
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 19,
                            height: 1.2,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 2),

                  // Main Result or Error Line
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 150),
                    child: controller.errorMessage != null
                        ? Container(
                            key: const ValueKey('error'),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: errorColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              controller.errorMessage!,
                              style: TextStyle(
                                color: errorColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : Text(
                            controller.result,
                            key: const ValueKey('result'),
                            style: TextStyle(
                              color: textPrimary,
                              fontSize: 38,
                              height: 1.1,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -1.0,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
