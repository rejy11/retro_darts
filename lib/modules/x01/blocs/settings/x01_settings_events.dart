import 'package:retro_darts/models/player.dart';

sealed class X01SettingsEvent {}

class X01SettingsScoreChanged extends X01SettingsEvent {
  final int startingScore;

  X01SettingsScoreChanged({required this.startingScore});
}

class X01SettingsPlayerNameChanged extends X01SettingsEvent {
  final Player player;
  final String name;

  X01SettingsPlayerNameChanged({required this.player, required this.name});
}

class X01SettingsStartGame extends X01SettingsEvent {
  final Player throwingPlayer;

  X01SettingsStartGame({required this.throwingPlayer});
}
