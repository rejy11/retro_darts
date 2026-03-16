import 'package:flutter/material.dart';

class RetroArcadeButtonTheme extends ThemeExtension<RetroArcadeButtonTheme> {
  final Color backgroundColor;
  final Color foregroundColor;
  final Color disabledBackgroundColor;
  final Color disabledForegroundColor;
  final EdgeInsets padding;

  const RetroArcadeButtonTheme({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.disabledBackgroundColor,
    required this.disabledForegroundColor,
    required this.padding,
  });

  @override
  RetroArcadeButtonTheme copyWith({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? disabledBackgroundColor,
    Color? disabledForegroundColor,
    EdgeInsets? padding,
  }) {
    return RetroArcadeButtonTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      padding: padding ?? this.padding,
    );
  }

  @override
  RetroArcadeButtonTheme lerp(
    ThemeExtension<RetroArcadeButtonTheme>? other,
    double t,
  ) {
    if (other is! RetroArcadeButtonTheme) return this;

    return RetroArcadeButtonTheme(
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      foregroundColor: Color.lerp(foregroundColor, other.foregroundColor, t)!,
      disabledBackgroundColor: Color.lerp(
        disabledBackgroundColor,
        other.disabledBackgroundColor,
        t,
      )!,
      disabledForegroundColor: Color.lerp(
        disabledForegroundColor,
        other.disabledForegroundColor,
        t,
      )!,
      padding: EdgeInsets.lerp(padding, other.padding, t)!,
    );
  }
}
