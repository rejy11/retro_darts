sealed class X01BlocEvent {}

class X01RestartEvent extends X01BlocEvent {}

class X01NewScoreChangedEvent extends X01BlocEvent {
  final int score;

  X01NewScoreChangedEvent({
    this.score = 0,
  });
}

class X01UpdatePlayerScoreEvent extends X01BlocEvent {
  final int score;
  final bool? checkout;

  X01UpdatePlayerScoreEvent({
    this.score = 0,
    this.checkout,
  });
}

class X01UndoPreviousScoreEvent extends X01BlocEvent {}
