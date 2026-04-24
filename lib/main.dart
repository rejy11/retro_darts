import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_screen.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';
import 'package:retro_darts/modules/double_chase/settings/double_chase_settings_screen.dart';
import 'package:retro_darts/modules/game_mode/screens/game_mode_screen.dart';
import 'package:retro_darts/modules/x01/game/x01_game_screen.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_screen.dart';

final getIt = GetIt.instance;

void main() {
  getIt.registerSingleton<X01GameService>(X01GameService());
  getIt.registerSingleton<DoubleChaseGameService>(DoubleChaseGameService());
  runApp(MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'game_mode',
      builder: (_, __) => const GameModeScreen(),
      routes: [
        GoRoute(
          path: 'x01_settings',
          name: 'x01_settings',
          builder: (_, __) => const X01SettingsScreen(),
          routes: [
            GoRoute(
              path: 'x01_game',
              name: 'x01_game',
              builder: (_, __) => const X01GameScreen(),
            ),
          ],
        ),
        GoRoute(
          path: 'double_chase_settings',
          name: 'double_chase_settings',
          builder: (_, __) => const DoubleChaseSettingsScreen(),
          routes: [
            GoRoute(
              path: 'double_chase_game',
              name: 'double_chase_game',
              builder: (_, __) => DoubleChaseGameScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ).copyWith(brightness: Brightness.light, surface: Colors.white),
        textTheme: GoogleFonts.pressStart2pTextTheme(),
      ),
    );
  }
}
