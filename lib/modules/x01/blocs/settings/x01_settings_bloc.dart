import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/blocs/settings/x01_settings_events.dart';
import 'package:retro_darts/modules/x01/blocs/settings/x01_settings_state.dart';
import 'package:retro_darts/modules/x01/services/x01_state_service.dart';

class X01SettingsBloc extends Bloc<X01SettingsEvent, X01SettingsState> {
  X01SettingsBloc()
    : super(
        X01SettingsState(
          startingScore: 301,
          playerOne: const Player(
            id: 1,
            name: 'Player one',
            remainingScore: 301,
          ),
          playerTwo: const Player(
            id: 2,
            name: 'Player two',
            remainingScore: 301,
          ),
        ),
      ) {
    on<X01SettingsScoreChanged>(
      (event, emit) => emit(state.copyWith(startingScore: event.startingScore)),
    );
    on<X01SettingsPlayerNameChanged>((event, emit) {
      if (event.player == state.playerOne) {
        emit(
          state.copyWith(playerOne: state.playerOne.copyWith(name: event.name)),
        );
      }
      if (event.player == state.playerTwo) {
        emit(
          state.copyWith(playerTwo: state.playerTwo.copyWith(name: event.name)),
        );
      }
    });
    on<X01SettingsStartGame>(
      (event, emit) =>
          _startNewGame(emit: emit, startingPlayer: event.throwingPlayer),
    );
  }

  final X01StateService service = getIt<X01StateService>();

  void _startNewGame({
    required Emitter<X01SettingsState> emit,
    required Player startingPlayer,
  }) {
    final String playerOneName = state.playerOne.name;
    final String playerTwoName = state.playerTwo.name;
    if (playerOneName.isEmpty || playerTwoName.isEmpty) {
      emit(
        state.copyWith(
          playerOne: playerOneName.isEmpty
              ? state.playerOne.copyWith(name: 'Player one')
              : null,
          playerTwo: playerTwoName.isEmpty
              ? state.playerTwo.copyWith(name: 'Player two')
              : null,
        ),
      );
    }
    service.startNewGame(
      players: [state.playerOne, state.playerTwo],
      startingScore: state.startingScore,
      startingPlayer: startingPlayer,
    );
  }
}
