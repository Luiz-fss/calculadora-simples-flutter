import 'package:flutter/material.dart';
import 'components/calculator_display.dart';
import 'components/calculator_keyboard.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';

  double? firstNumber;
  String? operator;

  bool shouldResetDisplay = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            CalculatorDisplay(
              display: display,
            ),
            CalculatorKeyboard(
              onButtonPressed: onButtonPressed,
            ),
          ],
        ),
      ),
    );
  }

  void onButtonPressed(String button) {
    // Limpar calculadora
    if (button == 'AC') {
      setState(() {
        display = '0';
        firstNumber = null;
        operator = null;
        shouldResetDisplay = false;
      });

      return;
    }

    // Números
    if (double.tryParse(button) != null) {
      setState(() {
        if (display == '0' || shouldResetDisplay) {
          display = button;
          shouldResetDisplay = false;
        } else {
          display += button;
        }
      });

      return;
    }

    // Decimal
    if (button == '.') {
      setState(() {
        if (shouldResetDisplay) {
          display = '0.';
          shouldResetDisplay = false;
        } else if (!display.contains('.')) {
          display += '.';
        }
      });

      return;
    }

    // Operadores
    if (['+', '−', '×', '÷'].contains(button)) {
      setState(() {
        firstNumber = double.parse(display);
        operator = button;
        shouldResetDisplay = true;
      });

      return;
    }

    // Resultado
    if (button == '=') {
      if (firstNumber == null || operator == null) {
        return;
      }

      final secondNumber = double.parse(display);

      double result;

      switch (operator) {
        case '+':
          result = firstNumber! + secondNumber;
          break;

        case '−':
          result = firstNumber! - secondNumber;
          break;

        case '×':
          result = firstNumber! * secondNumber;
          break;

        case '÷':
          if (secondNumber == 0) {
            setState(() {
              display = 'Erro';
              firstNumber = null;
              operator = null;
              shouldResetDisplay = true;
            });

            return;
          }

          result = firstNumber! / secondNumber;
          break;

        default:
          return;
      }

      setState(() {
        display = result.toString();
        firstNumber = null;
        operator = null;
        shouldResetDisplay = true;
      });

      return;
    }
  }
}