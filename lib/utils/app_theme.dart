import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: appSecondaryColor,
        surface: scaffoldColorLight,
        error: errorTextColor,
      ),
      scaffoldBackgroundColor: scaffoldColorLight,
      useMaterial3: true,
      fontFamily: GoogleFonts.poppins().fontFamily,
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),
      cardColor: cardColor,
      dividerColor: borderColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: scaffoldColorLight,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.dark,
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: appSecondaryColor,
        surface: scaffoldColorDark,
        error: errorTextColor,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: scaffoldColorDark,
      useMaterial3: true,
      fontFamily: GoogleFonts.poppins().fontFamily,
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      cardColor: scaffoldSecondaryDark,
      dividerColor: Colors.white12,
      appBarTheme: const AppBarTheme(
        backgroundColor: scaffoldColorDark,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.dark,
        ),
      ),
    );
  }
}
