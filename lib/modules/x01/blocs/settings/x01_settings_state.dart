import 'package:retro_darts/models/player.dart';

class X01SettingsState {
  final int startingScore;
  final Player playerOne;
  final Player playerTwo;

  X01SettingsState({
    required this.startingScore,
    required this.playerOne,
    required this.playerTwo,
  });

  Player getPlayer(Player player) {
    if (player == playerOne) {
      return playerOne;
    }
    return playerTwo;
  }

  X01SettingsState copyWith({
    int? startingScore,
    Player? playerOne,
    Player? playerTwo,
  }) {
    return X01SettingsState(
      startingScore: startingScore ?? this.startingScore,
      playerOne: playerOne ?? this.playerOne,
      playerTwo: playerTwo ?? this.playerTwo,
    );
  }
}
