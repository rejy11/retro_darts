import 'package:retro_darts/models/player.dart';

class DoubleChaseSettingsState {
  final List<Player> players;
  final Player startingPlayer;

  DoubleChaseSettingsState({
    required this.players,
    required this.startingPlayer,
  });

  DoubleChaseSettingsState copyWith({
    List<Player>? players,
    Player? startingPlayer,
  }) {
    return DoubleChaseSettingsState(
      players: players ?? this.players,
      startingPlayer: startingPlayer ?? this.startingPlayer,
    );
  }
}
