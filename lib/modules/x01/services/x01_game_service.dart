import 'package:retro_darts/constants/checkout_map.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/models/x01_leg.dart';
import 'package:retro_darts/modules/x01/models/x01_match.dart';
import 'package:retro_darts/modules/x01/models/x01_settings.dart';
import 'package:retro_darts/modules/x01/models/x01_turn.dart';

class X01GameService {
  late X01Match match;

  X01Leg get currentLeg => match.legs.last;

  bool get canCheckout =>
      checkoutMap.containsKey(remainingScoreForPlayer(player: throwingPlayer));

  bool get canUndo => currentLeg.turns.isNotEmpty || match.legs.length > 1;

  Player? get matchWinningPlayer {
    for (var player in match.players) {
      int legsWon = match.legs.where((p) => p.winningPlayer == player).length;
      // If the player has won enough legs to win the match set them as the winning player
      if (match.settings.legsToWin == legsWon) {
        return player;
      }
    }
    return null;
  }

  void startNewGame({required X01Settings settings}) {
    match = X01Match(
      players: settings.players,
      settings: settings,
      legs: [X01Leg(startingPlayer: settings.startingPlayer)],
    );
  }

  int remainingScoreForPlayer({required Player player}) {
    int total = 0;
    for (final turn in currentLeg.turns) {
      if (turn.player == player) {
        total += turn.score;
      }
    }
    return match.settings.startingScore - total;
  }

  int legsWonForPlayer({required Player player}) {
    if (match.legs.isEmpty) return 0;
    return match.legs.where((p) => p.winningPlayer == player).length;
  }

  Player get throwingPlayer {
    if (currentLeg.turns.isEmpty) {
      // If leg hasn't started, return starting player
      return currentLeg.startingPlayer;
    }
    // If leg has started get the next player in order to throw
    return _getNextThrowingPlayer(currentLeg.turns.last.player);
  }

  void submitScore(int score) {
    final newRemaining =
        remainingScoreForPlayer(player: throwingPlayer) - score;
    if (newRemaining < 0 || newRemaining == 1) {
      // bust
      currentLeg.turns.add(X01Turn(player: throwingPlayer, score: 0));
      return;
    }
    final newTurns = [
      ...currentLeg.turns,
      X01Turn(player: throwingPlayer, score: score),
    ];
    match.legs[match.legs.length - 1] = X01Leg(
      startingPlayer: currentLeg.startingPlayer,
      turns: newTurns,
      winningPlayer: newRemaining == 0 ? throwingPlayer : null,
    );
    // Check if match is finished
    if (match.legs.last.isFinished) {
      for (var player in match.players) {
        int legsWon = match.legs.where((p) => p.winningPlayer == player).length;
        // If the player has won enough legs to win the match set them as the winning player
        if (match.settings.legsToWin == legsWon) {
          // Match finished
          match = match.copyWith(winningPlayer: throwingPlayer);
        }
      }
    }
  }

  void undo() {
    // If there are existing turns in the current leg remove the last turn
    if (currentLeg.turns.isNotEmpty) {
      currentLeg.turns.removeLast();
      // If the current leg was finished, re-initialise and clear the winning player
      if (currentLeg.isFinished) {
        match.legs[match.legs.length - 1] = X01Leg(
          startingPlayer: currentLeg.startingPlayer,
          turns: currentLeg.turns,
        );
      }
      return;
    }
    // Undo the last turn of the last leg
    if (match.legs.isNotEmpty) {
      match.legs.removeLast();
      currentLeg.turns.removeLast();
      // Re-initialise leg with no winning player
      match.legs[match.legs.length - 1] = X01Leg(
        startingPlayer: currentLeg.startingPlayer,
        turns: currentLeg.turns,
      );
    }
  }

  void restartMatch() {
    match = match.copyWith(
      legs: [X01Leg(startingPlayer: match.settings.startingPlayer)],
    );
  }

  Player _getNextThrowingPlayer(Player player) {
    final lastIndex = match.players.indexWhere((p) => p == player);
    final nextIndex = (lastIndex + 1) % match.players.length;
    return match.players[nextIndex];
  }
}
