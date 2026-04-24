import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_player_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';

class DoubleChaseGameBloc extends Cubit<DoubleChaseGameState> {
  DoubleChaseGameBloc(this.service)
    : super(
        DoubleChaseGameState(
          players: service.match.players
              .map((p) => DoubleChasePlayerGameState(player: p, score: 0))
              .toList(),
          currentDouble: service.match.currentDouble,
        ),
      );

  late final DoubleChaseGameService service;

  void recordPoint(Player player, DoubleType double) {
    service.recordPoint(player, double);
    emit(
      DoubleChaseGameState(
        players: _getPlayerStatesFromService(),
        currentDouble: service.match.currentDouble,
      ),
    );
  }

  void undoPoint() {
    service.undoPoint();
    emit(
      DoubleChaseGameState(
        players: _getPlayerStatesFromService(),
        currentDouble: service.match.currentDouble,
      ),
    );
  }

  List<DoubleChasePlayerGameState> _getPlayerStatesFromService() {
    List<DoubleChasePlayerGameState> playerStates = [];
    for (var player in service.match.players) {
      final playerScore = service.match.points
          .where((point) => point.player == player)
          .length;
      playerStates.add(
        DoubleChasePlayerGameState(player: player, score: playerScore),
      );
    }
    return playerStates;
  }
}
