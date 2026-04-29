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
          matchResult: service.matchResult,
          points: List.unmodifiable(service.match.points),
        ),
      );

  late final DoubleChaseGameService service;

  void recordPoint(Player player, DoubleType double) {
    service.recordPoint(player, double);
    emit(_stateFromService());
  }

  void undoPoint() {
    service.undoPoint();
    emit(_stateFromService());
  }

  void restart() {
    service.startNewGame(service.match.players);
    emit(_stateFromService());
  }

  DoubleChaseGameState _stateFromService() => DoubleChaseGameState(
    players: _playerStatesFromService(),
    currentDouble: service.match.currentDouble,
    matchResult: service.matchResult,
    points: List.unmodifiable(service.match.points),
  );

  List<DoubleChasePlayerGameState> _playerStatesFromService() {
    return service.match.players.map((player) {
      final score = service.match.points
          .where((point) => point.player == player)
          .length;
      return DoubleChasePlayerGameState(player: player, score: score);
    }).toList();
  }
}
