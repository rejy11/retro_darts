import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_bloc.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class DoubleChaseGameScreen extends StatelessWidget {
  const DoubleChaseGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DoubleChaseGameBloc>(
      create: (context) => DoubleChaseGameBloc(getIt<DoubleChaseGameService>()),
      child: BlocConsumer<DoubleChaseGameBloc, DoubleChaseGameState>(
        listenWhen: (previous, current) =>
            previous.matchResult is InProgress &&
            (current.matchResult is Winner || current.matchResult is Tie),
        listener: (context, state) =>
            _showResultDialog(context, state.matchResult),
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () => _showRestartDialog(context),
                icon: const Icon(Icons.refresh_sharp),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.screenPadding),
              child: Column(
                children: [
                  Text(
                    state.currentDouble.name,
                    style: TextTheme.of(context).headlineLarge,
                  ),
                  const SizedBox(height: Spacing.xl),
                  ...state.players.map(
                    (playerState) => Column(
                      children: [
                        PrimaryButton(
                          onTap: state.matchResult is InProgress
                              ? () => context.read<DoubleChaseGameBloc>().recordPoint(
                                  playerState.player,
                                  state.currentDouble,
                                )
                              : null,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  playerState.player.name,
                                  style: TextTheme.of(context).bodyLarge,
                                ),
                                const SizedBox(height: Spacing.s),
                                Text('Score: ${playerState.score}'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: Spacing.l),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showResultDialog(BuildContext context, MatchResult result) {
    assert(result is! InProgress);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => switch (result) {
        Winner() => AlertDialog(
          title: const Text('Winner!'),
          content: Text('${result.player.name} wins!'),
          actions: [
            TextButton(
              onPressed: () => dialogContext.goNamed('double_chase_settings'),
              child: const Text('Play Again'),
            ),
            TextButton(
              onPressed: () => dialogContext.goNamed('game_mode'),
              child: const Text('Back to Menu'),
            ),
          ],
        ),
        Tie() => AlertDialog(
          title: const Text("It's a Tie!"),
          content: Text(
            '${result.tiedPlayers.map((p) => p.name).join(' & ')} '
            'are tied — do a bull-off to decide the winner!',
          ),
          actions: [
            TextButton(
              onPressed: () => dialogContext.goNamed('double_chase_settings'),
              child: const Text('Play Again'),
            ),
            TextButton(
              onPressed: () => dialogContext.goNamed('game_mode'),
              child: const Text('Back to Menu'),
            ),
          ],
        ),
        InProgress() => throw StateError('unreachable'),
      },
    );
  }

  void _showRestartDialog(BuildContext context) => showDialog(
    context: context,
    builder: (_) => createAlertDialog(
      titleText: 'Restart?',
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        TextButton(
          onPressed: () {
            context.read<DoubleChaseGameBloc>().restart();
            Navigator.of(context).pop();
          },
          child: const Text('YES'),
        ),
      ],
    ),
  );
}
