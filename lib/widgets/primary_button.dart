import 'package:flutter/material.dart';
import 'package:retro_darts/widgets/pixel_border.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    this.onPressed,
    this.backgroundColour,
    this.foregroundColour,
    required this.child,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Color? backgroundColour;
  final Color? foregroundColour;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: PixelBorder.solid(
            borderRadius: BorderRadius.circular(4),
            pixelSize: 2,
            color: Colors.black26,
          ),
          backgroundColor: backgroundColour,
          foregroundColor: foregroundColour,
        ),
        child: child,
      ),
    );
  }
}
