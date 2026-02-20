import 'package:retro_darts/models/game_settings.dart';
import 'package:retro_darts/models/player.dart';

class Game {
  const Game({
    required this.gameSettings,
    required this.players,
    required this.newScore,
    required this.gameOver,
    required this.previousScores,
    required this.throwingPlayer,
    required this.invalidScore,
  });

  final GameSettings gameSettings;
  final List<Player> players;
  final int newScore;
  final bool gameOver;
  final Map<int, List<int>> previousScores;
  final Player throwingPlayer;
  final bool invalidScore;
}
