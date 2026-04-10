import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/borders/pixel_box_border.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_bloc.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_text_field.dart';
import 'package:retro_darts/widgets/number_stepper.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class X01SettingsScreen extends StatelessWidget {
  const X01SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final players = const [
      Player(id: 1, name: 'Player 1'),
      Player(id: 2, name: 'Player 2'),
    ];
    return BlocProvider<X01SettingsBloc>(
      create: (context) => X01SettingsBloc(
        X01SettingsState(
          players: players,
          startingScore: 301,
          legsToWin: 1,
          startingPlayer: players.first,
        ),
      ),
      child: BlocBuilder<X01SettingsBloc, X01SettingsState>(
        builder: (context, state) => GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
          child: Scaffold(
            appBar: AppBar(title: const Text('SETTINGS'), centerTitle: true),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(Spacing.screenPadding),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Spacing.xl,
                    children: [
                      _PlayerTable(),
                      _StartingScoresWidget(),
                      _NumberOfLegsWidget(),
                    ],
                  ),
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
    );
  }
}

class _PlayerTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    return _Container(
      title: 'Players',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // const SizedBox(height: Spacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NumberStepper(
                content: '${bloc.state.players.length}',
                onIncrement: bloc.addPlayer,
                onDecrement: bloc.removePlayer,
              ),
              Column(
                children: [
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: Text(
                      'Throwing',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(height: Spacing.s),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: Text(
                      'first?',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: Spacing.l),

          // Divider(),
          ...bloc.state.players.map<ListTile>(
            (p) => ListTile(
              title: CustomTextField(value: p.name),
              trailing: Checkbox(
                value: p == bloc.state.startingPlayer,
                onChanged: (value) => bloc.updateStartingPlayer(p),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StartingScoresWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    final List<int> startingScores = [301, 501];
    return _Container(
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
    return _Container(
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

class _Container extends StatelessWidget {
  const _Container({required this.child, required this.title});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: PixelBoxBorder.solid(
          borderRadius: BorderRadius.circular(4),
          pixelSize: 1,
          color: Colors.black26,
        ),
        // color: Colors.,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(title, style: Theme.of(context).textTheme.bodySmall),
          ),
          Divider(color: Colors.grey[300], height: 1),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    );
  }
}
