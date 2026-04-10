import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/modules/x01/game/x01_game_bloc.dart';
import 'package:retro_darts/modules/x01/game/x01_game_state.dart';
import 'package:retro_darts/borders/pixel_border.dart';

class Keypad extends StatelessWidget {
  const Keypad({super.key, required this.state});

  final X01GameState state;

  static const int crossAxisCount = 3;
  static const double spacing = 8;

  @override
  Widget build(BuildContext context) {
    final children = _buildButtons(context);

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
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: spacing,
          crossAxisSpacing: spacing,
          childAspectRatio: aspectRatio,
          children: children,
        );
      },
    );
  }

  List<Widget> _buildButtons(BuildContext context) {
    return [
      _ActionButton(
        actionText: 'UNDO',
        onTap: state.canUndo
            ? () => context.read<X01GameBloc>().undoPreviousScore()
            : null,
      ),
      Center(
        child: Text(state.newScore.toString(), style: TextStyle(fontSize: 24)),
      ),
      _ActionButton(
        actionText: 'CLEAR',
        onTap: () => context.read<X01GameBloc>().clearNewScore(),
      ),
      _NumberButton(7),
      _NumberButton(8),
      _NumberButton(9),
      _NumberButton(4),
      _NumberButton(5),
      _NumberButton(6),
      _NumberButton(1),
      _NumberButton(2),
      _NumberButton(3),
      _ActionButton(
        actionText: 'CHECK OUT',
        onTap: state.canCheckout
            ? () => context.read<X01GameBloc>().checkout()
            : null,
      ),
      _NumberButton(0),
      _ActionButton(
        actionText: state.newScore > 0 ? 'OK' : 'NO SCORE',
        onTap: () => context.read<X01GameBloc>().submitScore(),
      ),
    ];
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.actionText, required this.onTap});

  final String actionText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _Button(
      onTap: onTap,
      child: Text(actionText, style: const TextStyle(fontSize: 12)),
    );
  }
}

class _NumberButton extends StatelessWidget {
  const _NumberButton(this.value);

  final int value;

  @override
  Widget build(BuildContext context) {
    return _Button(
      onTap: () => context.read<X01GameBloc>().updateNewScore(value),
      child: Text(value.toString(), style: const TextStyle(fontSize: 24)),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({required this.onTap, required this.child});

  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        shape: PixelBorder.solid(
          borderRadius: BorderRadius.circular(4),
          pixelSize: 2,
          color: Colors.black26,
        ),
      ),
      child: child,
    );
  }
}
