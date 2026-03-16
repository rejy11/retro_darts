import 'package:retro_darts/models/player.dart';

class X01SettingsState {
  X01SettingsState({
    required this.startingScore,
    required this.playerOne,
    required this.playerTwo,
    required this.numberOfLegs,
  });

  final int startingScore;
  final Player playerOne;
  final Player playerTwo;
  final int numberOfLegs;

  X01SettingsState copyWith({
    int? startingScore,
    Player? playerOne,
    Player? playerTwo,
    int? numberOfLegs,
  }) {
    return X01SettingsState(
      startingScore: startingScore ?? this.startingScore,
      playerOne: playerOne ?? this.playerOne,
      playerTwo: playerTwo ?? this.playerTwo,
      numberOfLegs: numberOfLegs ?? this.numberOfLegs,
    );
  }
}
