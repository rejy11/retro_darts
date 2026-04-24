import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_point.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';

class DoubleChaseMatch {
  final List<Player> players;
  final List<DoubleChasePoint> points;
  final DoubleType currentDouble;

  DoubleChaseMatch({
    required this.players,
    required this.points,
    required this.currentDouble,
  });

  DoubleChaseMatch copyWith({
    List<Player>? players,
    List<DoubleChasePoint>? points,
    DoubleType? currentDouble,
  }) {
    return DoubleChaseMatch(
      players: players ?? this.players,
      points: points ?? this.points,
      currentDouble: currentDouble ?? this.currentDouble,
    );
  }
}
