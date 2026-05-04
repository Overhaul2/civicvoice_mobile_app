import 'package:flutter/material.dart';
import '../utils/app_color.dart';

class MyAppTheme {
  static ThemeData whiteTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: MyAppColors.Primary,
    scaffoldBackgroundColor: MyAppColors.Background,
    fontFamily: 'Roboto',
    navigationDrawerTheme: NavigationDrawerThemeData(
      indicatorColor: MyAppColors.Primary, // Ta couleur ici
    ),
    colorScheme: ColorScheme.light(
      primary: MyAppColors.Primary,
      secondary: MyAppColors.Secondary,
      surface: MyAppColors.White,
      error: MyAppColors.Error,
      onPrimary: MyAppColors.TextWhite,
    ),

    // Typographie pour les enjeux et données clés
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: MyAppColors.Primary,
      ),
      headlineMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: MyAppColors.TextBlack,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: MyAppColors.TextBlack,
        height: 1.5, // Meilleure lisibilité pour les textes
      ),
      labelLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: MyAppColors.Primary,
      ),
    ),

    // Boutons primaires pour les actions clés
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: MyAppColors.TextWhite,
        backgroundColor: MyAppColors.Primary,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          inherit: true,
        ),
      ),
    ),

    // Champs de saisie (Consultations/Identifiants) [cite: 18, 20]
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      filled: true,
      fillColor: MyAppColors.White,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: MyAppColors.Primary, width: 2),
      ),
    ),

    // Cartes pour afficher les consultations
    cardTheme: CardThemeData(
      color: MyAppColors.White,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );

  // Thème Sombre adapté
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: MyAppColors.Primary,
    scaffoldBackgroundColor: MyAppColors.SurfaceDark,
    fontFamily: 'Roboto',
    colorScheme: const ColorScheme.dark(
      primary: MyAppColors.Primary,
      secondary: MyAppColors.Secondary,
      surface: Color(0xFF1E1E1E),
      error: MyAppColors.Error,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MyAppColors
            .Primary, // Assurez-vous que Primary est assez clair en Dark Mode
        foregroundColor: Colors.white,
        elevation: 4, // Ajoute de la profondeur pour la visibilité
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.bold, inherit: true),
      ),
    ),
  );
}
