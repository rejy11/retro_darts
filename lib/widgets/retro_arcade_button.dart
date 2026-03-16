import 'package:flutter/material.dart';
import 'package:retro_darts/widgets/pixel_border.dart';
import 'package:retro_darts/widgets/retro_arcade_button_theme.dart';

class RetroArcadeButton extends StatefulWidget {
  const RetroArcadeButton({
    super.key,
    required this.child,
    this.onPressed,
    this.backgroundColour,
    this.foregroundColour = Colors.black,
    this.paddingX = 0,
    this.paddingY = 12,
    this.height,
    this.width,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Color? backgroundColour;
  final Color foregroundColour;
  final double paddingX;
  final double paddingY;
  final double? height;
  final double? width;

  @override
  State<RetroArcadeButton> createState() => _RetroArcadeButtonState();
}

class _RetroArcadeButtonState extends State<RetroArcadeButton> {
  bool _pressed = false;

  bool get disabled => widget.onPressed == null;

  void _handleTapDown(_) {
    if (disabled) return;
    setState(() => _pressed = true);
  }

  void _handleTapUp(_) {
    if (disabled) return;

    setState(() => _pressed = false);
    widget.onPressed?.call();
  }

  void _handleTapCancel() {
    if (disabled) return;
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<RetroArcadeButtonTheme>();

    final backgroundColour = disabled
        ? widget.backgroundColour ?? theme?.disabledBackgroundColor
        : widget.backgroundColour ?? theme?.backgroundColor;

    final foregroundColour = disabled
        ? theme?.disabledForegroundColor
        : widget.foregroundColour;

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedContainer(
        height: widget.height,
        width: widget.width,
        duration: const Duration(milliseconds: 80),
        transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
        decoration: ShapeDecoration(
          shape: PixelBorder.solid(
            borderRadius: BorderRadius.circular(4),
            pixelSize: 2,
            color: Colors.black26,
          ),
          color: backgroundColour,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: widget.paddingX,
          vertical: widget.paddingY,
        ),
        child: IconTheme(
          data: IconThemeData(color: foregroundColour),
          child: DefaultTextStyle.merge(
            style: TextStyle(color: foregroundColour),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );
  }
}
