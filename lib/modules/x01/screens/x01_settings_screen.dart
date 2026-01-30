import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/blocs/settings/x01_settings_bloc.dart';
import 'package:retro_darts/modules/x01/blocs/settings/x01_settings_events.dart';
import 'package:retro_darts/modules/x01/blocs/settings/x01_settings_state.dart';
import 'package:retro_darts/modules/x01/screens/x01_game_screen.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_filled_button.dart';
import 'package:retro_darts/widgets/custom_text_button.dart';
import 'package:retro_darts/widgets/custom_text_field.dart';

class X01SettingsScreen extends StatelessWidget {
  const X01SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<X01SettingsBloc>(
      create: (context) => X01SettingsBloc(),
      child: BlocBuilder<X01SettingsBloc, X01SettingsState>(
        builder: (context, state) {
          return GestureDetector(
            onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
            child: Scaffold(
              appBar: AppBar(title: const Text('SETTINGS'), centerTitle: true),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(Spacing.screenPadding),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: PlayerNameWidget(
                          player: context
                              .read<X01SettingsBloc>()
                              .state
                              .playerOne,
                          onChanged: (value) =>
                              context.read<X01SettingsBloc>().add(
                                X01SettingsPlayerOneNameChanged(name: value),
                              ),
                        ),
                      ),
                      const SizedBox(height: Spacing.l),
                      Expanded(
                        child: PlayerNameWidget(
                          player: context
                              .read<X01SettingsBloc>()
                              .state
                              .playerTwo,
                          onChanged: (value) =>
                              context.read<X01SettingsBloc>().add(
                                X01SettingsPlayerTwoNameChanged(name: value),
                              ),
                        ),
                      ),
                      const SizedBox(height: Spacing.l),
                      Text(
                        'Starting score',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: Spacing.m),
                      Expanded(child: const _StartingScoresWidget()),
                      CustomFilledButton(
                        onPressed: () => _startButtonTapped(context),
                        label: 'START',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _goToX01Screen(BuildContext context) {
    Navigator.of(context).pop();
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: ((context) => const X01GameScreen())));
  }

  Widget _buildPlayerButton({
    required String playerName,
    required VoidCallback onPressed,
  }) {
    return CustomFilledButton(
      onPressed: onPressed,
      label: playerName,
      fontSize: 12,
      buttonHeight: 40,
    );
  }

  void _startButtonTapped(BuildContext context) async {
    final X01SettingsBloc settingsBloc = context.read<X01SettingsBloc>();
    await showDialog(
      context: context,
      builder: ((context) {
        return createAlertDialog(
          titleText: 'Throwing first',
          iconData: Icons.person,
          actions: [
            CustomTextButton(
              onPressed: () => Navigator.of(context).pop(),
              label: 'CANCEL',
            ),
          ],
          content: Row(
            children: [
              Flexible(
                child: _buildPlayerButton(
                  playerName: settingsBloc.state.playerOne.name,
                  onPressed: () {
                    settingsBloc.add(
                      X01SettingsStartingPlayerChanged(
                        player: settingsBloc.state.playerOne,
                      ),
                    );
                    _goToX01Screen(context);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: _buildPlayerButton(
                  playerName: settingsBloc.state.playerTwo.name,
                  onPressed: () {
                    settingsBloc.add(
                      X01SettingsStartingPlayerChanged(
                        player: settingsBloc.state.playerTwo,
                      ),
                    );
                    _goToX01Screen(context);
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _StartingScoresWidget extends StatelessWidget {
  const _StartingScoresWidget();

  @override
  Widget build(BuildContext context) {
    final List<int> startingScores = [301, 501];
    return BlocSelector<X01SettingsBloc, X01SettingsState, int>(
      selector: (state) => state.startingScore,
      builder: (context, startingScore) {
        return ListView.builder(
          itemCount: startingScores.length,
          itemBuilder: (context, index) {
            return RadioListTile(
              title: Text(startingScores[index].toString()),
              value: startingScores[index],
              groupValue: startingScore,
              onChanged: (value) {
                context.read<X01SettingsBloc>().add(
                  X01SettingsScoreChanged(startingScore: value!),
                );
              },
            );
          },
        );
      },
    );
  }
}

class PlayerNameWidget extends StatelessWidget {
  const PlayerNameWidget({
    super.key,
    required this.player,
    required this.onChanged,
  });

  final Player player;
  final Function(String p1) onChanged;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<X01SettingsBloc, X01SettingsState, Player>(
      selector: (X01SettingsState state) =>
          state.playerOne == player ? state.playerOne : state.playerTwo,
      builder: (BuildContext context, Player state) => CustomTextField(
        initialValue: player.name,
        hintText: 'Player name',
        labelText: 'Player name',
        onChanged: onChanged,
      ),
    );
  }
}
