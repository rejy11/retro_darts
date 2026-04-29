import 'package:retro_darts/models/player.dart';

class DoubleChaseSettingsState {
  final List<Player> players;

  DoubleChaseSettingsState({required this.players});

  DoubleChaseSettingsState copyWith({List<Player>? players}) {
    return DoubleChaseSettingsState(players: players ?? this.players);
  }
}
