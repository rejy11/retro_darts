import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:retro_darts/modules/game_mode/screens/game_mode_screen.dart';
import 'package:retro_darts/modules/x01/services/x01_state_service.dart';

final getIt = GetIt.instance;

void main() {
  getIt.registerSingleton<X01StateService>(X01StateService());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const GameModeScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        textTheme: GoogleFonts.pressStart2pTextTheme(),
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.grey[300],
        appBarTheme: AppBarTheme(backgroundColor: Colors.grey[300]),
      ),
    );
  }
}
