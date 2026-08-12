import 'package:flutter/material.dart';

class CalculatorKeyboard extends StatelessWidget {
  final Function(String) onButtonPressed;
  const CalculatorKeyboard({super.key, required this.onButtonPressed});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 5,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _buildRow(['AC', '±', '%', '÷']),
            _buildRow(['7', '8', '9', '×']),
            _buildRow(['4', '5', '6', '−']),
            _buildRow(['1', '2', '3', '+']),
            _buildRow(['0', '.', '=']),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<String> buttons) {
    return Expanded(
      child: Row(
        children: buttons.map((button) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: _buildButton(button),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildButton(String text) {
    final isOperator = ['÷', '×', '−', '+', '='].contains(text);

    final isFunction = ['AC', '±', '%'].contains(text);

    Color backgroundColor;
    Color textColor;

    if (isOperator) {
      backgroundColor = Colors.orange;
      textColor = Colors.white;
    } else if (isFunction) {
      backgroundColor = const Color(0xFFA5A5A5);
      textColor = Colors.black;
    } else {
      backgroundColor = const Color(0xFF333333);
      textColor = Colors.white;
    }

    return ElevatedButton(
      onPressed: () {
        onButtonPressed(text);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20),
        elevation: 0,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}