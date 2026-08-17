abstract class ASTNode {}

class NumberNode extends ASTNode {
  final double value;
  NumberNode(this.value);
}

class ConstantNode extends ASTNode {
  final String name; // 'π', 'e', 'φ'
  ConstantNode(this.name);
}

class UnaryNode extends ASTNode {
  final String operator; // '-', '+', '!', '%'
  final ASTNode operand;
  final bool isPostfix;

  UnaryNode(this.operator, this.operand, {this.isPostfix = false});
}

class BinaryNode extends ASTNode {
  final String operator; // '+', '-', '*', '/', '^', 'mod'
  final ASTNode left;
  final ASTNode right;

  BinaryNode(this.operator, this.left, this.right);
}

class FunctionNode extends ASTNode {
  final String name; // 'sin', 'cos', 'tan', 'asin', 'acos', 'atan', 'sinh', 'cosh', 'tanh', 'ln', 'log', 'log2', 'sqrt', 'cbrt', 'abs', 'recip'
  final List<ASTNode> args;

  FunctionNode(this.name, this.args);
}
