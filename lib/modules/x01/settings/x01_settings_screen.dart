import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_bloc.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_state.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_text_field.dart';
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Spacing.xl,
                  children: [
                    _PlayerTable(),
                    Divider(),
                    _StartingScoresWidget(),
                    Divider(),
                    _NumberOfLegsWidget(),
                    PrimaryButton(
                      onTap: () {
                        context.read<X01SettingsBloc>().startNewGame();
                        context.pushNamed('x01_game');
                      },
                      child: Text('START'),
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
}

class _PlayerTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    return Column(
      children: [
        Table(
          // border: TableBorder(
          //   horizontalInside: BorderSide(color: Colors.black26),
          // ),
          defaultVerticalAlignment: TableCellVerticalAlignment.bottom,
          columnWidths: const {
            0: FlexColumnWidth(1),
            1: IntrinsicColumnWidth(),
            2: IntrinsicColumnWidth(),
          },
          children: [
            TableRow(children: [SizedBox(), SizedBox(), Text('Throw first')]),
            ...bloc.state.players.map<TableRow>(
              (p) => TableRow(
                children: [
                  bloc.canRemovePlayer(p)
                      ? IconButton(
                          onPressed: bloc.removePlayer,
                          icon: Icon(Icons.close),
                        )
                      : const SizedBox(),
                  CustomTextField(
                    value: p.name,
                    labelText: 'Name',
                    onChanged: (value) => context
                        .read<X01SettingsBloc>()
                        .updatePlayerName(p, value),
                    hintText: p.name.isEmpty ? 'Player ${p.id}' : p.name,
                  ),
                  Checkbox(
                    value: p == bloc.state.startingPlayer,
                    onChanged: (value) => bloc.updateStartingPlayer(p),
                  ),
                ],
              ),
            ),
            // TableRow(
            //   children: [
            //     TableCell(child: SizedBox()),
            //     TextButton(
            //       onPressed: bloc.canAddPlayer ? bloc.addPlayer : null,
            //       child: Row(
            //         children: [
            //           Icon(Icons.add),
            //           SizedBox(width: Spacing.m),
            //           Text('Add player'),
            //         ],
            //       ),
            //     ),
            //     SizedBox(),
            //   ],
            // ),
          ],
        ),
        TextButton(
          onPressed: bloc.canAddPlayer ? bloc.addPlayer : null,
          child: Row(
            children: [
              Icon(Icons.add),
              SizedBox(width: Spacing.m),
              Text('Add player'),
            ],
          ),
        ),
      ],
    );
  }
}

class _StartingScoresWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    final List<int> startingScores = [301, 501];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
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
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<X01SettingsBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('First to', style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: Spacing.xl),
        Row(
          children: [
            _buildButton('-', bloc.decreaseNumberOfLegs),
            const SizedBox(width: Spacing.l),
            Text(
              '${bloc.state.legsToWin} leg${bloc.state.legsToWin > 1 ? 's' : ''}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(width: Spacing.l),
            _buildButton('+', bloc.increaseNumberOfLegs),
          ],
        ),
      ],
    );
  }

  Widget _buildButton(String text, VoidCallback onPressed) => OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      shape: CircleBorder(),
      side: BorderSide(width: 2),
    ),
    child: Text(text, style: TextStyle(fontSize: 24)),
  );
}
