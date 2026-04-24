import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/settings/double_chase_settings_bloc.dart';
import 'package:retro_darts/modules/double_chase/settings/double_chase_settings_state.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/player_settings_table.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class DoubleChaseSettingsScreen extends StatelessWidget {
  const DoubleChaseSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final players = const [
      Player(id: 1, name: 'Player 1'),
      Player(id: 2, name: 'Player 2'),
    ];
    final bloc = DoubleChaseSettingsBloc(
      DoubleChaseSettingsState(players: players, startingPlayer: players.first),
    );
    return BlocProvider(
      create: (context) => bloc,
      child: BlocBuilder<DoubleChaseSettingsBloc, DoubleChaseSettingsState>(
        builder: (context, state) {
          final bloc = context.read<DoubleChaseSettingsBloc>();
          return SafeArea(
            top: false,
            child: Scaffold(
              appBar: AppBar(title: const Text('SETTINGS'), centerTitle: true),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: PlayerSettingsTable(
                  players: state.players,
                  onAddPlayer: bloc.addPlayer,
                  onRemovePlayer: bloc.removePlayer,
                  startingPlayer: state.startingPlayer,
                  onUpdatePlayerName: bloc.updatePlayerName,
                  onUpdateStartingPlayer: bloc.updateStartingPlayer,
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: PrimaryButton(
                  onTap: () {
                    bloc.startNewGame();
                    context.pushNamed('double_chase_game');
                  },
                  child: Text('START'),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
