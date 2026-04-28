import 'package:flutter/material.dart';

/// Neon Nights — design token palette
abstract class NeonColors {
  // Backgrounds
  static const Color background = Color(0xFF121230);
  static const Color surface = Color(0xFF13132E);
  static const Color cardActive = Color(0xFF1E1E48);
  static const Color cardInactive = Color(0xFF11112A);

  // Borders
  static const Color borderSubtle = Color(0xFF3A3A90);
  static const Color borderAccent = Color(0xFFFF6B35);

  // Text
  static const Color textPrimary = Color(0xFFEEEEFF);
  static const Color textSecondary = Color(0xFF9090D8);
  static const Color textMuted = Color(0xFF5050A0);

  // Accent
  static const Color accentOrange = Color(0xFFFF6B35);
  static const Color accentTeal = Color(0xFF00FFCC);
  static const Color accentOnDark = Color(0xFF08080F);

  // Semantic aliases
  static const Color primary = accentOrange;
  static const Color onPrimary = accentOnDark;
  static const Color secondary = accentTeal;
  static const Color onSecondary = Color(0xFF08080F);
  static const Color error = Color(0xFFFF4466);
  static const Color onError = Color(0xFFFFFFFF);
}
