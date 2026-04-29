import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/extensions/iterable_extensions.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_bloc.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_point.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/theme/color_tokens.dart';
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
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 120.0,
                actions: [
                  IconButton(
                    onPressed: () => _showRestartDialog(context),
                    icon: const Icon(Icons.refresh_sharp),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(state.currentDouble.name),
                  centerTitle: true,
                  collapseMode: CollapseMode.pin,
                ),
              ),
              SliverToBoxAdapter(
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.all(Spacing.screenPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...state.players.map(
                          (playerState) => Column(
                            children: [
                              PrimaryButton(
                                onTap: state.matchResult is InProgress
                                    ? () => context
                                          .read<DoubleChaseGameBloc>()
                                          .recordPoint(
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
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: Spacing.l),
                                      Text(
                                        'Score: ${playerState.score}',
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: Spacing.l),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: () => context
                                  .read<DoubleChaseGameBloc>()
                                  .undoPoint(),
                              child: const Text('UNDO'),
                            ),
                          ],
                        ),
                        const SizedBox(height: Spacing.xxl),
                        _buildShotHistory(context, state),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShotHistory(BuildContext context, DoubleChaseGameState state) {
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Shot History', style: theme.titleSmall),
        const SizedBox(height: Spacing.l),
        const Divider(),
        ...DoubleType.values
            .map<Widget>((d) {
              final DoubleChasePoint? hit = state.points
                  .where((p) => p.double == d)
                  .firstOrNull;
              final isNext =
                  d == state.currentDouble && state.matchResult is InProgress;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: Spacing.m),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      d.name,
                      style: theme.labelSmall?.copyWith(
                        color: isNext
                            ? NeonColors.accentTeal
                            : NeonColors.textSecondary,
                      ),
                    ),
                    Text(
                      hit?.player.name ?? '',
                      style: theme.labelSmall?.copyWith(
                        color: NeonColors.accentTeal,
                      ),
                    ),
                  ],
                ),
              );
            })
            .intersperse(Divider(), end: true),
      ],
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
