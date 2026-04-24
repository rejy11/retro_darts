import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_bloc.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class DoubleChaseGameScreen extends StatelessWidget {
  const DoubleChaseGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DoubleChaseGameBloc>(
      create: (context) => DoubleChaseGameBloc(getIt<DoubleChaseGameService>()),
      child: BlocConsumer<DoubleChaseGameBloc, DoubleChaseGameState>(
        bloc: context.read(),
        listener: (context, state) {},
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            //title: Text('Double Chase'),
            actions: [
              IconButton(
                onPressed: () => _showRestartDialog(context),
                icon: Icon(Icons.refresh_sharp),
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
                          onTap: () =>
                              context.read<DoubleChaseGameBloc>().recordPoint(
                                playerState.player,
                                state.currentDouble,
                              ),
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

  void _showRestartDialog(BuildContext context) {}
}
