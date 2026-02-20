import 'package:flutter/material.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_screen.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/custom_filled_button.dart';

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
            children: [
              CustomFilledButton(
                label: 'X01',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const X01SettingsScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
