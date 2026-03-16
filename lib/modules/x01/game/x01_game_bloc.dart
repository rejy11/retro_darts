import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/constants/illegal_scores.dart';
import 'package:retro_darts/modules/x01/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';

class X01GameBloc extends Cubit<X01GameState> {
  X01GameBloc(this.stateService)
    : super(
        X01GameState(
          startingScore: stateService.startingScore,
          playerOne: stateService.players[0],
          playerTwo: stateService.players[1],
          throwingPlayer: stateService.throwingPlayer,
          canUndo: stateService.canUndo,
          canCheckout: stateService.canCheckout,
          newScore: stateService.newScore,
          playerOneLegsWon: stateService.playerOneLegsWon,
          playerTwoLegsWon: stateService.playerTwoLegsWon,
          numberOfLegs: stateService.numberOfLegs,
        ),
      );

  late final X01GameService stateService;

  void restart() async {
    stateService.restart();
    emit(_getStateFromService());
  }

  void updatePlayerScore({int score = 0, bool? checkout}) async {
    stateService.updatePlayerScore(
      state.throwingPlayer,
      score: score,
      checkout: checkout ?? false,
    );
    emit(_getStateFromService());
  }

  void undoPreviousScore() async {
    stateService.undoPreviousScore();
    emit(_getStateFromService());
  }

  void updateNewScore(int score) async {
    late int newScore = int.parse('${stateService.newScore}$score');
    if (!illegalScores.contains(newScore) && newScore <= 180) {
      stateService.newScore = newScore;
      emit(_getStateFromService());
    }
  }

  void clearNewScore() {
    stateService.newScore = 0;
    emit(_getStateFromService());
  }

  void swapStartingPlayer() {
    stateService.changeThrowingPlayer();
    emit(_getStateFromService());
  }

  X01GameState _getStateFromService() => X01GameState(
    startingScore: stateService.startingScore,
    playerOne: stateService.players[0],
    playerTwo: stateService.players[1],
    throwingPlayer: stateService.throwingPlayer,
    canUndo: stateService.canUndo,
    canCheckout: stateService.canCheckout,
    newScore: stateService.newScore,
    numberOfLegs: stateService.numberOfLegs,
    playerOneLegsWon: stateService.playerOneLegsWon,
    playerTwoLegsWon: stateService.playerTwoLegsWon,
  );
}
