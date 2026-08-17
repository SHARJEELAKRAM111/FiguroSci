import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/haptics_helper.dart';
import '../../../core/utils/number_formatter.dart';
import '../../history/data/history_repository.dart';
import '../../history/domain/history_item.dart';
import '../../settings/data/settings_repository.dart';
import '../domain/expression_evaluator.dart';
import '../domain/expression_parser.dart';

class CalculatorController extends ChangeNotifier {
  final HistoryRepository _historyRepository;
  final SettingsRepository _settingsRepository;
  final ExpressionParser _parser = ExpressionParser();

  String _expression = '';
  String _result = '0';
  String _previousCalculation = '';
  String? _errorMessage;

  AngleMode _angleMode = AngleMode.deg;
  CalculatorMode _calculatorMode = CalculatorMode.basic;
  ThemeMode _themeMode = ThemeMode.system;

  double _memoryValue = 0.0;
  int _precision = 8;
  bool _hapticsEnabled = true;

  List<HistoryItem> _history = [];

  CalculatorController({
    required HistoryRepository historyRepository,
    required SettingsRepository settingsRepository,
  })  : _historyRepository = historyRepository,
        _settingsRepository = settingsRepository {
    _init();
  }

  // Getters
  String get expression => _expression;
  String get result => _result;
  String get previousCalculation => _previousCalculation;
  String? get errorMessage => _errorMessage;
  AngleMode get angleMode => _angleMode;
  CalculatorMode get calculatorMode => _calculatorMode;
  ThemeMode get themeMode => _themeMode;
  double get memoryValue => _memoryValue;
  bool get hasMemory => _memoryValue != 0.0;
  int get precision => _precision;
  bool get hapticsEnabled => _hapticsEnabled;
  List<HistoryItem> get history => _history;

  void _init() {
    _themeMode = _settingsRepository.loadThemeMode();
    _angleMode = _settingsRepository.loadAngleMode();
    _precision = _settingsRepository.loadPrecision();
    _hapticsEnabled = _settingsRepository.loadHaptics();
    _memoryValue = _settingsRepository.loadMemory();
    _history = _historyRepository.loadHistory();
    notifyListeners();
  }

  // --- Theme & Settings Actions ---
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _settingsRepository.saveThemeMode(mode);
    notifyListeners();
  }

  Future<void> setAngleMode(AngleMode mode) async {
    _angleMode = mode;
    await _settingsRepository.saveAngleMode(mode);
    _evaluateLive();
    notifyListeners();
  }

  Future<void> toggleAngleMode() async {
    final next = AngleMode.values[(_angleMode.index + 1) % AngleMode.values.length];
    await setAngleMode(next);
  }

  void toggleCalculatorMode() {
    HapticsHelper.selectionClick(_hapticsEnabled);
    _calculatorMode = _calculatorMode == CalculatorMode.basic
        ? CalculatorMode.scientific
        : CalculatorMode.basic;
    notifyListeners();
  }

  Future<void> setPrecision(int val) async {
    _precision = val;
    await _settingsRepository.savePrecision(val);
    _evaluateLive();
    notifyListeners();
  }

  Future<void> setHapticsEnabled(bool enabled) async {
    _hapticsEnabled = enabled;
    await _settingsRepository.saveHaptics(enabled);
    notifyListeners();
  }

  // --- Memory Operations ---
  Future<void> memoryClear() async {
    HapticsHelper.lightImpact(_hapticsEnabled);
    _memoryValue = 0.0;
    await _settingsRepository.saveMemory(0.0);
    notifyListeners();
  }

  Future<void> memoryRecall() async {
    HapticsHelper.lightImpact(_hapticsEnabled);
    final valStr = NumberFormatter.format(_memoryValue, precision: _precision);
    appendToken(valStr);
  }

  Future<void> memoryAdd() async {
    HapticsHelper.mediumImpact(_hapticsEnabled);
    final currentVal = _getCurrentValue();
    if (currentVal != null) {
      _memoryValue += currentVal;
      await _settingsRepository.saveMemory(_memoryValue);
      notifyListeners();
    }
  }

  Future<void> memorySubtract() async {
    HapticsHelper.mediumImpact(_hapticsEnabled);
    final currentVal = _getCurrentValue();
    if (currentVal != null) {
      _memoryValue -= currentVal;
      await _settingsRepository.saveMemory(_memoryValue);
      notifyListeners();
    }
  }

  double? _getCurrentValue() {
    try {
      if (_expression.isEmpty && _result != '0') {
        return double.tryParse(_result);
      }
      final ast = _parser.parse(_expression.isEmpty ? '0' : _expression);
      return ExpressionEvaluator(angleMode: _angleMode).evaluate(ast);
    } catch (_) {
      return null;
    }
  }

  // --- Calculator Input Actions ---
  void appendToken(String token) {
    HapticsHelper.lightImpact(_hapticsEnabled);
    _errorMessage = null;

    if (token == '±') {
      _toggleSign();
      return;
    }

    if (token == 'x²') {
      _expression += '^2';
    } else if (token == 'x³') {
      _expression += '^3';
    } else if (token == 'xʸ') {
      _expression += '^';
    } else if (token == '10ˣ') {
      _expression += '10^';
    } else if (token == 'eˣ') {
      _expression += 'e^';
    } else if (token == '1/x') {
      if (_expression.isNotEmpty) {
        _expression = 'recip($_expression)';
      } else {
        _expression += 'recip(';
      }
    } else if (['sin', 'cos', 'tan', 'asin', 'acos', 'atan', 'sinh', 'cosh', 'tanh', 'ln', 'log', 'sqrt', 'cbrt', 'abs'].contains(token)) {
      _expression += '$token(';
    } else if (token == 'sin⁻¹') {
      _expression += 'asin(';
    } else if (token == 'cos⁻¹') {
      _expression += 'acos(';
    } else if (token == 'tan⁻¹') {
      _expression += 'atan(';
    } else if (token == '√') {
      _expression += 'sqrt(';
    } else if (token == '∛') {
      _expression += 'cbrt(';
    } else if (token == 'ⁿ√') {
      _expression += 'nroot(';
    } else if (token == 'π') {
      _expression += 'π';
    } else if (token == 'e') {
      _expression += 'e';
    } else if (token == 'φ') {
      _expression += 'φ';
    } else {
      _expression += token;
    }

    _evaluateLive();
    notifyListeners();
  }

  void _toggleSign() {
    if (_expression.isEmpty) {
      if (_result != '0') {
        _expression = _result.startsWith('-') ? _result.substring(1) : '-$_result';
      }
      return;
    }
    if (_expression.startsWith('-(') && _expression.endsWith(')')) {
      _expression = _expression.substring(2, _expression.length - 1);
    } else if (_expression.startsWith('-')) {
      _expression = _expression.substring(1);
    } else {
      _expression = '-($_expression)';
    }
    _evaluateLive();
  }

  void backspace() {
    HapticsHelper.lightImpact(_hapticsEnabled);
    _errorMessage = null;

    if (_expression.isNotEmpty) {
      // Handle multi-char functions backspacing e.g. 'asin(', 'sqrt('
      final functionPrefixes = ['asin(', 'acos(', 'atan(', 'sinh(', 'cosh(', 'tanh(', 'sqrt(', 'cbrt(', 'nroot(', 'recip('];
      bool removedPrefix = false;
      for (final prefix in functionPrefixes) {
        if (_expression.endsWith(prefix)) {
          _expression = _expression.substring(0, _expression.length - prefix.length);
          removedPrefix = true;
          break;
        }
      }
      if (!removedPrefix) {
        final doublePrefixes = ['sin(', 'cos(', 'tan(', 'log(', 'abs('];
        for (final prefix in doublePrefixes) {
          if (_expression.endsWith(prefix)) {
            _expression = _expression.substring(0, _expression.length - prefix.length);
            removedPrefix = true;
            break;
          }
        }
      }
      if (!removedPrefix) {
        if (_expression.endsWith('ln(')) {
          _expression = _expression.substring(0, _expression.length - 3);
          removedPrefix = true;
        }
      }

      if (!removedPrefix) {
        _expression = _expression.substring(0, _expression.length - 1);
      }
    }

    if (_expression.isEmpty) {
      _result = '0';
    } else {
      _evaluateLive();
    }
    notifyListeners();
  }

  void clear() {
    HapticsHelper.mediumImpact(_hapticsEnabled);
    _expression = '';
    _result = '0';
    _errorMessage = null;
    notifyListeners();
  }

  void clearAll() {
    HapticsHelper.mediumImpact(_hapticsEnabled);
    _expression = '';
    _result = '0';
    _previousCalculation = '';
    _errorMessage = null;
    notifyListeners();
  }

  void evaluateEquals() {
    HapticsHelper.mediumImpact(_hapticsEnabled);

    if (_expression.isEmpty) {
      return;
    }

    try {
      final ast = _parser.parse(_expression);
      final evalResult = ExpressionEvaluator(angleMode: _angleMode).evaluate(ast);
      final formattedResult = NumberFormatter.format(evalResult, precision: _precision);

      _previousCalculation = '$_expression = $formattedResult';
      final item = HistoryItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        expression: _expression,
        result: formattedResult,
        timestamp: DateTime.now(),
      );

      _expression = '';
      _result = formattedResult;
      _errorMessage = null;

      _historyRepository.addItem(item);
      _history = _historyRepository.loadHistory();
    } on ExpressionException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'Invalid expression';
    }
    notifyListeners();
  }

  void _evaluateLive() {
    if (_expression.trim().isEmpty) {
      _result = '0';
      _errorMessage = null;
      return;
    }

    try {
      final ast = _parser.parse(_expression);
      final evalResult = ExpressionEvaluator(angleMode: _angleMode).evaluate(ast);
      _result = NumberFormatter.format(evalResult, precision: _precision);
      _errorMessage = null;
    } catch (_) {
      // During live typing, if partially complete (e.g. "2+"), do not show error yet
    }
  }

  // --- History Actions ---
  void reuseHistoryItem(HistoryItem item) {
    HapticsHelper.lightImpact(_hapticsEnabled);
    _expression = item.expression;
    _result = item.result;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> deleteHistoryItem(String id) async {
    await _historyRepository.removeItem(id);
    _history = _historyRepository.loadHistory();
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _historyRepository.clearAll();
    _history = [];
    notifyListeners();
  }
}
