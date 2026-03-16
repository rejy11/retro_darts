import 'package:animated_text_lerp/animated_text_lerp.dart';

import 'package:flutter/material.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/widgets/pixel_border.dart';

class PlayerScore extends StatelessWidget {
  const PlayerScore({
    super.key,
    required this.player,
    required this.isThrowingPlayer,
    required this.numberOfLegsWon,
  });

  final Player player;
  final bool isThrowingPlayer;
  final int numberOfLegsWon;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isThrowingPlayer ? 1 : 0.6,
      child: Card(
        // Explicitly set margin otherwise a default of 4 is applied:
        margin: const EdgeInsets.all(0),
        shape: PixelBorder.solid(
          borderRadius: BorderRadius.circular(4),
          pixelSize: 2,
          color: Colors.black26,
        ),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Stack(
            children: [
              Positioned(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      player.name,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              Positioned(
                child: Center(
                  child: AnimatedNumberText(
                    player.remainingScore,
                    style: const TextStyle(fontSize: 32),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
                ),
              ),
              Positioned(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Text(
                    'Legs won: ${numberOfLegsWon.toString()}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
              player.checkoutRoute != null
                  ? Positioned(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 100),
                          child: Text(player.checkoutRoute.toString()),
                        ),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
