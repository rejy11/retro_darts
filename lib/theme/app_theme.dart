import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color_tokens.dart';

abstract class AppTheme {
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: const ColorScheme.dark(
      brightness: Brightness.dark,
      primary: NeonColors.accentOrange,
      onPrimary: NeonColors.accentOnDark,
      secondary: NeonColors.accentTeal,
      onSecondary: NeonColors.onSecondary,
      surface: NeonColors.surface,
      onSurface: NeonColors.textPrimary,
      surfaceContainer: NeonColors.cardActive,
      error: NeonColors.error,
      onError: NeonColors.onError,
      outline: NeonColors.borderSubtle,
      outlineVariant: NeonColors.borderAccent,
    ),

    scaffoldBackgroundColor: NeonColors.background,

    textTheme: GoogleFonts.pressStart2pTextTheme(
      const TextTheme(
        displayLarge: TextStyle(
          fontSize: 48,
          color: NeonColors.textPrimary,
          letterSpacing: 2,
        ),
        displayMedium: TextStyle(
          fontSize: 32,
          color: NeonColors.textPrimary,
          letterSpacing: 2,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          color: NeonColors.textPrimary,
          letterSpacing: 2,
        ),
        headlineMedium: TextStyle(
          fontSize: 14,
          color: NeonColors.textPrimary,
          letterSpacing: 3,
        ),
        titleSmall: TextStyle(
          fontSize: 9,
          color: NeonColors.textSecondary,
          letterSpacing: 1,
        ),
        bodyMedium: TextStyle(fontSize: 10, color: NeonColors.textPrimary),
        labelLarge: TextStyle(
          fontSize: 20,
          color: NeonColors.accentTeal,
          letterSpacing: 1,
        ),
        labelSmall: TextStyle(fontSize: 7, color: NeonColors.textSecondary),
      ),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: NeonColors.background,
      foregroundColor: NeonColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.pressStart2p(
        fontSize: 12,
        letterSpacing: 3,
        color: NeonColors.textPrimary,
      ),
      iconTheme: const IconThemeData(color: NeonColors.textSecondary),
    ),

    cardTheme: CardThemeData(
      color: NeonColors.cardActive,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: NeonColors.borderSubtle, width: 1.5),
      ),
      margin: EdgeInsets.zero,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: NeonColors.accentOrange,
        foregroundColor: NeonColors.accentOnDark,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        textStyle: GoogleFonts.pressStart2p(fontSize: 10, letterSpacing: 2),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: NeonColors.accentOrange,
        backgroundColor: NeonColors.cardActive,
        side: const BorderSide(color: NeonColors.accentOrange, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        textStyle: GoogleFonts.pressStart2p(fontSize: 9, letterSpacing: 1),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: NeonColors.accentOrange,
        textStyle: GoogleFonts.pressStart2p(fontSize: 9, letterSpacing: 1),
      ),
    ),

    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return NeonColors.accentOrange;
        }
        return NeonColors.borderSubtle;
      }),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return NeonColors.accentOrange;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(NeonColors.accentOnDark),
      side: const BorderSide(color: NeonColors.borderSubtle, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: NeonColors.cardActive,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: NeonColors.borderAccent, width: 1.5),
      ),
      titleTextStyle: GoogleFonts.pressStart2p(
        fontSize: 14,
        color: NeonColors.textPrimary,
        letterSpacing: 1,
      ),
      contentTextStyle: GoogleFonts.pressStart2p(
        fontSize: 9,
        color: NeonColors.textSecondary,
      ),
    ),

    dividerTheme: const DividerThemeData(
      color: NeonColors.borderSubtle,
      thickness: 1,
      space: 1,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: false,
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: NeonColors.borderSubtle, width: 1),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: NeonColors.accentOrange, width: 1.5),
      ),
      hintStyle: GoogleFonts.pressStart2p(
        fontSize: 9,
        color: NeonColors.textMuted,
      ),
      labelStyle: GoogleFonts.pressStart2p(
        fontSize: 9,
        color: NeonColors.textSecondary,
      ),
    ),

    listTileTheme: const ListTileThemeData(
      tileColor: Colors.transparent,
      textColor: NeonColors.textPrimary,
      iconColor: NeonColors.textSecondary,
      contentPadding: EdgeInsets.symmetric(horizontal: 0),
    ),

    extensions: [NumpadKeyTheme.defaults],
  );
}

@immutable
class NumpadKeyTheme extends ThemeExtension<NumpadKeyTheme> {
  const NumpadKeyTheme({
    required this.decoration,
    required this.textStyle,
    required this.actionDecoration,
    required this.actionTextStyle,
  });

  final BoxDecoration decoration;
  final TextStyle textStyle;
  final BoxDecoration actionDecoration;
  final TextStyle actionTextStyle;

  static NumpadKeyTheme get defaults => NumpadKeyTheme(
    decoration: const BoxDecoration(
      color: NeonColors.cardActive,
      borderRadius: BorderRadius.all(Radius.circular(6)),
      border: Border.fromBorderSide(
        BorderSide(color: NeonColors.borderSubtle, width: 1.5),
      ),
    ),
    textStyle: GoogleFonts.pressStart2p(
      fontSize: 20,
      color: NeonColors.accentTeal,
    ),
    actionDecoration: const BoxDecoration(
      color: NeonColors.cardActive,
      borderRadius: BorderRadius.all(Radius.circular(6)),
      border: Border.fromBorderSide(
        BorderSide(color: NeonColors.accentOrange, width: 1.5),
      ),
    ),
    actionTextStyle: GoogleFonts.pressStart2p(
      fontSize: 12,
      color: NeonColors.accentOrange,
      letterSpacing: 0.5,
    ),
  );

  @override
  NumpadKeyTheme copyWith({
    BoxDecoration? decoration,
    TextStyle? textStyle,
    BoxDecoration? actionDecoration,
    TextStyle? actionTextStyle,
  }) => NumpadKeyTheme(
    decoration: decoration ?? this.decoration,
    textStyle: textStyle ?? this.textStyle,
    actionDecoration: actionDecoration ?? this.actionDecoration,
    actionTextStyle: actionTextStyle ?? this.actionTextStyle,
  );

  @override
  NumpadKeyTheme lerp(NumpadKeyTheme? other, double t) => this;
}
