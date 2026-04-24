import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:flutter/material.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';
import 'package:retro_darts/borders/pixel_border.dart';

class PlayerScore extends StatelessWidget {
  const PlayerScore({super.key, required this.state});

  final X01GamePlayerState state;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: state.isThrowing ? 1 : 0.5,
      child: Card(
        // Explicitly set margin otherwise a default of 4 is applied:
        margin: const EdgeInsets.all(0),
        shape: PixelBorder.solid(
          borderRadius: BorderRadius.circular(4),
          pixelSize: 2,
          color: Colors.black26,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                state.player.name,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              // SizedBox(height: 8),
              AnimatedNumberText(
                state.remainingScore,
                style: const TextStyle(fontSize: 32),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
              //if (state.checkoutRoute != null)
              Text(
                state.checkoutRoute != null
                    ? state.checkoutRoute.toString()
                    : '',
              ),
              // Spacer(),
              Text(
                'Legs won: ${state.legsWon.toString()}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
