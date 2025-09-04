import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF18375D);
  static const Color background = Color(0xFF18375D);
  static const Color white = Colors.white;
  static const Color accent = Color(0xFFFFDE59);
  static const Color cardBackground = Colors.white12;
  static const double borderRadius = 16.0;

  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: background,
    fontFamily: 'Poppins',
    appBarTheme: AppBarTheme(
      backgroundColor: primary,
      iconTheme: IconThemeData(color: white), // white back button
      titleTextStyle: TextStyle(
        color: white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ), // white title text
      elevation: 0,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: white),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: accent,
    ),
  );

  static TextStyle titleStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: white,
  );

  static TextStyle cardTitleStyle = TextStyle(
    color: white,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static TextStyle cardSubtitleStyle = TextStyle(
    color: Colors.white70,
    fontSize: 14,
  );

  static TextStyle cardTextStyle = TextStyle(
    color: white,
    fontSize: 18,
  );

  static TextStyle buttonTextStyle = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );

  static ButtonStyle elevatedButtonStyle = ElevatedButton.styleFrom(
    minimumSize: Size(double.infinity, 50),
    backgroundColor: accent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius),
    ),
    elevation: 5,
  );
}
