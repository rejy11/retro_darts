import 'package:animated_text_lerp/animated_text_lerp.dart';

import 'package:flutter/material.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/utils/spacing.dart';

class PlayerScore extends StatelessWidget {
  const PlayerScore({
    super.key,
    required this.player,
    required this.isThrowingPlayer,
  });

  final Player player;
  final bool isThrowingPlayer;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isThrowingPlayer ? 1 : 0.6,
      child: Card(
        // Explicitly set margin otherwise a default of 4 is applied:
        margin: const EdgeInsets.all(0),
        shape: const BeveledRectangleBorder(),
        child: Stack(
          children: [
            Positioned(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: Spacing.l,
                  ),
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
    );
  }
}
