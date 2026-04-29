import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/modules/x01/game/x01_game_bloc.dart';
import 'package:retro_darts/modules/x01/game/x01_game_state.dart';
import 'package:retro_darts/theme/app_theme.dart';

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
        child: Text(
          state.newScore.toString(),
          style: Theme.of(context).textTheme.displaySmall,
        ),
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
    final numpad = Theme.of(context).extension<NumpadKeyTheme>()!;
    return _KeyButton(
      onTap: onTap,
      decoration: numpad.actionDecoration,
      child: Text(
        actionText,
        style: numpad.actionTextStyle,
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _NumberButton extends StatelessWidget {
  const _NumberButton(this.value);

  final int value;

  @override
  Widget build(BuildContext context) {
    final numpad = Theme.of(context).extension<NumpadKeyTheme>()!;
    return _KeyButton(
      onTap: () => context.read<X01GameBloc>().updateNewScore(value),
      decoration: numpad.decoration,
      child: Text(value.toString(), style: numpad.textStyle),
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({
    required this.onTap,
    required this.decoration,
    required this.child,
  });

  final VoidCallback? onTap;
  final BoxDecoration decoration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap != null ? 1.0 : 0.4,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Ink(
            decoration: decoration,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
