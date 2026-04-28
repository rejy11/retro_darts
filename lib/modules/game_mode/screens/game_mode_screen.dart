import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/extensions/iterable_extensions.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class GameModeScreen extends StatelessWidget {
  const GameModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GAME MODE'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Spacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              PrimaryButton(
                child: const Text('Classic'),
                onTap: () => context.goNamed('x01_settings'),
              ),
              PrimaryButton(
                child: const Text('Double Chase'),
                onTap: () => context.goNamed('double_chase_settings'),
              ),
            ].intersperse(const SizedBox(height: Spacing.l)).toList(),
          ),
        ),
      ),
    );
  }
}
