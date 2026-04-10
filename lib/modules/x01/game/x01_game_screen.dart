import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/x01/game/x01_game_bloc.dart';
import 'package:retro_darts/modules/x01/game/x01_game_state.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';
import 'package:retro_darts/modules/x01/widgets/key_pad.dart';
import 'package:retro_darts/modules/x01/widgets/player_score_cards.dart';
import 'package:retro_darts/utils/spacing.dart';

class X01GameScreen extends StatelessWidget {
  const X01GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<X01GameBloc>(
      create: (_) => X01GameBloc(getIt<X01GameService>()),
      child: BlocConsumer<X01GameBloc, X01GameState>(
        bloc: context.read(),
        listener: (context, state) {
          if (state.winningPlayer != null) {
            _showMatchWinningDialog(context, state.winningPlayer!);
          }
        },
        builder: (context, state) {
          final keyPadFlex = state.players.length > 2 ? 2 : 3;
          return Scaffold(
            appBar: AppBar(
              title: Text('First to ${state.legsToWin}'),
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
                  spacing: 8,
                  children: [
                    Expanded(
                      flex: 2,
                      child: PlayerScoreCards(state: state.players),
                    ),
                    Expanded(
                      flex: keyPadFlex,
                      child: Keypad(state: state),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showMatchWinningDialog(
    BuildContext context,
    Player matchWinningPlayer,
  ) => showDialog(
    context: context,
    builder: (_) => createAlertDialog(
      titleText: 'Game Shot',
      content: Text('${matchWinningPlayer.name} wins!'),
      actions: [
        TextButton(
          onPressed: () {
            context.read<X01GameBloc>().undoPreviousScore();
            context.pop();
          },
          child: const Text('UNDO'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).popUntil(ModalRoute.withName('x01_settings'));
          },
          child: const Text('OK'),
        ),
      ],
    ),
  );

  void _showRestartDialog(BuildContext context) => showDialog(
    context: context,
    builder: (_) => createAlertDialog(
      titleText: 'Restart?',
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('CANCEL'),
        ),
        TextButton(
          onPressed: () {
            context.read<X01GameBloc>().restartMatch();
            Navigator.of(context).pop();
          },
          child: Text('YES'),
        ),
      ],
    ),
  );
}
