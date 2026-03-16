import 'package:flutter/material.dart';
import 'package:retro_darts/widgets/pixel_border.dart';

AlertDialog createAlertDialog({
  required String titleText,
  Widget? content,
  IconData? iconData,
  List<Widget>? actions,
}) {
  return AlertDialog(
    shape: PixelBorder.solid(
      borderRadius: BorderRadius.circular(4),
      pixelSize: 2,
      color: Colors.grey,
    ),
    icon: iconData != null ? Icon(iconData) : null,
    title: Text(titleText, textAlign: TextAlign.center),
    content: content,
    actions: actions,
    actionsAlignment: MainAxisAlignment.end,
  );
}
