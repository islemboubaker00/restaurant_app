import 'package:flutter/material.dart';

const Color seatlyBrown = Color(0xFF491305);
const Color seatlyOrange = Color(0xFFFF7900);
const Color seatlyCream = Color(0xFFFFF8F3);
const Color seatlyWhite = Color(0xFFFFFFFF);

class SeatlyTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: seatlyCream,

      colorScheme: const ColorScheme.light(
        primary: seatlyBrown,
        secondary: seatlyOrange,
        surface: seatlyWhite,
        onPrimary: seatlyWhite,
        onSecondary: seatlyWhite,
        onSurface: seatlyBrown,
      ),

      // Typography
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: seatlyBrown,
        ),
        headlineMedium: TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.bold,
          color: seatlyBrown,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: seatlyBrown,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: seatlyBrown,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: seatlyBrown),
        bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF755E56)),
      ),

      // Input Fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: seatlyWhite,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),

        labelStyle: const TextStyle(color: Color(0xFF755E56), fontSize: 14),

        hintStyle: const TextStyle(color: Color(0xFFB5A49D), fontSize: 14),

        prefixIconColor: seatlyBrown,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEADDD5)),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEADDD5)),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: seatlyOrange, width: 1.8),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1.8),
        ),
      ),

      // Elevated Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: seatlyBrown,
          foregroundColor: seatlyWhite,
          elevation: 0,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: seatlyWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFF0E5DE)),
        ),
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: seatlyCream,
        foregroundColor: seatlyBrown,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
          color: seatlyBrown,
        ),
      ),

      // SnackBars
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: seatlyBrown,
        contentTextStyle: const TextStyle(color: seatlyWhite, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
