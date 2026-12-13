import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color background = Color(0xFFFCFDFE);

  static const Color primary = Color(0xFF132653);
  static const Color primaryLight = Color(0xFF253C70);

  static const Color textPrimary = Color(0xFF132653);
  static const Color textSecondary = Color(0xFF344966);

  static const Color loader = Color(0xFFB9C0C9);
  static const Color pattern = Color(0xFFE8ECF1);

  static const Color accent = Color(0xFF3B6FE0);
  static const Color secondary = Color(0xFF6C63FF);
  static const Color highlight = Color(0xFF00D4FF);
  static const Color pink = Color(0xFFFF6BCB);

  static const Color backgroundSoft = Color(0xFFF1F5FF);
  static const Color surface = Colors.white;
  static const Color heroGradientStart = Color(0xFFE3ECFF);
  static const Color heroGradientEnd = Color(0xFFCBDAFF);

  static const Color textOnPrimary = Colors.white;
  static const Color textHint = Color(0xFF9AA7C2);

  static const Color border = Color(0xFFD9E3FA);
  static const Color divider = Color(0xFFE6ECF8);

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = accent;

  static const Color accentSoft = Color(0xFFE6EEFF);
  static const Color secondarySoft = Color(0xFFEBE9FF);
  static const Color highlightSoft = Color(0xFFD9F7FF);
  static const Color pinkSoft = Color(0xFFFFE6F6);
  static const Color successSoft = Color(0xFFDCFCE7);
  static const Color warningSoft = Color(0xFFFEF3C7);
  static const Color errorSoft = Color(0xFFFEE2E2);

  static const Color glass = Color.fromRGBO(255, 255, 255, 0.72);
  static const Color glassBorder = Color.fromRGBO(255, 255, 255, 0.60);
  static const Color cardShadow = Color.fromRGBO(19, 38, 83, 0.08);
  static const Color onPrimaryMuted = Color.fromRGBO(255, 255, 255, 0.70);
  static const Color onPrimaryFaint = Color.fromRGBO(255, 255, 255, 0.14);
  static const Color navInactive = textHint;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, accent],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, accent],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight, accent],
  );

  static const LinearGradient pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundSoft, background],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [heroGradientStart, heroGradientEnd],
  );

  static const Color orbPurple = Color.fromRGBO(108, 99, 255, 0.30);
  static const Color orbCyan = Color.fromRGBO(0, 212, 255, 0.20);
  static const Color orbPink = Color.fromRGBO(255, 107, 203, 0.16);
  static const Color glowPurple = Color.fromRGBO(108, 99, 255, 0.35);
  static const Color glowPurpleFade = Color.fromRGBO(108, 99, 255, 0.0);

  static const Color shadowSoft = Color.fromRGBO(9, 48, 113, 0.18);
  static const Color shadowStrong = Color.fromRGBO(9, 48, 113, 0.30);
  static const Color heroOverlayStart = Color.fromRGBO(9, 48, 113, 0.0);
  static const Color heroOverlayEnd = Color.fromRGBO(9, 48, 113, 0.25);
}
