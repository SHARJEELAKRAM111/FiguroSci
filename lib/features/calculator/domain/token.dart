enum TokenType {
  number,
  constant,
  operator,
  function,
  lparen,
  rparen,
  comma,
  factorial,
  percent,
  end,
}

class Token {
  final TokenType type;
  final String value;

  const Token(this.type, this.value);

  @override
  String toString() => 'Token($type, "$value")';
}
