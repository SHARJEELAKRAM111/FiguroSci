abstract class AppConstants {
  static const String appName = 'FiguroSci';
  static const String appVersion = '1.0.0';
  static const String appSubtitle = 'Modern Scientific Calculator';

  // Storage keys
  static const String keyHistory = 'figuro_sci_history';
  static const String keyThemeMode = 'figuro_sci_theme_mode';
  static const String keyAngleMode = 'figuro_sci_angle_mode';
  static const String keyPrecision = 'figuro_sci_precision';
  static const String keyHaptics = 'figuro_sci_haptics';
  static const String keyMemory = 'figuro_sci_memory';
}

enum AngleMode {
  deg('DEG'),
  rad('RAD'),
  grad('GRAD');

  final String label;
  const AngleMode(this.label);
}

enum CalculatorMode {
  basic('Basic'),
  scientific('Scientific');

  final String label;
  const CalculatorMode(this.label);
}
