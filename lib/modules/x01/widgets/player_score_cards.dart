import 'package:flutter/material.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';
import 'package:retro_darts/modules/x01/widgets/player_score.dart';

class PlayerScoreCards extends StatelessWidget {
  const PlayerScoreCards({super.key, required this.state});

  static const int crossAxisCount = 2;
  static const double spacing = 8;
  final List<X01GamePlayerState> state;

  @override
  Widget build(BuildContext context) {
    final children = state.map<Widget>((s) => PlayerScore(state: s)).toList();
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
