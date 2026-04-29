import 'package:flutter/material.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_container.dart';
import 'package:retro_darts/widgets/custom_text_field.dart';
import 'package:retro_darts/widgets/number_stepper.dart';

class PlayerSettingsTable extends StatelessWidget {
  const PlayerSettingsTable({
    super.key,
    required this.players,
    required this.onAddPlayer,
    required this.onRemovePlayer,
    this.startingPlayer,
    required this.onUpdatePlayerName,
    this.onUpdateStartingPlayer,
  });

  final List<Player> players;
  final Player? startingPlayer;
  final VoidCallback onAddPlayer;
  final VoidCallback onRemovePlayer;
  final Function(Player player, String value) onUpdatePlayerName;
  final Function(Player player)? onUpdateStartingPlayer;

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      title: 'Players',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NumberStepper(
                content: '${players.length}',
                onIncrement: onAddPlayer,
                onDecrement: onRemovePlayer,
              ),
              if (startingPlayer != null)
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
          ...players.map<Widget>((p) => _buildPlayerRow(p)),
        ],
      ),
    );
  }

  Widget _buildPlayerRow(Player player) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                value: player.name,
                hintText: 'Player name',
                onChanged: (value) => onUpdatePlayerName(player, value),
              ),
            ),
            if (startingPlayer != null)
              Padding(
                padding: const EdgeInsets.only(left: Spacing.m, right: 18),
                child: Checkbox(
                  value: player == startingPlayer,
                  onChanged: onUpdateStartingPlayer != null
                      ? (value) => onUpdateStartingPlayer!(player)
                      : null,
                ),
              ),
          ],
        ),
        SizedBox(height: Spacing.m),
      ],
    );
  }
}
