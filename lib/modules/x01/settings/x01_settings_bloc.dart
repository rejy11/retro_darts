import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/models/x01_settings.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';

class X01SettingsBloc extends Cubit<X01SettingsState> {
  X01SettingsBloc(super.state);

  final X01GameService service = getIt<X01GameService>();

  bool canRemovePlayer(Player player) {
    if (state.players.length == 2) return false;
    return state.players.last == player;
  }

  bool get canAddPlayer => state.players.length != 4;

  void updateStartingScore(int startingScore) {
    emit(state.copyWith(startingScore: startingScore));
  }

  void updatePlayerName(Player player, String name) {
    final updatedPlayers = state.players
        .map((p) => p == player ? p.copyWith(name: name) : p)
        .toList();
    emit(state.copyWith(players: updatedPlayers));
  }

  void increaseNumberOfLegs() {
    if (state.legsToWin == 21) return;
    emit(state.copyWith(legsToWin: state.legsToWin + 1));
  }

  void decreaseNumberOfLegs() {
    if (state.legsToWin == 1) return;
    emit(state.copyWith(legsToWin: state.legsToWin - 1));
  }

  void updateStartingPlayer(Player player) {
    emit(state.copyWith(startingPlayer: player));
  }

  void addPlayer() {
    if (state.players.length == 4) return;
    final newPlayerId = state.players.length + 1;
    final newPlayer = Player(id: newPlayerId, name: 'Player $newPlayerId');
    emit(state.copyWith(players: [...state.players, newPlayer]));
  }

  void removePlayer() {
    if (state.players.length == 2) return;
    Player? newStartingPlayer;
    if (state.players.last == state.startingPlayer) {
      newStartingPlayer = state.players.first;
    }
    emit(
      state.copyWith(
        players: state.players
            .where((p) => p.id != state.players.last.id)
            .toList(),
        startingPlayer: newStartingPlayer,
      ),
    );
  }

  void startNewGame() {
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
        startingPlayer: state.startingPlayer,
      ),
    );
  }
}
