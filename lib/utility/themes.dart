import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Color.fromARGB(255, 114, 50, 114),

    primary: Color.fromARGB(255, 224, 196, 230),

    secondary: Color.fromARGB(255, 192, 122, 208),
    onSecondary: Color.fromARGB(255, 51, 22, 51),

    tertiary: Color.fromARGB(255, 114, 50, 114),

    surface: Color.fromARGB(255, 252, 252, 252),
    onSurface: Color.fromARGB(255, 51, 50, 51),

    shadow: Color.fromARGB(255, 100, 93, 102),

    error: Color.fromARGB(255, 255, 0, 0)
  ),

  textTheme: TextTheme(
    headlineLarge: GoogleFonts.imperialScript(
      textStyle: const TextStyle(
        fontSize: 128,
        fontWeight: FontWeight(400),
        decoration: TextDecoration.none,
      ),  
    ),
    headlineMedium: GoogleFonts.imperialScript(
      textStyle: const TextStyle(
        fontSize: 64,
        fontWeight: FontWeight(400),
        decoration: TextDecoration.none,
      ),  
    ),
    
    titleLarge: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight(600),
        decoration: TextDecoration.none,
      )
    ),
    titleMedium: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight(600),
        decoration: TextDecoration.none,
      )
    ),
    titleSmall: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight(600),
        decoration: TextDecoration.none,
      )
    ),


    bodyLarge: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight(400),
        decoration: TextDecoration.none,
      )
    ),
    bodySmall: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight(400),
        decoration: TextDecoration.none,
      )
    ),

    labelLarge: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight(600),
        decoration: TextDecoration.none,
      )
    ),
    labelMedium: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight(600),
        decoration: TextDecoration.none,
      )
    ),
    labelSmall: GoogleFonts.inter(
      textStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight(600),
        decoration: TextDecoration.none,
      )
    ),
  )
);