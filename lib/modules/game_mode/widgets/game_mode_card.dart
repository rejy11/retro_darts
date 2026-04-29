import 'package:flutter/material.dart';
import 'package:retro_darts/theme/color_tokens.dart';

class GameModeCard extends StatelessWidget {
  const GameModeCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.description,
    required this.detail,
    required this.accentColor,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final String description;
  final String detail;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: NeonColors.cardActive,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: NeonColors.borderSubtle, width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 4, color: accentColor),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  color: accentColor,
                                  fontSize: 14,
                                ),
                              ),
                              if (subtitle != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  subtitle!,
                                  style: TextStyle(
                                    color: NeonColors.textMuted,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            description,
                            style: const TextStyle(
                              color: NeonColors.textSecondary,
                              fontSize: 9,
                              height: 2.0,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            detail,
                            style: const TextStyle(
                              color: NeonColors.textMuted,
                              fontSize: 8,
                              height: 2.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Center(
                      child: Text(
                        '>',
                        style: TextStyle(color: accentColor, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
