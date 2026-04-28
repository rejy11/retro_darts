import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:flutter/material.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';
import 'package:retro_darts/theme/color_tokens.dart';

class PlayerScore extends StatelessWidget {
  const PlayerScore({super.key, required this.state});

  final X01GamePlayerState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Opacity(
      opacity: state.isThrowing ? 1.0 : 0.7,
      child: Card(
        margin: EdgeInsets.zero,
        color: state.isThrowing ? NeonColors.cardActive : NeonColors.cardInactive,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: state.isThrowing ? NeonColors.borderAccent : NeonColors.borderSubtle,
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                state.player.name,
                style: theme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              AnimatedNumberText(
                state.remainingScore,
                style: theme.displayMedium ?? const TextStyle(fontSize: 32),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
              Text(
                state.checkoutRoute ?? '',
                style: theme.labelSmall,
              ),
              Text(
                'Legs won: ${state.legsWon}',
                style: theme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
