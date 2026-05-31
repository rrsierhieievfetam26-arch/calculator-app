import 'package:flutter/material.dart';

import '../services/calculator_logic.dart';
import '../widgets/calculator_buttons.dart';
import '../widgets/display_panel.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String expression = "";
  String result = "0";
  bool hasError = false;
  bool justEvaluated = false;

  bool _isOperator(String v) =>
      v == "+" || v == "-" || v == "×" || v == "÷";

  void pressButton(String value) {
    setState(() {
      if (value == "C") {
        expression = "";
        result = "0";
        hasError = false;
        justEvaluated = false;
        return;
      }

     if (value == "=") {
       final finalResult =
         ExpressionEvaluator.evaluate(expression);

         result = finalResult;

         hasError = finalResult == "Помилка" || finalResult == "Ділення на нуль";

      if (!hasError) {
         expression = finalResult;
     }

  justEvaluated = true;
  return;
} 
      if (justEvaluated && !_isOperator(value)) {
        expression = "";
        justEvaluated = false;
      }

      if (hasError) {
        expression = "";
        result = "0";
        hasError = false;
      }

      if (_isOperator(value)) {
        if (expression.isEmpty) return;

        if (_isOperator(expression.characters.last)) {
          expression =
              expression.substring(0, expression.length - 1);
        }
      }

      expression += value;
      justEvaluated = false;

      final temp =
          ExpressionEvaluator.evaluate(expression);

      result = temp;

      hasError = temp == "Помилка" ||
          temp == "Ділення на нуль";
    });
  }

  Widget buildRow(List<String> buttons) {
    return Expanded(
      child: Row(
        children: buttons.map((button) {
          return CalculatorButton(
            text: button,
            isOperator: [
              "+",
              "-",
              "×",
              "÷",
              "="
            ].contains(button),
            onPressed: () => pressButton(button),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: DisplayPanel(
                  expression: expression,
                  result: result,
                ),
              ),

              buildRow(["7", "8", "9", "÷"]),
              buildRow(["4", "5", "6", "×"]),
              buildRow(["1", "2", "3", "-"]),
              buildRow(["C", "0", "=", "+"]),
            ],
          ),
        ),
      ),
    );
  }
}
