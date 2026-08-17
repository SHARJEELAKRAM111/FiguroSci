import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';

class SettingsRepository {
  final SharedPreferences _prefs;

  SettingsRepository(this._prefs);

  ThemeMode loadThemeMode() {
    final val = _prefs.getString(AppConstants.keyThemeMode);
    if (val == 'light') return ThemeMode.light;
    if (val == 'dark') return ThemeMode.dark;
    return ThemeMode.system;
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    String val = 'system';
    if (mode == ThemeMode.light) val = 'light';
    if (mode == ThemeMode.dark) val = 'dark';
    await _prefs.setString(AppConstants.keyThemeMode, val);
  }

  AngleMode loadAngleMode() {
    final val = _prefs.getString(AppConstants.keyAngleMode);
    if (val == 'RAD') return AngleMode.rad;
    if (val == 'GRAD') return AngleMode.grad;
    return AngleMode.deg;
  }

  Future<void> saveAngleMode(AngleMode mode) async {
    await _prefs.setString(AppConstants.keyAngleMode, mode.name.toUpperCase());
  }

  int loadPrecision() {
    return _prefs.getInt(AppConstants.keyPrecision) ?? 8;
  }

  Future<void> savePrecision(int precision) async {
    await _prefs.setInt(AppConstants.keyPrecision, precision);
  }

  bool loadHaptics() {
    return _prefs.getBool(AppConstants.keyHaptics) ?? true;
  }

  Future<void> saveHaptics(bool enabled) async {
    await _prefs.setBool(AppConstants.keyHaptics, enabled);
  }

  double loadMemory() {
    return _prefs.getDouble(AppConstants.keyMemory) ?? 0.0;
  }

  Future<void> saveMemory(double value) async {
    await _prefs.setDouble(AppConstants.keyMemory, value);
  }
}
