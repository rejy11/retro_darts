import 'package:retro_darts/constants/checkout_map.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/exceptions/illegal_checkout_exception.dart';

class X01StateService {
  X01StateService() {
    players = const [
      Player(id: 1, name: 'Player one', remainingScore: 301),
      Player(id: 2, name: 'Player two', remainingScore: 301),
    ];
    startingScore = 301;
    throwingPlayer = players[0];
    startingPlayer = players[0];
  }

  late List<Player> players;
  late int startingScore;
  late Player throwingPlayer;
  late Player startingPlayer;
  late int newScore = 0;

  void startNewGame({
    required List<Player> players,
    required int startingScore,
    required Player startingPlayer,
  }) {
    this.players = players;
    this.startingScore = startingScore;
    this.startingPlayer = startingPlayer;
    throwingPlayer = startingPlayer;
  }

  void restart() {
    List<Player> resetPlayersList = [];
    for (var player in players) {
      resetPlayersList.add(
        Player(id: player.id, name: player.name, remainingScore: startingScore),
      );
    }
    players = resetPlayersList;
    throwingPlayer = startingPlayer;
  }

  void updatePlayerScore(
    Player player, {
    int score = 0,
    bool checkout = false,
  }) {
    int newRemainingScore = 0;

    if (checkout) {
      if (!checkoutMap.containsKey(player.remainingScore)) {
        throw IllegalCheckoutException();
      }
      // Valid checkout so set remaining score to 0 and score to deduct
      // will be the players remaining score
      newRemainingScore = 0;
      score = player.remainingScore;
    } else {
      // Calculate remaining score
      newRemainingScore = player.remainingScore - score;
      // If an invalid score has been thrown, reset the remaining score
      // and score to deduct
      if (newRemainingScore < 0 || newRemainingScore == 1) {
        newRemainingScore += score;
        score = 0;
      }
    }
    // Update player data
    _updatePlayerData(
      player: player,
      remainingScore: newRemainingScore,
      previousScores: [...player.previousScores, score],
    );
    // Update throwing player
    throwingPlayer = players.firstWhere((p) => p != player);
  }

  void undoPreviousScore() {
    final player = players.firstWhere(
      (player) => player.id != throwingPlayer.id,
    );

    final previousScore = player.previousScores.last;
    final newRemainingScore = player.remainingScore + previousScore;

    _updatePlayerData(
      player: player,
      remainingScore: newRemainingScore,
      previousScores: player.previousScores..removeLast(),
    );
  }

  bool get canCheckout =>
      checkoutMap.containsKey(throwingPlayer.remainingScore);

  bool get canUndo =>
      players.firstWhere((p) => p != throwingPlayer).previousScores.isNotEmpty;

  void _updatePlayerData({
    required Player player,
    required int remainingScore,
    required List<int> previousScores,
  }) {
    players = players
        .map(
          (p) => p.id == player.id
              ? p.copyWith(
                  remainingScore: remainingScore,
                  checkoutRoute: checkoutMap[remainingScore],
                  previousScores: previousScores,
                )
              : p,
        )
        .toList();
  }
}
