import 'dart:math';
import 'package:flutter/widgets.dart';

class PixelBoxBorder extends BoxBorder {
  final BorderRadius borderRadius;
  final double pixelSize;
  final BorderSide side;

  const PixelBoxBorder({
    required this.borderRadius,
    required this.pixelSize,
    this.side = const BorderSide(color: Color(0xFF000000)),
  });

  PixelBoxBorder.solid({
    required this.borderRadius,
    required this.pixelSize,
    Color color = const Color(0xFF000000),
  }) : side = BorderSide(color: color, width: pixelSize);

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.width);

  @override
  BorderSide get top => side;

  @override
  BorderSide get bottom => side;

  @override
  bool get isUniform => true;

  Path _getPath(RRect rrect) {
    assert(borderRadius % pixelSize == BorderRadius.zero);

    double getRadius(Radius radius) {
      final maxRadius = max(radius.y, radius.x);
      final side = min(rrect.height, rrect.width);
      return (min(side / 2 - pixelSize, maxRadius) ~/ pixelSize) * pixelSize;
    }

    final tlRadius = getRadius(rrect.tlRadius);
    final trRadius = getRadius(rrect.trRadius);
    final blRadius = getRadius(rrect.blRadius);
    final brRadius = getRadius(rrect.brRadius);

    final tlYStart = min(rrect.center.dy, rrect.top + tlRadius);
    final tlXEnd = min(rrect.center.dx, rrect.left + tlRadius);

    final trXStart = max(rrect.center.dx, rrect.right - trRadius);
    final trYEnd = min(rrect.center.dy, rrect.top + trRadius);

    final brYStart = max(rrect.center.dy, rrect.bottom - brRadius);
    final brXEnd = max(rrect.center.dx, rrect.right - brRadius);

    final blXStart = min(rrect.center.dx, rrect.left + blRadius);
    final blYEnd = max(rrect.center.dy, rrect.bottom - blRadius);

    final List<Offset> vertices = [
      Offset(rrect.left, tlYStart),

      for (double i = pixelSize; i <= tlXEnd - rrect.left; i += pixelSize) ...[
        Offset(rrect.left + i, tlYStart - i + pixelSize),
        Offset(rrect.left + i, tlYStart - i),
      ],

      Offset(trXStart, rrect.top),

      for (double i = pixelSize; i <= trYEnd - rrect.top; i += pixelSize) ...[
        Offset(trXStart + i - pixelSize, rrect.top + i),
        Offset(trXStart + i, rrect.top + i),
      ],

      Offset(rrect.right, brYStart),

      for (double i = pixelSize; i <= rrect.right - brXEnd; i += pixelSize) ...[
        Offset(rrect.right - i, brYStart + i - pixelSize),
        Offset(rrect.right - i, brYStart + i),
      ],

      Offset(blXStart, rrect.bottom),

      for (
        double i = pixelSize;
        i <= rrect.bottom - blYEnd;
        i += pixelSize
      ) ...[
        Offset(blXStart - i + pixelSize, rrect.bottom - i),
        Offset(blXStart - i, rrect.bottom - i),
      ],
    ];

    return Path()..addPolygon(vertices, true);
  }

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    TextDirection? textDirection,
    BoxShape shape = BoxShape.rectangle,
    BorderRadius? borderRadius,
  }) {
    if (rect.isEmpty || side.style == BorderStyle.none) return;

    final rrect = this.borderRadius.toRRect(rect);

    final outer = _getPath(rrect);
    final inner = _getPath(rrect.deflate(side.width));

    final path = outer..addPath(inner, Offset.zero);

    final paint = Paint()
      ..color = side.color
      ..strokeWidth = pixelSize
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, paint);
  }

  @override
  ShapeBorder scale(double t) {
    return PixelBoxBorder(
      borderRadius: borderRadius * t,
      pixelSize: pixelSize * t,
      side: side.scale(t),
    );
  }
}
