import 'package:retro_darts/modules/double_chase/game/double_chase_player_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';

class DoubleChaseGameState {
  final List<DoubleChasePlayerGameState> players;
  final DoubleType currentDouble;

  DoubleChaseGameState({required this.players, required this.currentDouble});
}
