import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/modules/game_mode/widgets/game_mode_card.dart';
import 'package:retro_darts/theme/color_tokens.dart';
import 'package:retro_darts/utils/spacing.dart';

class GameModeScreen extends StatelessWidget {
  const GameModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GAME MODE')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Spacing.screenPadding),
          child: Column(
            children: [
              GameModeCard(
                title: 'Classic',
                subtitle: '301 · 501',
                description: 'Race to zero. Double out to win the leg.',
                detail: '2-4 players',
                accentColor: NeonColors.accentOrange,
                onTap: () => context.goNamed('x01_settings'),
              ),
              const SizedBox(height: 12),
              GameModeCard(
                title: 'Double Chase',
                description:
                    "Hit doubles in order starting at 1 and finishing on the bull.",
                detail: '2-4 players',
                accentColor: NeonColors.accentTeal,
                onTap: () => context.goNamed('double_chase_settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
