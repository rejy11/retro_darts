import 'package:flutter/material.dart';
import 'package:retro_darts/borders/pixel_border.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    this.onTap,
    this.backgroundColour,
    this.foregroundColour,
    required this.child,
  });

  final Widget child;
  final VoidCallback? onTap;
  final Color? backgroundColour;
  final Color? foregroundColour;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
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
