import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';
import 'package:retro_darts/modules/double_chase/settings/double_chase_settings_state.dart';

class DoubleChaseSettingsBloc extends Cubit<DoubleChaseSettingsState> {
  DoubleChaseSettingsBloc(super.initialState);

  final DoubleChaseGameService service = getIt<DoubleChaseGameService>();

  bool get canAddPlayer => state.players.length != 4;

  bool canRemovePlayer(Player player) {
    if (state.players.length == 2) return false;
    return state.players.last == player;
  }

  void updatePlayerName(Player player, String name) {
    final updatedPlayers = state.players
        .map((p) => p == player ? p.copyWith(name: name) : p)
        .toList();
    emit(state.copyWith(players: updatedPlayers));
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
    service.startNewGame(state.players);
  }
}
