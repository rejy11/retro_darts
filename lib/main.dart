import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:retro_darts/modules/game_mode/screens/game_mode_screen.dart';
import 'package:retro_darts/modules/x01/game/x01_game_screen.dart';
import 'package:retro_darts/modules/x01/services/x01_game_service.dart';
import 'package:retro_darts/modules/x01/settings/x01_settings_screen.dart';
import 'package:retro_darts/widgets/retro_arcade_button_theme.dart';

final getIt = GetIt.instance;

void main() {
  getIt.registerSingleton<X01GameService>(X01GameService());
  runApp(MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'game_mode',
      builder: (context, state) => const GameModeScreen(),
      routes: [
        GoRoute(
          path: 'x01_settings',
          name: 'x01_settings',
          builder: (context, state) => const X01SettingsScreen(),
          routes: [
            GoRoute(
              path: 'x01_game',
              name: 'x01_game',
              builder: (context, state) => const X01GameScreen(),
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
      theme:
          ThemeData.from(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.green,
            ).copyWith(brightness: Brightness.light),
            textTheme: GoogleFonts.pressStart2pTextTheme(),
          ).copyWith(
            extensions: [
              const RetroArcadeButtonTheme(
                backgroundColor: Color.fromRGBO(79, 222, 69, 1),
                foregroundColor: Colors.black,
                disabledBackgroundColor: Colors.grey,
                disabledForegroundColor: Colors.black38,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              ),
            ],
          ),
    );
  }
}
