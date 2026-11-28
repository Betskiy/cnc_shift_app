import 'package:flutter/material.dart';

class CncColors {
  // Тёмная тема
  static const darkBackground = Color(0xFF121110);
  static const darkSurface = Color(0xFF1C1A18);
  static const darkSurfaceElevated = Color(0xFF262320);
  static const darkBorder = Color(0xFF3A322B);
  static const darkTextPrimary = Color(0xFFF5EFEA);
  static const darkTextSecondary = Color(0xFFB3A79E);

  // Светлая тема
  static const lightBackground = Color(0xFFF6F4F1);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSurfaceElevated = Color(0xFFEDE8E2);
  static const lightBorder = Color(0xFFD9CFC4);
  static const lightTextPrimary = Color(0xFF1C1917);
  static const lightTextSecondary = Color(0xFF6B625B);

  // Общие медно-янтарные акценты
  static const copper = Color(0xFFD9823B);
  static const amber = Color(0xFFF0A84B);
  static const copperDark = Color(0xFFB86624);

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color surface(BuildContext context) =>
      _isDark(context) ? darkSurface : lightSurface;

  static Color surfaceElevated(BuildContext context) =>
      _isDark(context) ? darkSurfaceElevated : lightSurfaceElevated;

  static Color border(BuildContext context) =>
      _isDark(context) ? darkBorder : lightBorder;

  static Color textPrimary(BuildContext context) =>
      _isDark(context) ? darkTextPrimary : lightTextPrimary;

  static Color textSecondary(BuildContext context) =>
      _isDark(context) ? darkTextSecondary : lightTextSecondary;
}

class CncThemeController {
  CncThemeController._();
  static final CncThemeController instance = CncThemeController._();

  final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(
    ThemeMode.system,
  );

  void setThemeMode(ThemeMode mode) {
    themeMode.value = mode;
  }
}

ThemeData buildCncDarkTheme() {
  const colorScheme = ColorScheme.dark(
    primary: CncColors.copper,
    onPrimary: Color(0xFF18110A),
    secondary: CncColors.amber,
    onSecondary: Color(0xFF18110A),
    surface: CncColors.darkSurface,
    onSurface: CncColors.darkTextPrimary,
    outline: CncColors.darkBorder,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: CncColors.darkBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: CncColors.darkBackground,
      foregroundColor: CncColors.darkTextPrimary,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: CncColors.darkTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: CncColors.darkSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: CncColors.darkBorder, width: 1),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: CncColors.darkBorder,
      thickness: 1,
    ),
  );
}

ThemeData buildCncLightTheme() {
  const colorScheme = ColorScheme.light(
    primary: CncColors.copperDark,
    onPrimary: Colors.white,
    secondary: CncColors.copper,
    onSecondary: Colors.white,
    surface: CncColors.lightSurface,
    onSurface: CncColors.lightTextPrimary,
    outline: CncColors.lightBorder,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: CncColors.lightBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: CncColors.lightBackground,
      foregroundColor: CncColors.lightTextPrimary,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: CncColors.lightTextPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: CncColors.lightSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: CncColors.lightBorder, width: 1),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: CncColors.lightBorder,
      thickness: 1,
    ),
  );
}
