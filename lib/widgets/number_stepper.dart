import 'package:flutter/material.dart';

class NumberStepper extends StatelessWidget {
  const NumberStepper({
    super.key,
    required this.content,
    required this.onIncrement,
    required this.onDecrement,
  });

  final String content;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  Widget _buildButton(
    BuildContext context,
    String text,
    VoidCallback onPressed,
  ) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
      child: Text(text, style: TextTheme.of(context).bodyLarge),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildButton(context, '-', onDecrement),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ),
        _buildButton(context, '+', onIncrement),
      ],
    );
  }
}
