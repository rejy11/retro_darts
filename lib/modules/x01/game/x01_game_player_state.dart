import 'package:retro_darts/models/player.dart';

class X01GamePlayerState {
  X01GamePlayerState({
    required this.player,
    required this.remainingScore,
    required this.legsWon,
    required this.isThrowing,
    this.checkoutRoute,
  });

  final Player player;
  final int remainingScore;
  final int legsWon;
  final bool isThrowing;
  final String? checkoutRoute;
}
