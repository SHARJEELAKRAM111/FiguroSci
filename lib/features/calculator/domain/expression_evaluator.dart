import 'dart:math' as math;
import '../../../core/constants/app_constants.dart';
import 'ast.dart';
import 'expression_parser.dart';

class ExpressionEvaluator {
  final AngleMode angleMode;

  const ExpressionEvaluator({this.angleMode = AngleMode.deg});

  /// Evaluates an AST Node into a double result.
  double evaluate(ASTNode node) {
    if (node is NumberNode) {
      return node.value;
    }

    if (node is ConstantNode) {
      switch (node.name) {
        case 'pi':
          return math.pi;
        case 'e':
          return math.e;
        case 'phi':
          return 1.6180339887498948482;
        default:
          throw ExpressionException('Unknown constant "${node.name}"');
      }
    }

    if (node is UnaryNode) {
      final operand = evaluate(node.operand);
      if (node.isPostfix) {
        if (node.operator == '!') {
          return _factorial(operand);
        } else if (node.operator == '%') {
          return operand / 100.0;
        }
      } else {
        if (node.operator == '-') {
          return -operand;
        } else if (node.operator == '+') {
          return operand;
        }
      }
    }

    if (node is BinaryNode) {
      final left = evaluate(node.left);
      final right = evaluate(node.right);

      switch (node.operator) {
        case '+':
          return left + right;
        case '-':
          return left - right;
        case '*':
          return left * right;
        case '/':
          if (right == 0) {
            throw ExpressionException('Division by zero');
          }
          return left / right;
        case '^':
          final res = math.pow(left, right).toDouble();
          if (res.isNaN) throw ExpressionException('Math error');
          return res;
        case 'mod':
          if (right == 0) throw ExpressionException('Division by zero');
          return left % right;
        default:
          throw ExpressionException('Unknown binary operator "${node.operator}"');
      }
    }

    if (node is FunctionNode) {
      if (node.args.isEmpty) {
        throw ExpressionException('Function "${node.name}" requires at least 1 argument');
      }
      final argValues = node.args.map(evaluate).toList();
      final x = argValues[0];

      switch (node.name) {
        // Trigonometric
        case 'sin':
          return math.sin(_toRadians(x));
        case 'cos':
          return math.cos(_toRadians(x));
        case 'tan':
          final rad = _toRadians(x);
          final cosVal = math.cos(rad);
          if (cosVal.abs() < 1e-15) throw ExpressionException('Math error');
          return math.tan(rad);
        case 'cot':
          final tanVal = math.tan(_toRadians(x));
          if (tanVal == 0) throw ExpressionException('Math error');
          return 1.0 / tanVal;
        case 'sec':
          final cosVal = math.cos(_toRadians(x));
          if (cosVal == 0) throw ExpressionException('Math error');
          return 1.0 / cosVal;
        case 'csc':
          final sinVal = math.sin(_toRadians(x));
          if (sinVal == 0) throw ExpressionException('Math error');
          return 1.0 / sinVal;

        // Inverse Trigonometric
        case 'asin':
          if (x < -1 || x > 1) throw ExpressionException('Math error');
          return _fromRadians(math.asin(x));
        case 'acos':
          if (x < -1 || x > 1) throw ExpressionException('Math error');
          return _fromRadians(math.acos(x));
        case 'atan':
          return _fromRadians(math.atan(x));

        // Hyperbolic
        case 'sinh':
          return (math.exp(x) - math.exp(-x)) / 2.0;
        case 'cosh':
          return (math.exp(x) + math.exp(-x)) / 2.0;
        case 'tanh':
          final e2x = math.exp(2 * x);
          return (e2x - 1) / (e2x + 1);

        // Exponential & Logarithmic
        case 'ln':
          if (x <= 0) throw ExpressionException('Math error');
          return math.log(x);
        case 'log':
          if (x <= 0) throw ExpressionException('Math error');
          return math.log(x) / math.ln10;
        case 'log2':
          if (x <= 0) throw ExpressionException('Math error');
          return math.log(x) / math.ln2;
        case 'exp':
          return math.exp(x);

        // Roots & Powers
        case 'sqrt':
          if (x < 0) throw ExpressionException('Math error');
          return math.sqrt(x);
        case 'cbrt':
          return x < 0 ? -math.pow(-x, 1 / 3.0).toDouble() : math.pow(x, 1 / 3.0).toDouble();
        case 'nroot':
          if (node.args.length < 2) throw ExpressionException('nroot requires 2 arguments: nroot(x, n)');
          final n = argValues[1];
          if (n == 0) throw ExpressionException('Math error');
          return math.pow(x, 1 / n).toDouble();

        // Misc
        case 'abs':
          return x.abs();
        case 'recip':
          if (x == 0) throw ExpressionException('Division by zero');
          return 1.0 / x;
        case 'fact':
          return _factorial(x);

        default:
          throw ExpressionException('Unknown function "${node.name}"');
      }
    }

    throw ExpressionException('Invalid AST node');
  }

  double _toRadians(double val) {
    switch (angleMode) {
      case AngleMode.deg:
        return val * math.pi / 180.0;
      case AngleMode.rad:
        return val;
      case AngleMode.grad:
        return val * math.pi / 200.0;
    }
  }

  double _fromRadians(double rad) {
    switch (angleMode) {
      case AngleMode.deg:
        return rad * 180.0 / math.pi;
      case AngleMode.rad:
        return rad;
      case AngleMode.grad:
        return rad * 200.0 / math.pi;
    }
  }

  double _factorial(double n) {
    if (n < 0 || n != n.roundToDouble()) {
      throw ExpressionException('Factorial requires non-negative integer');
    }
    final intVal = n.toInt();
    if (intVal > 170) {
      throw ExpressionException('Result too large');
    }
    double result = 1.0;
    for (int i = 2; i <= intVal; i++) {
      result *= i;
    }
    return result;
  }
}
