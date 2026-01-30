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
    on<X01SettingsPlayerOneNameChanged>(
      (event, emit) => emit(
        state.copyWith(playerOne: state.playerOne.copyWith(name: event.name)),
      ),
    );
    on<X01SettingsPlayerTwoNameChanged>(
      (event, emit) => emit(
        state.copyWith(playerTwo: state.playerTwo.copyWith(name: event.name)),
      ),
    );
    on<X01SettingsStartingPlayerChanged>(
      (event, emit) => _startNewGame(startingPlayer: event.player),
    );
  }

  final X01StateService service = getIt<X01StateService>();

  void _startNewGame({required Player startingPlayer}) {
    service.startNewGame(
      players: [state.playerOne, state.playerTwo],
      startingScore: state.startingScore,
      startingPlayer: startingPlayer,
    );
  }
}
