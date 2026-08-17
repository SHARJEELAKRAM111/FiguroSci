import 'package:flutter/services.dart';

abstract class HapticsHelper {
  static void lightImpact(bool enabled) {
    if (enabled) {
      HapticFeedback.lightImpact();
    }
  }

  static void mediumImpact(bool enabled) {
    if (enabled) {
      HapticFeedback.mediumImpact();
    }
  }

  static void selectionClick(bool enabled) {
    if (enabled) {
      HapticFeedback.selectionClick();
    }
  }
}
