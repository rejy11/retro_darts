import 'package:equatable/equatable.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';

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
