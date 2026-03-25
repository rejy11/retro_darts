import 'package:retro_darts/models/player.dart';

class X01SettingsState {
  X01SettingsState({
    required this.players,
    required this.startingScore,
    required this.legsToWin,
    required this.startingPlayer,
  });

  final List<Player> players;
  final int startingScore;
  final int legsToWin;
  final Player startingPlayer;

  X01SettingsState copyWith({
    List<Player>? players,
    int? startingScore,
    int? legsToWin,
    Player? startingPlayer,
  }) {
    return X01SettingsState(
      players: players ?? this.players,
      startingScore: startingScore ?? this.startingScore,
      legsToWin: legsToWin ?? this.legsToWin,
      startingPlayer: startingPlayer ?? this.startingPlayer,
    );
  }
}
