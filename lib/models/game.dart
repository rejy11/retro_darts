
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:retro_darts/models/game_settings.dart';

import 'player.dart';

part 'game.freezed.dart';

@freezed
class Game with _$Game {
  const Game({
    required this.gameSettings,
    required this.players,
    required this.newScore,
    required this.gameOver,
    required this.previousScores,
    required this.throwingPlayer,
    required this.invalidScore,
  });

  @override
  final GameSettings gameSettings;
  @override
  final List<Player> players;
  @override
  final int newScore;
  @override
  final bool gameOver;
  @override
  final Map<int, List<int>> previousScores;
  @override
  final Player throwingPlayer;
  @override
  final bool invalidScore;

}
