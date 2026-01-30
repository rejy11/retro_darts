import 'package:retro_darts/models/player.dart';

class X01GameState {
  final int startingScore;
  final Player playerOne;
  final Player playerTwo;
  final Player throwingPlayer;
  final bool canUndo;
  final bool canCheckout;
  final String newScore;

  X01GameState({
    required this.startingScore,
    required this.playerOne,
    required this.playerTwo,
    required this.throwingPlayer,
    required this.canUndo,
    required this.canCheckout,
    required this.newScore,
  });

  X01GameState copyWith({
    int? startingScore,
    Player? playerOne,
    Player? playerTwo,
    Player? throwingPlayer,
    bool? canUndo,
    bool? canCheckout,
    String? newScore,
  }) {
    return X01GameState(
      startingScore: startingScore ?? this.startingScore,
      playerOne: playerOne ?? this.playerOne,
      playerTwo: playerTwo ?? this.playerTwo,
      throwingPlayer: throwingPlayer ?? this.throwingPlayer,
      canUndo: canUndo ?? this.canUndo,
      canCheckout: canCheckout ?? this.canCheckout,
      newScore: newScore ?? this.newScore,
    );
  }
}
