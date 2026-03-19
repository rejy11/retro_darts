import 'package:retro_darts/models/player.dart';

class X01Settings {
  const X01Settings({
    required this.players,
    required this.startingScore,
    required this.legsToWin,
    required this.startingPlayer,
  });

  final List<Player> players;
  final int startingScore;
  final int legsToWin;
  final Player startingPlayer;
}
