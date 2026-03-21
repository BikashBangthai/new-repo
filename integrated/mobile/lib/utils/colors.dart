import 'package:flutter/material.dart';

class AppColors {
  // Background Gradient (Dark Blue → Purple)
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF020A2A), // Deep blue
      Color(0xFF06134A), // Purple shade
      Color(0xFF000000), // Near black bottom
    ],
  );

  // Feature Section Gradient
  static const LinearGradient featureContainerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF2A2D55),
      Color(0xFF1C1F3F),
    ],
  );

  // Feature Card Gradient
  static const LinearGradient featureCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF3A3F7C),
      Color(0xFF2A2E5E),
    ],
  );

  // Fingerprint Button Gradient
  static const LinearGradient loginButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF3F446E),
      Color(0xFF2B2F54),
    ],
  );

  // QR Button Gradient
  static const RadialGradient qrGradient = RadialGradient(
    colors: [
      Color(0xFF3E4AB8),
      Color(0xFF1C1F3F),
    ],
  );

  // Colors
  static const Color white = Colors.white;
  static const Color softWhite = Color(0xFFDDDDDD);
  static const Color lightGrey = Color(0xFFAAAAAA);

  static const Color neonBorder = Color(0xFF8E8DFF);
  static const Color glowBlue = Color(0xFF5C6BC0);
}