import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/models/x01_settings.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';
import 'package:retro_darts/utils/game_constants.dart';

class X01SettingsBloc extends Cubit<X01SettingsState> {
  X01SettingsBloc()
    : super(
        X01SettingsState(
          players: const [
            Player(id: 1, name: 'Player 1'),
            Player(id: 2, name: 'Player 2'),
          ],
          startingScore: 301,
          legsToWin: 1,
        ),
      );

  final X01GameService service = getIt<X01GameService>();

  void updateStartingScore(int startingScore) {
    emit(state.copyWith(startingScore: startingScore));
  }

  void updatePlayerName(Player player, String name) {
    Player? playerToUpdate = state.players
        .firstWhere((p) => p == player)
        .copyWith(name: name);
    state.players[state.players.indexWhere((p) => p == player)] =
        playerToUpdate;
    emit(state);
  }

  void increaseNumberOfLegs() {
    if (state.legsToWin == maxNumberOfLegs) return;
    emit(state.copyWith(legsToWin: state.legsToWin + 2));
  }

  void decreaseNumberOfLegs() {
    if (state.legsToWin == 1) return;
    emit(state.copyWith(legsToWin: state.legsToWin - 2));
  }

  void startNewGame({required Player startingPlayer}) {
    final anyPlayerNameEmpty = state.players.any(
      (player) => player.name.isEmpty,
    );
    // Set name defaults is user starts game with empty strings for names
    if (anyPlayerNameEmpty) {
      for (var player in state.players) {
        if (player.name.isEmpty) {
          state.players[state.players.indexWhere((p) => p == player)] = player
              .copyWith(name: 'Player ${player.id}');
        }
      }
      emit(state);
    }
    service.startNewGame(
      settings: X01Settings(
        players: state.players,
        startingScore: state.startingScore,
        legsToWin: state.legsToWin,
        startingPlayer: startingPlayer,
      ),
    );
  }
}
