import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/models/x01_leg.dart';
import 'package:retro_darts/modules/x01/models/x01_settings.dart';

class X01Match {
  const X01Match({
    required this.players,
    required this.settings,
    required this.legs,
  });

  final List<Player> players;
  final X01Settings settings;
  final List<X01Leg> legs;

  X01Match copyWith({
    List<Player>? players,
    X01Settings? settings,
    List<X01Leg>? legs,
    Player? winningPlayer,
  }) {
    return X01Match(
      players: players ?? this.players,
      settings: settings ?? this.settings,
      legs: legs ?? this.legs,
    );
  }
}
