import 'package:flutter/material.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
   fontFamily: 'Roboto',
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F7B5F)),
    scaffoldBackgroundColor: const Color(0xFFF4F6F5),

    // text box style
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),

    // button style
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0F7B5F),
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(fontFamily: 'OpenSans', fontWeight: FontWeight.bold),
      ),
    ),
  );
}