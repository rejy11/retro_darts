import 'package:equatable/equatable.dart';
import 'package:retro_darts/models/player.dart';

class X01GameState extends Equatable {
  const X01GameState({
    required this.startingScore,
    required this.playerOne,
    required this.playerTwo,
    required this.throwingPlayer,
    required this.numberOfLegs,
    this.canUndo = false,
    this.canCheckout = false,
    this.newScore = 0,

    this.playerOneLegsWon = 0,
    this.playerTwoLegsWon = 0,
  });

  final int startingScore;
  final Player playerOne;
  final Player playerTwo;
  final Player throwingPlayer;
  final bool canUndo;
  final bool canCheckout;
  final int newScore;
  final int numberOfLegs;
  final int playerOneLegsWon;
  final int playerTwoLegsWon;

  Player? getLegWinningPlayer() {
    if (playerOne.remainingScore == 0) {
      return playerOne;
    }
    if (playerTwo.remainingScore == 0) {
      return playerTwo;
    }
    return null;
  }

  Player? getMatchWinningPlayer() {
    if (playerOneLegsWon + playerTwoLegsWon == numberOfLegs) {
      if (playerOneLegsWon > playerTwoLegsWon) {
        return playerOne;
      } else {
        return playerTwo;
      }
    }
    return null;
  }

  X01GameState copyWith({
    int? startingScore,
    Player? playerOne,
    Player? playerTwo,
    Player? throwingPlayer,
    bool? canUndo,
    bool? canCheckout,
    int? newScore,
    int? playerOneLegsWon,
    int? playerTwoLegsWon,
    int? numberOfLegs,
  }) {
    return X01GameState(
      startingScore: startingScore ?? this.startingScore,
      playerOne: playerOne ?? this.playerOne,
      playerTwo: playerTwo ?? this.playerTwo,
      throwingPlayer: throwingPlayer ?? this.throwingPlayer,
      canUndo: canUndo ?? this.canUndo,
      canCheckout: canCheckout ?? this.canCheckout,
      newScore: newScore ?? this.newScore,
      playerOneLegsWon: playerOneLegsWon ?? this.playerOneLegsWon,
      playerTwoLegsWon: playerTwoLegsWon ?? this.playerTwoLegsWon,
      numberOfLegs: numberOfLegs ?? this.numberOfLegs,
    );
  }

  @override
  List<Object?> get props => [
    startingScore,
    playerOne,
    playerTwo,
    throwingPlayer,
    canUndo,
    canCheckout,
    newScore,
    playerOneLegsWon,
    playerTwoLegsWon,
    numberOfLegs,
  ];
}
