import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Brand {
  static const green = Color(0xFF0E7C4A);
  static const dark = Color(0xFF101828);
  static const gold = Color(0xFFF5B301);
  static const surface = Color(0xFFF7F8FA);
}

final money = NumberFormat.currency(symbol: 'US\$', decimalDigits: 2);

ThemeData buildTheme() => ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Brand.green, primary: Brand.green),
      scaffoldBackgroundColor: Brand.surface,
      appBarTheme: const AppBarTheme(backgroundColor: Brand.surface, elevation: 0, scrolledUnderElevation: 0),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFEAECF0))),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD))),
      ),
    );
