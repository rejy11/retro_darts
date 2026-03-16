import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';
import 'package:retro_darts/utils/game_constants.dart';

class X01SettingsBloc extends Cubit<X01SettingsState> {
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
          numberOfLegs: 1,
        ),
      );

  final X01GameService service = getIt<X01GameService>();

  void updateStartingScore(int startingScore) {
    emit(
      state.copyWith(
        startingScore: startingScore,
        playerOne: state.playerOne.copyWith(remainingScore: startingScore),
        playerTwo: state.playerTwo.copyWith(remainingScore: startingScore),
      ),
    );
  }

  void updatePlayerName(Player player, String name) {
    if (player == state.playerOne) {
      emit(state.copyWith(playerOne: state.playerOne.copyWith(name: name)));
    }
    if (player == state.playerTwo) {
      emit(state.copyWith(playerTwo: state.playerTwo.copyWith(name: name)));
    }
  }

  void increaseNumberOfLegs() {
    if (state.numberOfLegs == maxNumberOfLegs) return;
    emit(state.copyWith(numberOfLegs: state.numberOfLegs + 2));
  }

  void decreaseNumberOfLegs() {
    if (state.numberOfLegs == 1) return;
    emit(state.copyWith(numberOfLegs: state.numberOfLegs - 2));
  }

  void startNewGame({required Player startingPlayer}) {
    final String playerOneName = state.playerOne.name;
    final String playerTwoName = state.playerTwo.name;
    // Set name defaults is user starts game with empty strings for names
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
      numberOfLegs: state.numberOfLegs,
    );
  }
}
