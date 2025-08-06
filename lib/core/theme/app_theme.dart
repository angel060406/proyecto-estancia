import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Paleta de colores principal basada en tu solicitud
  static const Color primaryColor = Color(0xFF343A40); // RGB(52, 58, 64)
  
  // Color de acento para botones, enlaces y elementos interactivos
  static const Color accentColor = Color(0xFF007BFF); // Un azul vibrante
  
  // Colores semánticos
  static const Color successColor = Color(0xFF28A745);
  static const Color errorColor = Color(0xFFDC3545);
  // --- AÑADIDO: Color de advertencia ---
  static const Color warningColor = Color(0xFFFFC107); // Amarillo/Naranja para advertencias

  // Colores de UI
  static const Color backgroundColor = Color(0xFFF8F9FA); // Gris muy claro
  static const Color cardBackgroundColor = Colors.white;
  
  // Colores de texto para jerarquía visual
  static const Color textPrimaryColor = Color(0xFF212529); // Casi negro para títulos
  static const Color textSecondaryColor = Color(0xFF6C757D); // Gris para texto secundario

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: accentColor,
        error: errorColor,
        surface: cardBackgroundColor,
        onSurface: textPrimaryColor,
      ),

      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: textSecondaryColor,
        displayColor: textPrimaryColor,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      
      cardTheme: CardThemeData(
        color: cardBackgroundColor,
        elevation: 2,
        // --- CORRECCIÓN: Usar .withAlpha() ---
        shadowColor: Colors.black.withAlpha(13), // 0.05 de opacidad
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: accentColor, width: 2),
        ),
        labelStyle: const TextStyle(color: textSecondaryColor),
      ),

      iconTheme: const IconThemeData(
        color: primaryColor,
      ),

      listTileTheme: const ListTileThemeData(
        iconColor: accentColor,
      ),
    );
  }
}