import 'ast.dart';
import 'token.dart';

class ExpressionException implements Exception {
  final String message;
  ExpressionException(this.message);

  @override
  String toString() => message;
}

class ExpressionParser {
  /// Tokenize raw expression input string into a list of tokens with implicit multiplication.
  List<Token> lex(String input) {
    // Standardize representation of mathematical symbols
    String s = input
        .replaceAll('×', '*')
        .replaceAll('·', '*')
        .replaceAll('÷', '/')
        .replaceAll('−', '-')
        .replaceAll('√', 'sqrt')
        .replaceAll('∛', 'cbrt')
        .replaceAll('π', 'pi')
        .replaceAll('φ', 'phi')
        .replaceAll('sin⁻¹', 'asin')
        .replaceAll('cos⁻¹', 'acos')
        .replaceAll('tan⁻¹', 'atan')
        .replaceAll('log₂', 'log2');

    final rawTokens = <Token>[];
    int i = 0;

    while (i < s.length) {
      final char = s[i];

      if (RegExp(r'\s').hasMatch(char)) {
        i++;
        continue;
      }

      // Numbers (including decimals)
      if (RegExp(r'[0-9\.]').hasMatch(char)) {
        int start = i;
        while (i < s.length && RegExp(r'[0-9\.]').hasMatch(s[i])) {
          i++;
        }
        // Handle scientific notation e.g. 1e5 or 2.5e-3 if present in string
        if (i < s.length && s[i] == 'e' && i + 1 < s.length && (RegExp(r'[0-9\+-]').hasMatch(s[i + 1]))) {
          i++; // skip 'e'
          if (s[i] == '+' || s[i] == '-') i++;
          while (i < s.length && RegExp(r'[0-9]').hasMatch(s[i])) {
            i++;
          }
        }
        rawTokens.add(Token(TokenType.number, s.substring(start, i)));
        continue;
      }

      // Identifiers: functions & constants
      if (RegExp(r'[a-zA-Z]').hasMatch(char)) {
        int start = i;
        while (i < s.length && RegExp(r'[a-zA-Z0-9]').hasMatch(s[i])) {
          i++;
        }
        final name = s.substring(start, i);
        if (name == 'pi' || name == 'e' || name == 'phi') {
          rawTokens.add(Token(TokenType.constant, name));
        } else if (name == 'mod') {
          rawTokens.add(const Token(TokenType.operator, 'mod'));
        } else {
          rawTokens.add(Token(TokenType.function, name));
        }
        continue;
      }

      // Operators and punctuation
      if (char == '(') {
        rawTokens.add(const Token(TokenType.lparen, '('));
        i++;
      } else if (char == ')') {
        rawTokens.add(const Token(TokenType.rparen, ')'));
        i++;
      } else if (char == ',') {
        rawTokens.add(const Token(TokenType.comma, ','));
        i++;
      } else if (char == '!') {
        rawTokens.add(const Token(TokenType.factorial, '!'));
        i++;
      } else if (char == '%') {
        rawTokens.add(const Token(TokenType.percent, '%'));
        i++;
      } else if (char == '+' || char == '-' || char == '*' || char == '/' || char == '^') {
        rawTokens.add(Token(TokenType.operator, char));
        i++;
      } else {
        throw ExpressionException('Invalid character "$char" in expression');
      }
    }

    // Pass 2: Insert implicit multiplication
    final tokens = <Token>[];
    for (int j = 0; j < rawTokens.length; j++) {
      final current = rawTokens[j];
      tokens.add(current);

      if (j + 1 < rawTokens.length) {
        final next = rawTokens[j + 1];

        bool currentCanPrecedeMultiply = current.type == TokenType.number ||
            current.type == TokenType.constant ||
            current.type == TokenType.rparen ||
            current.type == TokenType.factorial ||
            current.type == TokenType.percent;

        bool nextCanFollowMultiply = next.type == TokenType.number ||
            next.type == TokenType.constant ||
            next.type == TokenType.function ||
            next.type == TokenType.lparen;

        if (currentCanPrecedeMultiply && nextCanFollowMultiply) {
          tokens.add(const Token(TokenType.operator, '*'));
        }
      }
    }

    tokens.add(const Token(TokenType.end, ''));
    return tokens;
  }

  /// Parse expression string into AST Node.
  ASTNode parse(String input) {
    if (input.trim().isEmpty) {
      throw ExpressionException('Empty expression');
    }

    final tokens = lex(input);
    int position = 0;

    Token current() => tokens[position];

    // Helper functions
    late ASTNode Function() parseExpression;
    late ASTNode Function() parseAdditive;
    late ASTNode Function() parseMultiplicative;
    late ASTNode Function() parsePower;
    late ASTNode Function() parsePostfix;
    late ASTNode Function() parsePrimary;

    parsePrimary = () {
      final token = current();

      // Numbers
      if (token.type == TokenType.number) {
        position++;
        final val = double.tryParse(token.value);
        if (val == null) throw ExpressionException('Invalid number "${token.value}"');
        return NumberNode(val);
      }

      // Constants (pi, e, phi)
      if (token.type == TokenType.constant) {
        position++;
        return ConstantNode(token.value);
      }

      // Parentheses
      if (token.type == TokenType.lparen) {
        position++; // consume '('
        final expr = parseExpression();
        if (current().type == TokenType.rparen) {
          position++; // consume ')'
        }
        return expr;
      }

      // Unary operators (+, -)
      if (token.type == TokenType.operator && (token.value == '+' || token.value == '-')) {
        final op = token.value;
        position++;
        final operand = parsePrimary();
        return UnaryNode(op, operand);
      }

      // Function calls (sin, cos, tan, sqrt, etc.)
      if (token.type == TokenType.function) {
        final funcName = token.value;
        position++;
        final args = <ASTNode>[];

        if (current().type == TokenType.lparen) {
          position++; // consume '('
          if (current().type != TokenType.rparen) {
            args.add(parseExpression());
            while (current().type == TokenType.comma) {
              position++; // consume ','
              args.add(parseExpression());
            }
          }
          if (current().type == TokenType.rparen) {
            position++; // consume ')'
          }
        } else {
          // Function without parentheses, e.g. sin 45
          args.add(parsePrimary());
        }
        return FunctionNode(funcName, args);
      }

      throw ExpressionException('Unexpected token "${token.value}"');
    };

    // Postfix operations (!, %)
    parsePostfix = () {
      var node = parsePrimary();

      while (position < tokens.length) {
        final token = current();
        if (token.type == TokenType.factorial) {
          position++;
          node = UnaryNode('!', node, isPostfix: true);
        } else if (token.type == TokenType.percent) {
          position++;
          node = UnaryNode('%', node, isPostfix: true);
        } else {
          break;
        }
      }
      return node;
    };

    // Exponentiation (right-associative)
    parsePower = () {
      var left = parsePostfix();

      if (current().type == TokenType.operator && current().value == '^') {
        position++;
        final right = parsePower();
        return BinaryNode('^', left, right);
      }
      return left;
    };

    // Multiplication, division, modulo
    parseMultiplicative = () {
      var left = parsePower();

      while (position < tokens.length) {
        final token = current();
        if (token.type == TokenType.operator &&
            (token.value == '*' || token.value == '/' || token.value == 'mod')) {
          final op = token.value;
          position++;
          final right = parsePower();
          left = BinaryNode(op, left, right);
        } else {
          break;
        }
      }
      return left;
    };

    // Addition and subtraction
    parseAdditive = () {
      var left = parseMultiplicative();

      while (position < tokens.length) {
        final token = current();
        if (token.type == TokenType.operator && (token.value == '+' || token.value == '-')) {
          final op = token.value;
          position++;
          final right = parseMultiplicative();
          left = BinaryNode(op, left, right);
        } else {
          break;
        }
      }
      return left;
    };

    parseExpression = parseAdditive;

    final ast = parseExpression();

    if (current().type != TokenType.end) {
      throw ExpressionException('Unexpected trailing content "${current().value}"');
    }

    return ast;
  }
}
