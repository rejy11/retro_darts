import 'package:retro_darts/models/player.dart';

sealed class X01SettingsEvent {}

class X01SettingsScoreChanged extends X01SettingsEvent {
  final int startingScore;

  X01SettingsScoreChanged({required this.startingScore});
}

class X01SettingsPlayerOneNameChanged extends X01SettingsEvent {
  final String name;

  X01SettingsPlayerOneNameChanged({required this.name});
}

class X01SettingsPlayerTwoNameChanged extends X01SettingsEvent {
  final String name;

  X01SettingsPlayerTwoNameChanged({required this.name});
}

class X01SettingsStartingPlayerChanged extends X01SettingsEvent {
  final Player player;

  X01SettingsStartingPlayerChanged({required this.player});
}
