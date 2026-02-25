import 'package:flutter/material.dart';
import 'package:vpn_app/vpn_app.dart';

class MyDimentions {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600 && width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }
}

// Fonction utilitaire pour créer un DateTime pour une heure donnée
DateTime createTimeSlot(int hour, int minute) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day, hour, minute);
}

String formatAmount(double? value, {String currency = "FCFA"}) {
  if (value == null) {
    return "N/A $currency";
  }
  final formatter = NumberFormat("#,##0", "fr_FR");
  return "${formatter.format(value)} $currency";
}

String formatNumber(int? value, {String currency = "FCFA"}) {
  if (value == null) {
    return "N/A ";
  }
  final formatter = NumberFormat("#,##0", "fr_FR");
  return formatter.format(value);
}

class VpnColors {
  static const bg = Color(0xFF0A0E1A);
  static const surface = Color(0xFF111827);
  static const card = Color(0xFF1A2235);
  static const cardBorder = Color(0xFF1E2D45);
  static const accent = Color(0xFF4361EE);
  static const accentLight = Color(0xFF5B8DEF);
  static const gold = Color(0xFFFBBF24);
  static const green = Color(0xFF22C55E);
  static const red = Color(0xFFEF4444);
  static const textPrimary = Color(0xFFF1F5F9);
  static const textSub = Color(0xFF94A3B8);
  static const textMuted = Color(0xFF475569);

  static const cardBorder2 = Color(0xFF253352);

  static const blueGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
