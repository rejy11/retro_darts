import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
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
        builder: (context, state) => GestureDetector(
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
                    CustomTextField(
                      key: ValueKey(state.playerOne.id),
                      value: state.playerOne.name,
                      labelText: 'Player name',
                      onChanged: (value) => context.read<X01SettingsBloc>().add(
                        X01SettingsPlayerNameChanged(
                          player: state.playerOne,
                          name: value,
                        ),
                      ),
                    ),
                    const SizedBox(height: Spacing.xl),
                    CustomTextField(
                      key: ValueKey(state.playerTwo.id),
                      value: state.playerTwo.name,
                      labelText: 'Player name',
                      onChanged: (value) => context.read<X01SettingsBloc>().add(
                        X01SettingsPlayerNameChanged(
                          player: state.playerTwo,
                          name: value,
                        ),
                      ),
                    ),
                    const SizedBox(height: Spacing.xxl),
                    Text(
                      'Starting score',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: Spacing.m),
                    Expanded(
                      child: _StartingScoresWidget(
                        startingScore: state.startingScore,
                      ),
                    ),
                    CustomFilledButton(
                      onPressed: () => _startButtonTapped(context),
                      label: 'START',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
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
    FocusScope.of(context).requestFocus(FocusNode());
    final X01SettingsBloc settingsBloc = context.read<X01SettingsBloc>();
    await showDialog(
      context: context,
      builder: ((context) {
        return createAlertDialog(
          titleText: 'Throwing first',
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
                  playerName: settingsBloc.state.playerOne.name.isNotEmpty
                      ? settingsBloc.state.playerOne.name
                      : 'Player one',
                  onPressed: () {
                    settingsBloc.add(
                      X01SettingsStartGame(
                        throwingPlayer: settingsBloc.state.playerOne,
                      ),
                    );
                    _goToX01Screen(context);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: _buildPlayerButton(
                  playerName: settingsBloc.state.playerTwo.name.isNotEmpty
                      ? settingsBloc.state.playerTwo.name
                      : 'Player two',
                  onPressed: () {
                    settingsBloc.add(
                      X01SettingsStartGame(
                        throwingPlayer: settingsBloc.state.playerTwo,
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
  const _StartingScoresWidget({required this.startingScore});

  final int startingScore;

  @override
  Widget build(BuildContext context) {
    final List<int> startingScores = [301, 501];
    return RadioGroup<int>(
      onChanged: (int? value) {
        context.read<X01SettingsBloc>().add(
          X01SettingsScoreChanged(startingScore: value!),
        );
      },
      groupValue: startingScore,
      child: ListView.builder(
        itemCount: startingScores.length,
        itemBuilder: (context, index) {
          return RadioListTile(
            title: Text(startingScores[index].toString()),
            value: startingScores[index],
          );
        },
      ),
    );
  }
}
