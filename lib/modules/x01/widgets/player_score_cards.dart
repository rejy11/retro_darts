import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:flutter/material.dart';
import 'package:retro_darts/modules/x01/game/x01_game_player_state.dart';
import 'package:retro_darts/theme/color_tokens.dart';

class PlayerScoreCards extends StatelessWidget {
  const PlayerScoreCards({super.key, required this.state});

  static const int crossAxisCount = 2;
  static const double spacing = 8;
  final List<X01GamePlayerState> state;

  @override
  Widget build(BuildContext context) {
    final children = state
        .map<Widget>((s) => _PlayerScoreCard(state: s))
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

class _PlayerScoreCard extends StatefulWidget {
  const _PlayerScoreCard({required this.state});

  final X01GamePlayerState state;

  @override
  State<_PlayerScoreCard> createState() => _PlayerScoreCardState();
}

class _PlayerScoreCardState extends State<_PlayerScoreCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _glow;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _glow = Tween<double>(
      begin: 0.0,
      end: 12.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    if (widget.state.isThrowing) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(_PlayerScoreCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.isThrowing && !oldWidget.state.isThrowing) {
      _controller.repeat(reverse: true);
    } else if (!widget.state.isThrowing && oldWidget.state.isThrowing) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Opacity(
      opacity: widget.state.isThrowing ? 1.0 : 0.7,
      child: AnimatedBuilder(
        animation: _glow,
        builder: (context, child) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: widget.state.isThrowing
                ? [
                    BoxShadow(
                      color: NeonColors.accentTeal.withValues(alpha: 0.55),
                      blurRadius: _glow.value,
                      spreadRadius: _glow.value / 5,
                    ),
                  ]
                : const [],
          ),
          child: child,
        ),
        child: Card(
          margin: EdgeInsets.zero,
          color: widget.state.isThrowing
              ? NeonColors.cardActive
              : NeonColors.cardInactive,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(
              color: widget.state.isThrowing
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
                  widget.state.player.name,
                  style: theme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                AnimatedNumberText(
                  widget.state.remainingScore,
                  style: theme.displayMedium ?? const TextStyle(fontSize: 32),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                ),
                Text(
                  widget.state.checkoutRoute ?? '',
                  style: theme.labelMedium,
                ),
                Text(
                  'Legs won: ${widget.state.legsWon}',
                  style: theme.labelMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
