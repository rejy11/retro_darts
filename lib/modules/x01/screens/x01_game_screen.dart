import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/extensions/iterable_extensions.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_bloc.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_state_service.dart';
import 'package:retro_darts/modules/x01/widgets/player_score.dart';
import 'package:retro_darts/utils/spacing.dart';

class X01GameScreen extends StatelessWidget {
  const X01GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double buttonSpacing = 8;

    return BlocProvider<X01GameBloc>(
      create: (_) => X01GameBloc(getIt<X01StateService>()),
      child: BlocConsumer<X01GameBloc, X01GameState>(
        bloc: context.read(),
        listener: (context, state) {
          Player? winningPlayer;
          if (state.playerOne.remainingScore == 0) {
            winningPlayer = state.playerOne;
          } else if (state.playerTwo.remainingScore == 0) {
            winningPlayer = state.playerTwo;
          }
          if (winningPlayer != null) {
            _showGameOverDialog(context, winningPlayer);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(state.startingScore.toString()),
              actions: [_buildRestartButton(context)],
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: Column(
                  children: [
                    Expanded(
                      flex: 4,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final double width =
                              constraints.maxWidth + buttonSpacing;
                          return Stack(
                            children: [
                              Positioned.fill(
                                right: width / 2,
                                child: PlayerScore(
                                  player: state.playerOne,
                                  isThrowingPlayer:
                                      state.throwingPlayer.id ==
                                      state.playerOne.id,
                                ),
                              ),
                              Positioned.fill(
                                left: width / 2,
                                child: PlayerScore(
                                  player: state.playerTwo,
                                  isThrowingPlayer:
                                      state.throwingPlayer.id ==
                                      state.playerTwo.id,
                                ),
                              ),
                              if (state.playerOne.previousScores.isEmpty &&
                                  state.playerTwo.previousScores.isEmpty)
                                Positioned(
                                  left: constraints.maxWidth / 2 - 50,
                                  top: constraints.maxHeight / 2 + 30,
                                  right: constraints.maxWidth / 2 - 50,
                                  bottom: 50,
                                  child: ElevatedButton(
                                    onPressed: () => context
                                        .read<X01GameBloc>()
                                        .swapStartingPlayer(),
                                    style: ElevatedButton.styleFrom(
                                      shape: CircleBorder(),
                                    ),
                                    child: Icon(Icons.swap_horiz, size: 32),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(height: buttonSpacing),
                    Expanded(
                      flex: 7,
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children:
                                  [
                                        _buildActionButton(
                                          context,
                                          'UNDO',
                                          state.canUndo
                                              ? () => context
                                                    .read<X01GameBloc>()
                                                    .undoPreviousScore()
                                              : null,
                                        ),
                                        _buildNewScoreView(
                                          state.newScore.toString(),
                                        ),
                                        _buildActionButton(
                                          context,
                                          'CLEAR',
                                          () => context
                                              .read<X01GameBloc>()
                                              .clearNewScore(),
                                        ),
                                      ]
                                      .intersperse(
                                        SizedBox(width: buttonSpacing),
                                      )
                                      .toList(),
                            ),
                          ),
                          SizedBox(height: buttonSpacing),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children:
                                  [
                                        _buildNumberButton(context, 7),
                                        _buildNumberButton(context, 8),
                                        _buildNumberButton(context, 9),
                                      ]
                                      .intersperse(
                                        SizedBox(width: buttonSpacing),
                                      )
                                      .toList(),
                            ),
                          ),
                          SizedBox(height: buttonSpacing),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children:
                                  [
                                        _buildNumberButton(context, 4),
                                        _buildNumberButton(context, 5),
                                        _buildNumberButton(context, 6),
                                      ]
                                      .intersperse(
                                        SizedBox(width: buttonSpacing),
                                      )
                                      .toList(),
                            ),
                          ),
                          SizedBox(height: buttonSpacing),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children:
                                  [
                                        _buildNumberButton(context, 1),
                                        _buildNumberButton(context, 2),
                                        _buildNumberButton(context, 3),
                                      ]
                                      .intersperse(
                                        SizedBox(width: buttonSpacing),
                                      )
                                      .toList(),
                            ),
                          ),
                          SizedBox(height: buttonSpacing),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children:
                                  [
                                        _buildActionButton(
                                          context,
                                          'CHECK OUT',
                                          state.canCheckout
                                              ? () => context
                                                    .read<X01GameBloc>()
                                                    .updatePlayerScore(
                                                      checkout: true,
                                                    )
                                              : null,
                                        ),
                                        _buildNumberButton(context, 0),
                                        _buildActionButton(
                                          context,
                                          state.newScore > 0
                                              ? 'OK'
                                              : 'NO SCORE',
                                          () => context
                                              .read<X01GameBloc>()
                                              .updatePlayerScore(),
                                        ),
                                      ]
                                      .intersperse(
                                        SizedBox(width: buttonSpacing),
                                      )
                                      .toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNumberButton(BuildContext context, int value) {
    return Expanded(
      child: SizedBox(
        height: double.infinity,
        child: ElevatedButton(
          onPressed: () => context.read<X01GameBloc>().updateNewScore(value),
          style: ElevatedButton.styleFrom(
            shape: const BeveledRectangleBorder(),
          ),
          child: Text(value.toString(), style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String actionText,
    VoidCallback? action,
  ) {
    return Expanded(
      child: SizedBox(
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: const BeveledRectangleBorder(),
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
            onPressed: action,
            child: Text(
              actionText,
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNewScoreView(String newScore) {
    return Flexible(
      child: Center(
        child: Text(
          newScore,
          style: const TextStyle(fontSize: 24),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildRestartButton(BuildContext context) {
    return IconButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) {
            return createAlertDialog(
              titleText: 'Restart?',
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('CANCEL'),
                ),
                TextButton(
                  onPressed: () {
                    context.read<X01GameBloc>().restart();
                    Navigator.of(context).pop();
                  },
                  child: Text('YES'),
                ),
              ],
            );
          },
        );
      },
      icon: const FaIcon(FontAwesomeIcons.rotate),
    );
  }

  void _showGameOverDialog(BuildContext context, Player winningPlayer) {
    showDialog(
      context: context,
      builder: (_) {
        return createAlertDialog(
          titleText: 'Game Shot',
          content: Text('${winningPlayer.name} wins!'),
          actions: [
            TextButton(
              onPressed: () {
                context.read<X01GameBloc>().undoPreviousScore();
                Navigator.pop(context);
              },
              child: const Text('UNDO'),
            ),
            TextButton(
              onPressed: () {
                context.read<X01GameBloc>().restart();
                Navigator.pop(context);
              },
              child: const Text('NEW GAME'),
            ),
          ],
        );
      },
    );
  }
}
