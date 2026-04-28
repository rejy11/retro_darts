import 'package:retro_darts/models/player.dart';

sealed class MatchResult {}

class InProgress extends MatchResult {}

class Winner extends MatchResult {
  final Player player;
  Winner(this.player);
}

class Tie extends MatchResult {
  final List<Player> tiedPlayers;
  Tie(this.tiedPlayers);
}
