import 'package:freezed_annotation/freezed_annotation.dart';
import 'player.dart';

part 'game_settings.freezed.dart';

@freezed
class GameSettings with _$GameSettings {
  const GameSettings({
    required this.players,
    required this.startingScore,
    required this.startingPlayer,
  });

  @override
  final List<Player> players;
  @override
  final int startingScore;
  @override
  final Player startingPlayer;
}
