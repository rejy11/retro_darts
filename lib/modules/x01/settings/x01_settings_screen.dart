import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_bloc.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_text_button.dart';
import 'package:retro_darts/widgets/custom_text_field.dart';
import 'package:retro_darts/widgets/primary_button.dart';
import 'package:retro_darts/widgets/retro_arcade_button.dart';

class X01SettingsScreen extends StatelessWidget {
  const X01SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<X01SettingsBloc>(
      create: (context) => X01SettingsBloc(),
      child: BlocBuilder<X01SettingsBloc, X01SettingsState>(
        builder: (context, state) => GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            appBar: AppBar(title: const Text('SETTINGS'), centerTitle: true),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(Spacing.screenPadding),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextField(
                        key: ValueKey(state.playerOne.id),
                        value: state.playerOne.name,
                        labelText: 'Player name',
                        onChanged: (value) => context
                            .read<X01SettingsBloc>()
                            .updatePlayerName(state.playerOne, value),
                      ),
                      const SizedBox(height: Spacing.xl),
                      CustomTextField(
                        key: ValueKey(state.playerTwo.id),
                        value: state.playerTwo.name,
                        labelText: 'Player name',
                        onChanged: (value) => context
                            .read<X01SettingsBloc>()
                            .updatePlayerName(state.playerTwo, value),
                      ),
                      const SizedBox(height: Spacing.xxl),
                      _StartingScoresWidget(bloc: context.read()),
                      const SizedBox(height: Spacing.xxl),
                      _NumberOfLegsWidget(bloc: context.read()),
                      const SizedBox(height: Spacing.xxl),
                      PrimaryButton(
                        onPressed: () => _startButtonTapped(context),
                        child: Text('START'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _startButtonTapped(BuildContext context) async {
    final X01SettingsBloc settingsBloc = context.read<X01SettingsBloc>();
    Player? startingPlayer = await showDialog<Player>(
      context: context,
      builder: ((context) {
        return createAlertDialog(
          titleText: 'Throwing first',
          actions: [
            CustomTextButton(onPressed: () => context.pop(), label: 'CANCEL'),
          ],
          content: Row(
            children: [
              Flexible(
                child: _buildPlayerButton(
                  playerName: settingsBloc.state.playerOne.name.isNotEmpty
                      ? settingsBloc.state.playerOne.name
                      : 'Player one',
                  onPressed: () =>
                      context.pop<Player>(settingsBloc.state.playerOne),
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: _buildPlayerButton(
                  playerName: settingsBloc.state.playerTwo.name.isNotEmpty
                      ? settingsBloc.state.playerTwo.name
                      : 'Player two',
                  onPressed: () =>
                      context.pop<Player>(settingsBloc.state.playerTwo),
                ),
              ),
            ],
          ),
        );
      }),
    );
    if (startingPlayer != null) {
      settingsBloc.startNewGame(startingPlayer: startingPlayer);
      if (context.mounted) context.pushNamed('x01_game');
    }
  }

  Widget _buildPlayerButton({
    required String playerName,
    required VoidCallback onPressed,
  }) {
    return CustomTextButton(
      onPressed: onPressed,
      label: playerName,
      // child: Text(playerName, style: TextStyle(fontSize: 10)),
      // paddingX: 0,
      // height: 60,
    );
  }
}

class _StartingScoresWidget extends StatelessWidget {
  const _StartingScoresWidget({required this.bloc});

  final X01SettingsBloc bloc;

  @override
  Widget build(BuildContext context) {
    final List<int> startingScores = [301, 501];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Starting score', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: Spacing.m),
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
    );
  }
}

class _NumberOfLegsWidget extends StatelessWidget {
  const _NumberOfLegsWidget({required this.bloc});

  final X01SettingsBloc bloc;

  Widget _buildButton(String text, VoidCallback onPressed) => OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      shape: CircleBorder(),
      side: BorderSide(width: 2),
    ),
    child: Text(text, style: TextStyle(fontSize: 24)),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Best of', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: Spacing.xl),
        Row(
          children: [
            _buildButton('-', bloc.decreaseNumberOfLegs),
            const SizedBox(width: Spacing.l),
            Text(
              '${bloc.state.numberOfLegs} leg${bloc.state.numberOfLegs > 1 ? 's' : ''}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(width: Spacing.l),
            _buildButton('+', bloc.increaseNumberOfLegs),
          ],
        ),
      ],
    );
  }
}
