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

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        OutlinedButton(onPressed: onDecrement, child: const Text('-')),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            content,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        OutlinedButton(onPressed: onIncrement, child: const Text('+')),
      ],
    );
  }
}
