import 'package:retro_darts/models/player.dart';

class GameSettings {
  const GameSettings({
    required this.players,
    required this.startingScore,
    required this.startingPlayer,
  });

  final List<Player> players;
  final int startingScore;
  final Player startingPlayer;
}
