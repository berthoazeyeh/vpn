import 'package:flutter/material.dart';
import 'package:vpn_app/vpn_app.dart';

class AppTheme {
  // ==========================================
  // COULEURS PRINCIPALES (VPN App)
  // ==========================================
  static const Color _darkBg = Color(0xFF0A0E1A); // Fond principal bleu nuit
  static const Color _darkSurface = Color(0xFF111827); // Cards / surfaces
  static const Color _darkCard = Color(0xFF1A2235); // Cards secondaires
  static const Color _accentBlue = Color(
    0xFF4361EE,
  ); // Bleu principal (boutons, actif)
  static const Color _accentBlueLt = Color(
    0xFF5B8DEF,
  ); // Bleu clair (hover / gradient)
  static const Color _premiumGold = Color(
    0xFFFBBF24,
  ); // Jaune/or (Premium badge)
  static const Color _textPrimary = Color(
    0xFFF1F5F9,
  ); // Texte principal blanc cassé
  static const Color _textSecondary = Color(
    0xFF94A3B8,
  ); // Texte secondaire gris bleuté
  static const Color _textMuted = Color(0xFF475569); // Texte désactivé
  static const Color _borderColor = Color(0xFF1E2D45); // Bordures subtiles
  static const Color _errorRed = Color(0xFFEF4444); // Rouge erreur
  static const Color _successGreen = Color(0xFF22C55E); // Vert connecté

  // ==========================================
  // THÈME SOMBRE (Design principal VPN)
  // ==========================================
  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      colorScheme: const ColorScheme.dark(
        primary: _accentBlue,
        onPrimary: Colors.white,
        primaryContainer: _darkCard,
        onPrimaryContainer: _textPrimary,

        secondary: _accentBlueLt,
        onSecondary: Colors.white,
        secondaryContainer: _darkSurface,
        onSecondaryContainer: _textSecondary,

        tertiary: _premiumGold,
        onTertiary: Color(0xFF1A1000),

        surface: _darkSurface,
        onSurface: _textPrimary,

        error: _errorRed,
        onError: Colors.white,

        outline: _borderColor,
        outlineVariant: _darkCard,
      ),

      scaffoldBackgroundColor: _darkBg,

      appBarTheme: const AppBarTheme(
        backgroundColor: _darkBg,
        foregroundColor: _textPrimary,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: _textSecondary),
        titleTextStyle: TextStyle(
          color: _textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkCard,
        hintStyle: const TextStyle(color: _textMuted),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _borderColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _accentBlue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _errorRed, width: 1),
        ),
        prefixIconColor: _textSecondary,
        suffixIconColor: _textSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _accentBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          disabledBackgroundColor: _darkCard,
          disabledForegroundColor: _textMuted,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _accentBlueLt,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _textPrimary,
          side: const BorderSide(color: _borderColor, width: 1),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: _darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: _borderColor, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return _textMuted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return _accentBlue;
          return _darkCard;
        }),
      ),

      dividerTheme: const DividerThemeData(
        color: _borderColor,
        thickness: 1,
        space: 1,
      ),

      iconTheme: const IconThemeData(color: _textSecondary),

      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w700,
          ),
          displayMedium: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w700,
          ),
          headlineLarge: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w600,
          ),
          headlineMedium: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w600,
          ),
          headlineSmall: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w600,
          ),
          titleLarge: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w600,
          ),
          titleMedium: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w500,
          ),
          titleSmall: TextStyle(
            color: _textSecondary,
            fontWeight: FontWeight.w500,
          ),
          bodyLarge: TextStyle(color: _textPrimary),
          bodyMedium: TextStyle(color: _textSecondary),
          bodySmall: TextStyle(color: _textMuted),
          labelLarge: TextStyle(
            color: _textPrimary,
            fontWeight: FontWeight.w600,
          ),
          labelMedium: TextStyle(color: _textSecondary),
          labelSmall: TextStyle(color: _textMuted),
        ),
      ),
    );
  }

  // ==========================================
  // THÈME CLAIR (variante light)
  // ==========================================
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      colorScheme: const ColorScheme.light(
        primary: Color(0xFF4361EE),
        onPrimary: Colors.white,
        primaryContainer: Color(0xFFEEF2FF),
        onPrimaryContainer: Color(0xFF1E3A8A),

        secondary: Color(0xFF5B8DEF),
        onSecondary: Colors.white,
        secondaryContainer: Color(0xFFF0F9FF),
        onSecondaryContainer: Color(0xFF1E40AF),

        tertiary: Color(0xFFFBBF24),
        onTertiary: Color(0xFF451A03),

        surface: Color(0xFFF8FAFC),
        onSurface: Color(0xFF0F172A),

        error: Color(0xFFEF4444),
        onError: Colors.white,

        outline: Color(0xFFE2E8F0),
        outlineVariant: Color(0xFFF1F5F9),
      ),

      scaffoldBackgroundColor: const Color(0xFFFFFFFF),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF0F172A),
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Color(0xFF64748B)),
        titleTextStyle: TextStyle(
          color: Color(0xFF0F172A),
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF4361EE), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4361EE),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF4361EE),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),

      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      iconTheme: const IconThemeData(color: Color(0xFF64748B)),

      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF0F172A)),
          bodyMedium: TextStyle(color: Color(0xFF475569)),
          bodySmall: TextStyle(color: Color(0xFF94A3B8)),
        ),
      ),
    );
  }

  // ==========================================
  // HELPERS — Gradients réutilisables
  // ==========================================

  /// Gradient bleu principal (bouton connect, fond power button)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4361EE), Color(0xFF5B8DEF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Gradient sombre pour les cards stats
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A2235), Color(0xFF111827)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  /// Couleur du badge Premium
  static const Color premiumColor = _premiumGold;

  /// Couleur "connecté"
  static const Color connectedColor = _successGreen;

  /// Couleur "déconnecté / erreur"
  static const Color disconnectedColor = _errorRed;
}
