import 'package:flutter/material.dart';
import 'package:retro_darts/theme/color_tokens.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, required this.child, required this.title});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: NeonColors.cardActive,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: NeonColors.borderSubtle, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(title, style: Theme.of(context).textTheme.titleSmall),
          ),
          const Divider(height: 1),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    );
  }
}
