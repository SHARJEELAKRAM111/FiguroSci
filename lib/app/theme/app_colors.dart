import 'package:flutter/material.dart';

/// Centralized FiguroSci Color System for Light and Dark themes.
abstract class AppColors {
  // Brand Colors
  static const Color brandPrimary = Color(0xFF0F766E);
  static const Color brandPrimaryLight = Color(0xFF14B8A6);
  static const Color brandAccent = Color(0xFF22D3EE);
  static const Color brandDark = Color(0xFF0B1120);
  static const Color brandLight = Color(0xFFF8FAFC);

  // Gradient: #0F766E -> #14B8A6 -> #22D3EE
  static const LinearGradient brandGradient = LinearGradient(
    colors: [
      Color(0xFF0F766E),
      Color(0xFF14B8A6),
      Color(0xFF22D3EE),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Light Theme Palette
  static const Color lightPrimary = Color(0xFF0F766E);
  static const Color lightPrimaryLight = Color(0xFF14B8A6);
  static const Color lightPrimaryDark = Color(0xFF115E59);
  static const Color lightAccent = Color(0xFF22D3EE);
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF1F5F9);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF64748B);
  static const Color lightTextMuted = Color(0xFF94A3B8);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightDivider = Color(0xFFCBD5E1);
  static const Color lightNumberButton = Color(0xFFF1F5F9);
  static const Color lightNumberButtonPressed = Color(0xFFE2E8F0);
  static const Color lightOperator = Color(0xFFCCFBF1);
  static const Color lightOperatorText = Color(0xFF0F766E);
  static const Color lightScientificButton = Color(0xFFE0F2FE);
  static const Color lightScientificText = Color(0xFF0369A1);
  static const Color lightEquals = Color(0xFF0F766E);
  static const Color lightEqualsText = Color(0xFFFFFFFF);
  static const Color lightClear = Color(0xFFFEE2E2);
  static const Color lightClearText = Color(0xFFDC2626);
  static const Color lightSuccess = Color(0xFF10B981);
  static const Color lightWarning = Color(0xFFF59E0B);
  static const Color lightError = Color(0xFFEF4444);
  static const Color lightInfo = Color(0xFF0EA5E9);

  // Dark Theme Palette
  static const Color darkPrimary = Color(0xFF2DD4BF);
  static const Color darkPrimaryLight = Color(0xFF5EEAD4);
  static const Color darkPrimaryDark = Color(0xFF0F766E);
  static const Color darkAccent = Color(0xFF22D3EE);
  static const Color darkBackground = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkSurfaceVariant = Color(0xFF1E293B);
  static const Color darkCard = Color(0xFF172033);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);
  static const Color darkTextMuted = Color(0xFF94A3B8);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkDivider = Color(0xFF1E293B);
  static const Color darkNumberButton = Color(0xFF1E293B);
  static const Color darkNumberButtonPressed = Color(0xFF334155);
  static const Color darkOperator = Color(0xFF134E4A);
  static const Color darkOperatorText = Color(0xFF5EEAD4);
  static const Color darkScientificButton = Color(0xFF164E63);
  static const Color darkScientificText = Color(0xFF67E8F9);
  static const Color darkEquals = Color(0xFF14B8A6);
  static const Color darkEqualsText = Color(0xFF042F2E);
  static const Color darkClear = Color(0xFF450A0A);
  static const Color darkClearText = Color(0xFFFCA5A5);
  static const Color darkSuccess = Color(0xFF34D399);
  static const Color darkWarning = Color(0xFFFBBF24);
  static const Color darkError = Color(0xFFF87171);
  static const Color darkInfo = Color(0xFF38BDF8);
}

/// Dynamic theme extension for custom button colors in FiguroSci.
class FiguroColors extends ThemeExtension<FiguroColors> {
  final Color numberButton;
  final Color numberButtonPressed;
  final Color numberText;
  final Color operatorButton;
  final Color operatorText;
  final Color scientificButton;
  final Color scientificText;
  final Color equalsButton;
  final Color equalsText;
  final Color clearButton;
  final Color clearText;
  final Color border;
  final Color cardBg;

  const FiguroColors({
    required this.numberButton,
    required this.numberButtonPressed,
    required this.numberText,
    required this.operatorButton,
    required this.operatorText,
    required this.scientificButton,
    required this.scientificText,
    required this.equalsButton,
    required this.equalsText,
    required this.clearButton,
    required this.clearText,
    required this.border,
    required this.cardBg,
  });

  static const FiguroColors light = FiguroColors(
    numberButton: AppColors.lightNumberButton,
    numberButtonPressed: AppColors.lightNumberButtonPressed,
    numberText: AppColors.lightTextPrimary,
    operatorButton: AppColors.lightOperator,
    operatorText: AppColors.lightOperatorText,
    scientificButton: AppColors.lightScientificButton,
    scientificText: AppColors.lightScientificText,
    equalsButton: AppColors.lightEquals,
    equalsText: AppColors.lightEqualsText,
    clearButton: AppColors.lightClear,
    clearText: AppColors.lightClearText,
    border: AppColors.lightBorder,
    cardBg: AppColors.lightCard,
  );

  static const FiguroColors dark = FiguroColors(
    numberButton: AppColors.darkNumberButton,
    numberButtonPressed: AppColors.darkNumberButtonPressed,
    numberText: AppColors.darkTextPrimary,
    operatorButton: AppColors.darkOperator,
    operatorText: AppColors.darkOperatorText,
    scientificButton: AppColors.darkScientificButton,
    scientificText: AppColors.darkScientificText,
    equalsButton: AppColors.darkEquals,
    equalsText: AppColors.darkEqualsText,
    clearButton: AppColors.darkClear,
    clearText: AppColors.darkClearText,
    border: AppColors.darkBorder,
    cardBg: AppColors.darkCard,
  );

  @override
  FiguroColors copyWith({
    Color? numberButton,
    Color? numberButtonPressed,
    Color? numberText,
    Color? operatorButton,
    Color? operatorText,
    Color? scientificButton,
    Color? scientificText,
    Color? equalsButton,
    Color? equalsText,
    Color? clearButton,
    Color? clearText,
    Color? border,
    Color? cardBg,
  }) {
    return FiguroColors(
      numberButton: numberButton ?? this.numberButton,
      numberButtonPressed: numberButtonPressed ?? this.numberButtonPressed,
      numberText: numberText ?? this.numberText,
      operatorButton: operatorButton ?? this.operatorButton,
      operatorText: operatorText ?? this.operatorText,
      scientificButton: scientificButton ?? this.scientificButton,
      scientificText: scientificText ?? this.scientificText,
      equalsButton: equalsButton ?? this.equalsButton,
      equalsText: equalsText ?? this.equalsText,
      clearButton: clearButton ?? this.clearButton,
      clearText: clearText ?? this.clearText,
      border: border ?? this.border,
      cardBg: cardBg ?? this.cardBg,
    );
  }

  @override
  FiguroColors lerp(ThemeExtension<FiguroColors>? other, double t) {
    if (other is! FiguroColors) return this;
    return FiguroColors(
      numberButton: Color.lerp(numberButton, other.numberButton, t)!,
      numberButtonPressed: Color.lerp(numberButtonPressed, other.numberButtonPressed, t)!,
      numberText: Color.lerp(numberText, other.numberText, t)!,
      operatorButton: Color.lerp(operatorButton, other.operatorButton, t)!,
      operatorText: Color.lerp(operatorText, other.operatorText, t)!,
      scientificButton: Color.lerp(scientificButton, other.scientificButton, t)!,
      scientificText: Color.lerp(scientificText, other.scientificText, t)!,
      equalsButton: Color.lerp(equalsButton, other.equalsButton, t)!,
      equalsText: Color.lerp(equalsText, other.equalsText, t)!,
      clearButton: Color.lerp(clearButton, other.clearButton, t)!,
      clearText: Color.lerp(clearText, other.clearText, t)!,
      border: Color.lerp(border, other.border, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
    );
  }
}
