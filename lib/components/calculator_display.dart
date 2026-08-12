import 'package:flutter/material.dart';

class CalculatorDisplay extends StatelessWidget {
  final String display;
  const CalculatorDisplay({super.key, required this.display});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Container(
        alignment: Alignment.bottomRight,
        padding: const EdgeInsets.all(24),
        child: Text(
          display,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 64,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }
}
