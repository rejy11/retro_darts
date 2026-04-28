import 'dart:math' show max;
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_match.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_point.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';

class DoubleChaseGameService {
  late DoubleChaseMatch match;

  MatchResult get matchResult {
    if (match.points.length < DoubleType.values.length) return InProgress();
    final scores = {
      for (final p in match.players)
        p: match.points.where((pt) => pt.player == p).length,
    };
    final topScore = scores.values.reduce(max);
    final leaders = scores.entries
        .where((e) => e.value == topScore)
        .map((e) => e.key)
        .toList();
    return leaders.length == 1 ? Winner(leaders.first) : Tie(leaders);
  }

  void startNewGame(List<Player> players) {
    match = DoubleChaseMatch(
      players: players,
      points: [],
      currentDouble: DoubleType.one,
    );
  }

  void recordPoint(Player player, DoubleType double) {
    match.points.add(DoubleChasePoint(player: player, double: double));
    final nextIndex = match.currentDouble.index + 1;
    if (nextIndex < DoubleType.values.length) {
      match = match.copyWith(currentDouble: DoubleType.values[nextIndex]);
    }
  }

  void undoPoint() {
    if (match.points.isEmpty) return;
    match.points.removeLast();
    final prevIndex = match.currentDouble.index - 1;
    if (prevIndex >= 0) {
      match = match.copyWith(currentDouble: DoubleType.values[prevIndex]);
    }
  }
}
