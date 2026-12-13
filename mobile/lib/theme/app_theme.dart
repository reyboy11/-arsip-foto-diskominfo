import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData theme = ThemeData(
    useMaterial3: true,

    fontFamily: "Roboto",

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff005BAC),

      primary: const Color(0xff005BAC),
    ),

    scaffoldBackgroundColor: const Color(0xffF4F7FB),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff005BAC),

      foregroundColor: Colors.white,

      elevation: 0,

      centerTitle: true,

      titleTextStyle: TextStyle(
        fontSize: 20,

        fontWeight: FontWeight.bold,

        color: Colors.white,
      ),
    ),

    cardTheme: CardThemeData(
      color: Colors.white,

      elevation: 5,

      shadowColor: Colors.black12,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,

      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),

        borderSide: BorderSide.none,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff005BAC),

        foregroundColor: Colors.white,

        minimumSize: const Size(double.infinity, 52),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    ),
  );
}
