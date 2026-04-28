import 'package:flutter/material.dart';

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
          backgroundColor: backgroundColour,
          foregroundColor: foregroundColour,
        ),
        child: child,
      ),
    );
  }
}
