import 'package:flutter/material.dart';

class AppColors {
  // Brand Primary & Accents (matching mq1.png & mq2.png)
  static const Color primary = Color(0xFFFF5C4D);
  static const Color primaryDark = Color(0xFFE04537);
  static const Color primaryLight = Color(0xFFFFECE8);
  static const Color secondary = Color(0xFFFF8A00);

  // Backgrounds
  static const Color background = Color(0xFFFBF7F4);
  static const Color surface = Colors.white;
  static const Color darkBackground = Color(0xFF121214);
  static const Color darkSurface = Color(0xFF1C1D21);

  // Typography
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textMuted = Color(0xFF9E9E9E);
  static const Color textLight = Colors.white;

  // Accents & Badges
  static const Color starGold = Color(0xFFFFB800);
  static const Color badgePeach = Color(0xFFFFEFEA);
  static const Color badgePeachText = Color(0xFFFF5C4D);
  static const Color badgeMint = Color(0xFFE8F8F0);
  static const Color badgeMintText = Color(0xFF00B050);
  static const Color badgeFiery = Color(0xFFFFECE8);
  static const Color badgeFieryText = Color(0xFFE53935);
  static const Color badgeSweets = Color(0xFFF5EEFA);
  static const Color badgeSweetsText = Color(0xFF8E24AA);

  // Borders & Dividers
  static const Color border = Color(0xFFF0EBE6);
  static const Color divider = Color(0xFFEEEEEE);

  // Payment Methods
  static const Color waveBlue = Color(0xFF1BA6E5);
  static const Color orangeMoney = Color(0xFFFF7900);
  static const Color mtnYellow = Color(0xFFFFCC00);
  static const Color moovBlue = Color(0xFF0066B2);
  static const Color cashGreen = Color(0xFF2E7D32);

  // Dynamic Context-Aware Colors (Light / Dark Mode Support)
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color bg(BuildContext context) =>
      isDark(context) ? darkBackground : background;

  static Color card(BuildContext context) =>
      isDark(context) ? darkSurface : Colors.white;

  static Color text(BuildContext context) =>
      isDark(context) ? const Color(0xFFF5F5F7) : textPrimary;

  static Color subtext(BuildContext context) =>
      isDark(context) ? const Color(0xFFA1A1AA) : textSecondary;

  static Color borderCol(BuildContext context) =>
      isDark(context) ? const Color(0xFF27272A) : border;

  static Color surfaceLight(BuildContext context) =>
      isDark(context) ? const Color(0xFF242529) : const Color(0xFFF7F5F2);
}

extension ChopChopThemeX on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  Color get bg => isDarkMode ? AppColors.darkBackground : AppColors.background;
  Color get card => isDarkMode ? AppColors.darkSurface : Colors.white;
  Color get textColor =>
      isDarkMode ? const Color(0xFFF5F5F7) : AppColors.textPrimary;
  Color get subtextColor =>
      isDarkMode ? const Color(0xFFA1A1AA) : AppColors.textSecondary;
  Color get borderColor =>
      isDarkMode ? const Color(0xFF27272A) : AppColors.border;
  Color get surfaceLight =>
      isDarkMode ? const Color(0xFF242529) : const Color(0xFFF7F5F2);
}
