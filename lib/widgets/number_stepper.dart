import 'package:flutter/material.dart';
import 'package:retro_darts/borders/pixel_border.dart';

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

  Widget _buildButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        // padding: EdgeInsets.all(0),
        shape: PixelBorder.solid(
          borderRadius: BorderRadius.circular(4),
          pixelSize: 2,
          color: Colors.black26,
        ),
      ),

      child: Text(text, style: TextStyle(fontSize: 18)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildButton('-', onDecrement),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                content.toString(),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            _buildButton('+', onIncrement),
          ],
        ),
      ],
    );
  }
}
