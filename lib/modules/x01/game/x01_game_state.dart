import 'package:equatable/equatable.dart';
import 'package:retro_darts/models/player.dart';

class X01GamePlayerState {
  X01GamePlayerState({
    required this.player,
    required this.remainingScore,
    required this.legsWon,
    required this.isThrowing,
    this.checkoutRoute,
  });

  final Player player;
  final int remainingScore;
  final int legsWon;
  final bool isThrowing;
  final String? checkoutRoute;
}

class X01GameState extends Equatable {
  const X01GameState({
    required this.players,
    required this.legsToWin,
    this.canUndo = false,
    this.canCheckout = false,
    this.newScore = 0,
    this.winningPlayer,
  });

  final List<X01GamePlayerState> players;
  final bool canUndo;
  final bool canCheckout;
  final int newScore;
  final int legsToWin;
  final Player? winningPlayer;

  X01GameState copyWith({
    List<X01GamePlayerState>? players,
    bool? canUndo,
    bool? canCheckout,
    int? newScore,
    int? legsToWin,
    Player? winningPlayer,
  }) {
    return X01GameState(
      players: players ?? this.players,
      canUndo: canUndo ?? this.canUndo,
      canCheckout: canCheckout ?? this.canCheckout,
      newScore: newScore ?? this.newScore,
      legsToWin: legsToWin ?? this.legsToWin,
      winningPlayer: winningPlayer ?? this.winningPlayer,
    );
  }

  @override
  List<Object?> get props => [
    players,
    canUndo,
    canCheckout,
    newScore,
    legsToWin,
    winningPlayer,
  ];
}
