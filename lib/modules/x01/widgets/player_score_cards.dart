import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:flutter/material.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';
import 'package:retro_darts/theme/color_tokens.dart';

class PlayerScoreCards extends StatelessWidget {
  const PlayerScoreCards({super.key, required this.state});

  static const int crossAxisCount = 2;
  static const double spacing = 8;
  final List<X01GamePlayerState> state;

  Widget _buildPlayerScoreCard(BuildContext context, X01GamePlayerState state) {
    final theme = Theme.of(context).textTheme;
    return Opacity(
      opacity: state.isThrowing ? 1.0 : 0.7,
      child: Card(
        margin: EdgeInsets.zero,
        color: state.isThrowing
            ? NeonColors.cardActive
            : NeonColors.cardInactive,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: state.isThrowing
                ? NeonColors.accentTeal
                : NeonColors.borderSubtle,
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                state.player.name,
                style: theme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              AnimatedNumberText(
                state.remainingScore,
                style: theme.displayMedium ?? const TextStyle(fontSize: 32),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeIn,
              ),
              Text(state.checkoutRoute ?? '', style: theme.labelMedium),
              Text('Legs won: ${state.legsWon}', style: theme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final children = state
        .map<Widget>((s) => _buildPlayerScoreCard(context, s))
        .toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final totalHeight = constraints.maxHeight;
        final rowCount = (children.length / crossAxisCount).ceil();
        final totalSpacing = spacing * (rowCount - 1);
        final itemHeight = (totalHeight - totalSpacing) / rowCount;
        final itemWidth =
            (constraints.maxWidth - spacing * (crossAxisCount - 1)) /
            crossAxisCount;
        final aspectRatio = itemWidth / itemHeight;

        return GridView.count(
          crossAxisCount: 2,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          childAspectRatio: aspectRatio,
          children: children,
        );
      },
    );
  }
}
