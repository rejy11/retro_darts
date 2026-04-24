import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_match.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_point.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';

class DoubleChaseGameService {
  late DoubleChaseMatch match;

  Player? get matchWinningPlayer {}

  void startNewGame(List<Player> players) {
    match = DoubleChaseMatch(
      players: players,
      points: [],
      currentDouble: DoubleType.one,
    );
  }

  void recordPoint(Player player, DoubleType double) {
    // final updatedPointsList = [
    //   ...match.points,
    //   DoubleChasePoint(player: player, double: double),
    // ];
    match.points.add(DoubleChasePoint(player: player, double: double));
    match = match.copyWith(
      // points: updatedPointsList,
      currentDouble: DoubleType.values[match.currentDouble.index + 1],
    );
  }

  void undoPoint() {
    match.points.removeLast();
    match = match.copyWith(
      currentDouble: DoubleType.values[match.currentDouble.index - 1],
    );
  }
}
