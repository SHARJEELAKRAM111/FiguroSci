abstract class NumberFormatter {
  /// Format double [value] with maximum decimal precision [precision].
  static String format(double value, {int precision = 8}) {
    if (value.isNaN) return 'Invalid expression';
    if (value.isInfinite) return value.isNegative ? '-Infinity' : 'Infinity';

    // Treat near-zero numbers caused by double precision float trig inaccuracies as 0
    if (value.abs() < 1e-15) {
      return '0';
    }

    // Convert integer exact values cleanly
    if (value == value.roundToDouble() && value.abs() < 1e12) {
      return value.toInt().toString();
    }

    // Use scientific notation for very large or very small magnitude non-zero numbers
    final absVal = value.abs();
    if (absVal >= 1e12 || (absVal < 1e-6 && absVal > 0)) {
      return value.toStringAsExponential(precision).replaceAll(RegExp(r'0+e'), 'e').replaceAll(RegExp(r'\.e'), 'e');
    }

    // Standard fixed formatting with precision
    String formatted = value.toStringAsFixed(precision);
    if (formatted.contains('.')) {
      // Trim trailing zeros and trailing decimal point
      formatted = formatted.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    }

    return formatted;
  }
}
