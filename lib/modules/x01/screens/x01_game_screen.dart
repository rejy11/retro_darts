import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/extensions/iterable_extensions.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_bloc.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_events.dart';
import 'package:retro_darts/modules/x01/blocs/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_state_service.dart';
import 'package:retro_darts/modules/x01/widgets/player_score.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_text_button.dart';

class X01GameScreen extends StatefulWidget {
  const X01GameScreen({super.key});

  @override
  State<X01GameScreen> createState() => _GamePageState();
}

class _GamePageState extends State<X01GameScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double buttonSpacing = 8;

    return BlocProvider<X01GameBloc>(
      create: (context) => X01GameBloc(getIt<X01StateService>()),
      child: BlocConsumer<X01GameBloc, X01GameState>(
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
              actions: [_buildRestartButton()],
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: Column(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Row(
                        children: [
                          Expanded(
                            child: PlayerScore(
                              player: state.playerOne,
                              isThrowingPlayer:
                                  state.throwingPlayer.id == state.playerOne.id,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: PlayerScore(
                              player: state.playerTwo,
                              isThrowingPlayer:
                                  state.throwingPlayer.id == state.playerTwo.id,
                            ),
                          ),
                        ],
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
                                          'UNDO',
                                          state.canUndo
                                              ? () => context
                                                    .read<X01GameBloc>()
                                                    .add(
                                                      X01UndoPreviousScoreEvent(),
                                                    )
                                              : null,
                                        ),
                                        _buildNewScoreView(state.newScore),
                                        _buildActionButton(
                                          'CLEAR',
                                          () => context.read<X01GameBloc>().add(
                                            X01NewScoreChangedEvent(score: 0),
                                          ),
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
                                        _buildNumberButton(7),
                                        _buildNumberButton(8),
                                        _buildNumberButton(9),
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
                                        _buildNumberButton(4),
                                        _buildNumberButton(5),
                                        _buildNumberButton(6),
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
                                        _buildNumberButton(1),
                                        _buildNumberButton(2),
                                        _buildNumberButton(3),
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
                                          'CHECK OUT',
                                          state.canCheckout
                                              ? () => context
                                                    .read<X01GameBloc>()
                                                    .add(
                                                      X01UpdatePlayerScoreEvent(
                                                        checkout: true,
                                                      ),
                                                    )
                                              : null,
                                        ),
                                        _buildNumberButton(0),
                                        _buildActionButton(
                                          int.parse(state.newScore) > 0
                                              ? 'OK'
                                              : 'NO SCORE',
                                          () => context.read<X01GameBloc>().add(
                                            X01UpdatePlayerScoreEvent(
                                              score: int.parse(state.newScore),
                                            ),
                                          ),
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

  Widget _buildNumberButton(int value) {
    return Expanded(
      child: SizedBox(
        height: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            context.read<X01GameBloc>().add(
              X01NewScoreChangedEvent(score: value),
            );
          },
          style: ElevatedButton.styleFrom(
            shape: const BeveledRectangleBorder(),
          ),
          child: Text(value.toString(), style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  Widget _buildActionButton(String actionText, VoidCallback? action) {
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

  Widget _buildRestartButton() {
    return IconButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return createAlertDialog(
              titleText: 'Restart?',
              iconData: FontAwesomeIcons.rotate,
              actions: [
                CustomTextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  label: 'CANCEL',
                ),
                CustomTextButton(
                  onPressed: () {
                    context.read<X01GameBloc>().add(X01RestartEvent());
                    Navigator.of(context).pop();
                  },
                  label: 'YES',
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
      builder: (context) {
        return createAlertDialog(
          titleText: 'Game Shot',
          content: Text('${winningPlayer.name} wins!'),
          iconData: Icons.celebration_rounded,
          actions: [
            TextButton(
              onPressed: () {
                context.read<X01GameBloc>().add(X01UndoPreviousScoreEvent());
                Navigator.pop(context);
              },
              child: const Text('UNDO'),
            ),
            TextButton(
              onPressed: () {
                context.read<X01GameBloc>().add(X01RestartEvent());
                Navigator.pop(context);
              },
              child: const Text('RESTART'),
            ),
          ],
        );
      },
    );
  }
}
