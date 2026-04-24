import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/constants/illegal_scores.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';
import 'package:retro_darts/modules/x01/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';

class X01GameBloc extends Cubit<X01GameState> {
  X01GameBloc(this.gameService)
    : super(
        X01GameState(
          players: gameService.match.players
              .map(
                (p) => X01GamePlayerState(
                  player: p,
                  remainingScore: gameService.remainingScoreForPlayer(
                    player: p,
                  ),
                  legsWon: 0,
                  isThrowing: p == gameService.throwingPlayer,
                ),
              )
              .toList(),
          canUndo: gameService.canUndo,
          canCheckout: gameService.canCheckout,
          newScore: 0,
          legsToWin: gameService.match.settings.legsToWin,
        ),
      );

  late final X01GameService gameService;

  void restartMatch() async {
    gameService.restartMatch();
    emit(_getStateFromService().copyWith(newScore: 0));
  }

  void submitScore() async {
    gameService.submitScore(state.newScore);
    emit(_getStateFromService().copyWith(newScore: 0));
  }

  void checkout() async {
    gameService.submitScore(
      gameService.remainingScoreForPlayer(player: gameService.throwingPlayer),
    );
    emit(_getStateFromService());
  }

  void undoPreviousScore() async {
    gameService.undo();
    emit(_getStateFromService());
  }

  void updateNewScore(int score) async {
    late int newScore = int.parse('${state.newScore}$score');
    if (!illegalScores.contains(newScore) && newScore <= 180) {
      emit(state.copyWith(newScore: newScore));
    }
  }

  void clearNewScore() {
    emit(state.copyWith(newScore: 0));
  }

  X01GameState _getStateFromService() => X01GameState(
    players: gameService.match.players.map((p) {
      final remainingScore = gameService.remainingScoreForPlayer(player: p);
      return X01GamePlayerState(
        player: p,
        remainingScore: remainingScore,
        legsWon: gameService.legsWonForPlayer(player: p),
        isThrowing: p == gameService.throwingPlayer,
        checkoutRoute: gameService.checkoutRoute(remainingScore),
      );
    }).toList(),
    canUndo: gameService.canUndo,
    canCheckout: gameService.canCheckout,
    newScore: state.newScore,
    legsToWin: gameService.match.settings.legsToWin,
    winningPlayer: gameService.matchWinningPlayer,
  );
}
