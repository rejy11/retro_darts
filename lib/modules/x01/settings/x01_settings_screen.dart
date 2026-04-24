import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_bloc.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_container.dart';
import 'package:retro_darts/widgets/number_stepper.dart';
import 'package:retro_darts/widgets/player_settings_table.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class X01SettingsScreen extends StatelessWidget {
  const X01SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final players = const [
      Player(id: 1, name: 'Player 1'),
      Player(id: 2, name: 'Player 2'),
    ];
    final bloc = X01SettingsBloc(
      X01SettingsState(
        players: players,
        startingScore: 301,
        legsToWin: 1,
        startingPlayer: players.first,
      ),
    );
    return BlocProvider<X01SettingsBloc>(
      create: (context) => bloc,
      child: BlocBuilder<X01SettingsBloc, X01SettingsState>(
        builder: (context, state) => GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: SafeArea(
            top: false,
            child: Scaffold(
              appBar: AppBar(title: const Text('SETTINGS'), centerTitle: true),
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(Spacing.screenPadding),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Spacing.xl,
                    children: [
                      PlayerSettingsTable(
                        players: state.players,
                        onAddPlayer: bloc.addPlayer,
                        onRemovePlayer: bloc.removePlayer,
                        startingPlayer: state.startingPlayer,
                        onUpdatePlayerName: bloc.updatePlayerName,
                        onUpdateStartingPlayer: bloc.updateStartingPlayer,
                      ),
                      _StartingScoresWidget(),
                      _NumberOfLegsWidget(),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: PrimaryButton(
                  onTap: () {
                    context.read<X01SettingsBloc>().startNewGame();
                    context.pushNamed('x01_game');
                  },
                  child: Text('START'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StartingScoresWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    final List<int> startingScores = [301, 501];
    return CustomContainer(
      title: 'Starting score',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RadioGroup<int>(
            onChanged: (int? value) {
              bloc.updateStartingScore(value!);
            },
            groupValue: bloc.state.startingScore,
            child: Column(
              children: [
                RadioListTile(
                  title: Text(startingScores[0].toString()),
                  value: startingScores[0],
                ),
                RadioListTile(
                  title: Text(startingScores[1].toString()),
                  value: startingScores[1],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NumberOfLegsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    return CustomContainer(
      title: 'First to',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NumberStepper(
            content:
                '${bloc.state.legsToWin} leg${bloc.state.legsToWin > 1 ? 's' : ''}',
            onIncrement: bloc.increaseNumberOfLegs,
            onDecrement: bloc.decreaseNumberOfLegs,
          ),
        ],
      ),
    );
  }
}
