import 'package:flutter/material.dart';
import 'package:retro_darts/borders/pixel_box_border.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, required this.child, required this.title});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: PixelBoxBorder.solid(
          borderRadius: BorderRadius.circular(4),
          pixelSize: 1,
          color: Colors.black26,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(title, style: Theme.of(context).textTheme.bodySmall),
          ),
          Divider(color: Colors.grey[300], height: 1),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    );
  }
}
