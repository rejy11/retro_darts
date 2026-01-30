import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/constants/illegal_scores.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_events.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_state_service.dart';

class X01GameBloc extends Bloc<X01BlocEvent, X01GameState> {
  X01GameBloc(this.stateService)
    : super(
        X01GameState(
          startingScore: stateService.startingScore,
          playerOne: stateService.players[0],
          playerTwo: stateService.players[1],
          throwingPlayer: stateService.throwingPlayer,
          canUndo: stateService.canUndo,
          canCheckout: stateService.canCheckout,
          newScore: stateService.newScore.toString(),
        ),
      ) {
    on<X01RestartEvent>(_onRestart);
    on<X01UpdatePlayerScoreEvent>(_onUpdatePlayerScore);
    on<X01UndoPreviousScoreEvent>(_onUndoPreviousScore);
    on<X01NewScoreChangedEvent>(_onCurrentScoreChanged);
  }

  late final X01StateService stateService;

  X01GameState _getStateFromService() => X01GameState(
    startingScore: stateService.startingScore,
    playerOne: stateService.players[0],
    playerTwo: stateService.players[1],
    throwingPlayer: stateService.throwingPlayer,
    canUndo: stateService.canUndo,
    canCheckout: stateService.canCheckout,
    newScore: stateService.newScore.toString(),
  );

  Future<void> _onRestart(
    X01RestartEvent event,
    Emitter<X01GameState> emit,
  ) async {
    stateService.restart();
    emit(_getStateFromService());
  }

  Future<void> _onUpdatePlayerScore(
    X01UpdatePlayerScoreEvent event,
    Emitter<X01GameState> emit,
  ) async {
    stateService.updatePlayerScore(
      state.throwingPlayer,
      score: event.score,
      checkout: event.checkout ?? false,
    );
    emit(_getStateFromService());
  }

  Future<void> _onUndoPreviousScore(
    X01UndoPreviousScoreEvent event,
    Emitter<X01GameState> emit,
  ) async {
    stateService.undoPreviousScore();
    emit(_getStateFromService());
  }

  Future<void> _onCurrentScoreChanged(
    X01NewScoreChangedEvent event,
    Emitter<X01GameState> emit,
  ) async {
    final int newScore = int.parse('${stateService.newScore}${event.score}');
    if (!illegalScores.contains(newScore)) {
      stateService.newScore = event.score;
      emit(_getStateFromService());
    }
  }
}
