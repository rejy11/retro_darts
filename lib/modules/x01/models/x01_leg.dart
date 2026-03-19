import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/models/x01_turn.dart';

class X01Leg {
  const X01Leg({
    required this.startingPlayer,
    this.turns = const [],
    this.winningPlayer,
  });

  final Player startingPlayer;
  final List<X01Turn> turns;
  final Player? winningPlayer;

  bool get isFinished => winningPlayer != null;
}
