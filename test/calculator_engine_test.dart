import 'package:figuro_sci/core/constants/app_constants.dart';
import 'package:figuro_sci/features/calculator/domain/expression_evaluator.dart';
import 'package:figuro_sci/features/calculator/domain/expression_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final parser = ExpressionParser();

  double eval(String expr, {AngleMode mode = AngleMode.deg}) {
    final ast = parser.parse(expr);
    return ExpressionEvaluator(angleMode: mode).evaluate(ast);
  }

  group('Basic Operations', () {
    test('Addition, subtraction, multiplication, division', () {
      expect(eval('2 + 3 * 4'), equals(14));
      expect(eval('(2 + 3) * 4'), equals(20));
      expect(eval('10 - 4 / 2'), equals(8));
      expect(eval('2.5 * 4'), equals(10));
    });

    test('Powers and roots', () {
      expect(eval('2^4'), equals(16));
      expect(eval('sqrt(25)'), equals(5));
      expect(eval('cbrt(27)'), equals(3));
    });

    test('Implicit multiplication', () {
      expect(eval('2pi'), closeTo(6.2831853, 1e-4));
      expect(eval('3(4+5)'), equals(27));
      expect(eval('5sqrt(25)'), equals(25));
    });

    test('Factorial & Percent', () {
      expect(eval('5!'), equals(120));
      expect(eval('0!'), equals(1));
      expect(eval('50%'), equals(0.5));
    });
  });

  group('Trigonometry and Angle Modes', () {
    test('DEG mode', () {
      expect(eval('sin(90)', mode: AngleMode.deg), closeTo(1.0, 1e-6));
      expect(eval('cos(0)', mode: AngleMode.deg), closeTo(1.0, 1e-6));
      expect(eval('tan(45)', mode: AngleMode.deg), closeTo(1.0, 1e-6));
    });

    test('RAD mode', () {
      expect(eval('sin(pi / 2)', mode: AngleMode.rad), closeTo(1.0, 1e-6));
      expect(eval('cos(pi)', mode: AngleMode.rad), closeTo(-1.0, 1e-6));
    });

    test('GRAD mode', () {
      expect(eval('sin(100)', mode: AngleMode.grad), closeTo(1.0, 1e-6));
    });
  });

  group('Error Handling', () {
    test('Division by zero throws exception', () {
      expect(() => eval('5 / 0'), throwsA(isA<ExpressionException>()));
    });

    test('Invalid domain throws exception', () {
      expect(() => eval('sqrt(-4)'), throwsA(isA<ExpressionException>()));
      expect(() => eval('ln(-1)'), throwsA(isA<ExpressionException>()));
    });
  });
}
