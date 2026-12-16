import 'package:flutter/material.dart';

class WeatherColors {
  static const sky = Color(0xFF0EA5E9);
  static const deep = Color(0xFF0369A1);
  static const mist = Color(0xFFE0F2FE);
  static const ink = Color(0xFF0C4A6E);
  static const muted = Color(0xFF64748B);
  static const gold = Color(0xFFFBBF24);
}

ThemeData buildWeatherTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: WeatherColors.sky,
      brightness: Brightness.light,
      primary: WeatherColors.sky,
      onPrimary: Colors.white,
      secondary: WeatherColors.gold,
      surface: WeatherColors.mist,
    ),
    scaffoldBackgroundColor: WeatherColors.mist,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: WeatherColors.deep,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: WeatherColors.sky,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      ),
    ),
  );
}
