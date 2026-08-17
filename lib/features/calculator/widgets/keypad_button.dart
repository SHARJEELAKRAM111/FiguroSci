import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';

enum ButtonType {
  number,
  operator,
  scientific,
  equals,
  clear,
}

class KeypadButton extends StatefulWidget {
  final String label;
  final Widget? icon;
  final ButtonType type;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final double fontSize;

  const KeypadButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.type = ButtonType.number,
    this.onLongPress,
    this.fontSize = 20,
  });

  @override
  State<KeypadButton> createState() => _KeypadButtonState();
}

class _KeypadButtonState extends State<KeypadButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final figuroColors = theme.extension<FiguroColors>()!;

    Color bgColor;
    Color textColor;

    switch (widget.type) {
      case ButtonType.number:
        bgColor = figuroColors.numberButton;
        textColor = figuroColors.numberText;
        break;
      case ButtonType.operator:
        bgColor = figuroColors.operatorButton;
        textColor = figuroColors.operatorText;
        break;
      case ButtonType.scientific:
        bgColor = figuroColors.scientificButton;
        textColor = figuroColors.scientificText;
        break;
      case ButtonType.equals:
        bgColor = figuroColors.equalsButton;
        textColor = figuroColors.equalsText;
        break;
      case ButtonType.clear:
        bgColor = figuroColors.clearButton;
        textColor = figuroColors.clearText;
        break;
    }

    return ScaleTransition(
      scale: _scaleAnimation,
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          onTapCancel: _onTapCancel,
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          splashColor: textColor.withValues(alpha: 0.15),
          highlightColor: textColor.withValues(alpha: 0.08),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: figuroColors.border.withValues(alpha: 0.5),
                width: 0.8,
              ),
            ),
            child: widget.icon ??
                Text(
                  widget.label,
                  style: TextStyle(
                    color: textColor,
                    fontSize: widget.fontSize,
                    fontWeight: widget.type == ButtonType.number ? FontWeight.w500 : FontWeight.w600,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
