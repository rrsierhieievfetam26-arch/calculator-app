import 'package:math_expressions/math_expressions.dart';

class ExpressionEvaluator {
  static String evaluate(String expression) {
    if (expression.isEmpty) return "0";

    try {
      final parsed = expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/');

      Parser parser = Parser();
      Expression exp = parser.parse(parsed);

      ContextModel cm = ContextModel();
      double result = exp.evaluate(EvaluationType.REAL, cm);

      if (result.isInfinite) return "Ділення на нуль";
      if (result.isNaN) return "Помилка";

      if (result == result.toInt()) {
        return result.toInt().toString();
      }

      return result.toString();
    } catch (_) {
      return expression;
    }
  }
}
