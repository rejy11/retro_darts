import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/extensions/iterable_extensions.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/game/x01_game_bloc.dart';
import 'package:retro_darts/modules/x01/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';
import 'package:retro_darts/modules/x01/widgets/player_score.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/primary_button.dart';
import 'package:retro_darts/widgets/retro_arcade_button.dart';

class X01GameScreen extends StatelessWidget {
  const X01GameScreen({super.key});

  static const double buttonSpacing = 8;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<X01GameBloc>(
      create: (_) => X01GameBloc(getIt<X01GameService>()),
      child: BlocConsumer<X01GameBloc, X01GameState>(
        bloc: context.read(),
        listener: (context, state) {
          Player? legWinningPlayer = state.getLegWinningPlayer();
          if (legWinningPlayer != null) {
            Player? matchWinningPlayer = state.getMatchWinningPlayer();
            if (matchWinningPlayer != null) {
              _showMatchWinningDialog(context, matchWinningPlayer);
            } else {
              _showLegFinishedDialog(context, legWinningPlayer);
            }
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(state.startingScore.toString()),
              actions: [_RestartButton(context: context)],
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Best of: ${state.numberOfLegs} leg${state.numberOfLegs > 1 ? 's' : ''}',
                        ),
                      ],
                    ),
                    SizedBox(height: Spacing.xl),
                    Expanded(
                      flex: 4,
                      child: _PlayerScoreCards(
                        buttonSpacing: buttonSpacing,
                        state: state,
                      ),
                    ),
                    SizedBox(height: buttonSpacing),
                    Expanded(flex: 7, child: _buildButtons(context, state)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Column _buildButtons(BuildContext context, X01GameState state) {
    return Column(
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ActionButton(
                context: context,
                actionText: 'UNDO',
                action: state.canUndo
                    ? () => context.read<X01GameBloc>().undoPreviousScore()
                    : null,
              ),
              Flexible(
                child: Center(
                  child: Text(
                    state.newScore.toString(),
                    style: const TextStyle(fontSize: 24),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              _ActionButton(
                context: context,
                actionText: 'CLEAR',
                action: () => context.read<X01GameBloc>().clearNewScore(),
              ),
            ].intersperse(SizedBox(width: buttonSpacing)).toList(),
          ),
        ),
        SizedBox(height: buttonSpacing),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _NumberButton(context: context, value: 7),
              _NumberButton(context: context, value: 8),
              _NumberButton(context: context, value: 9),
            ].intersperse(SizedBox(width: buttonSpacing)).toList(),
          ),
        ),
        SizedBox(height: buttonSpacing),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _NumberButton(context: context, value: 4),
              _NumberButton(context: context, value: 5),
              _NumberButton(context: context, value: 6),
            ].intersperse(SizedBox(width: buttonSpacing)).toList(),
          ),
        ),
        SizedBox(height: buttonSpacing),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _NumberButton(context: context, value: 1),
              _NumberButton(context: context, value: 2),
              _NumberButton(context: context, value: 3),
            ].intersperse(SizedBox(width: buttonSpacing)).toList(),
          ),
        ),
        SizedBox(height: buttonSpacing),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _ActionButton(
                context: context,
                actionText: 'CHECK OUT',
                action: state.canCheckout
                    ? () => context.read<X01GameBloc>().updatePlayerScore(
                        checkout: true,
                      )
                    : null,
              ),
              _NumberButton(context: context, value: 0),
              _ActionButton(
                context: context,
                actionText: state.newScore > 0 ? 'OK' : 'NO SCORE',
                action: () => context.read<X01GameBloc>().updatePlayerScore(),
              ),
            ].intersperse(SizedBox(width: buttonSpacing)).toList(),
          ),
        ),
      ],
    );
  }

  void _showLegFinishedDialog(BuildContext context, Player legWinningPlayer) {
    showDialog(
      context: context,
      builder: (_) {
        return createAlertDialog(
          titleText: 'Game Shot',
          content: Text('${legWinningPlayer.name} wins!'),
          actions: [
            TextButton(
              onPressed: () {
                context.read<X01GameBloc>().undoPreviousScore();
                context.pop();
              },
              child: const Text('UNDO'),
            ),
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showMatchWinningDialog(
    BuildContext context,
    Player matchWinningPlayer,
  ) {
    showDialog(
      context: context,
      builder: (_) => createAlertDialog(
        titleText: 'Game Shot',
        content: Text('${matchWinningPlayer.name} wins!'),
        actions: [
          TextButton(
            onPressed: () {
              context.read<X01GameBloc>().undoPreviousScore();
              context.pop();
            },
            child: const Text('UNDO'),
          ),
          TextButton(
            onPressed: () {
              context.pop();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class _PlayerScoreCards extends StatelessWidget {
  const _PlayerScoreCards({required this.buttonSpacing, required this.state});

  final double buttonSpacing;
  final X01GameState state;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth + buttonSpacing;
        return Stack(
          children: [
            Positioned.fill(
              right: width / 2,
              child: PlayerScore(
                player: state.playerOne,
                isThrowingPlayer: state.throwingPlayer.id == state.playerOne.id,
                numberOfLegsWon: state.playerOneLegsWon,
              ),
            ),
            Positioned.fill(
              left: width / 2,
              child: PlayerScore(
                player: state.playerTwo,
                isThrowingPlayer: state.throwingPlayer.id == state.playerTwo.id,
                numberOfLegsWon: state.playerTwoLegsWon,
              ),
            ),
            if (state.playerOne.previousScores.isEmpty &&
                state.playerTwo.previousScores.isEmpty)
              Positioned(
                left: constraints.maxWidth / 2 - 50,
                top: constraints.maxHeight / 2 + 30,
                right: constraints.maxWidth / 2 - 50,
                bottom: 50,
                child: PrimaryButton(
                  onPressed: () =>
                      context.read<X01GameBloc>().swapStartingPlayer(),
                  child: Icon(Icons.swap_horiz, size: 32),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _RestartButton extends StatelessWidget {
  const _RestartButton({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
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
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.context,
    required this.actionText,
    required this.action,
  });

  final BuildContext context;
  final String actionText;
  final VoidCallback? action;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: PrimaryButton(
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
}

class _NumberButton extends StatelessWidget {
  const _NumberButton({required this.context, required this.value});

  final BuildContext context;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: double.infinity,
        child: PrimaryButton(
          onPressed: () => context.read<X01GameBloc>().updateNewScore(value),
          //backgroundColour: Colors.amber,
          child: Text(value.toString(), style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
