import 'package:flutter/material.dart';

class AppColors {
  // Orangish Pink palette for modern, warm vibe
  static const Color primary = Color(0xFFFF725E); // Orangish pink
  static const Color primaryVariant = Color(0xFFFF5C4D); // Darker variant
  static const Color onPrimary = Color(0xFFFFFFFF); // White text on primary

  // Secondary: Deeper orange for accents
  static const Color secondary = Color(0xFFFF8A65); // Orange
  static const Color secondaryVariant = Color(0xFFFF6D00); // Dark orange
  static const Color onSecondary = Color(0xFFFFFFFF); // White

  // Background and surfaces
  static const Color background = Color(0xFFFFF8E1); // Light cream-orange
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color onSurface = Color(0xFF212121); // Dark gray text

  // Error and success
  static const Color error = Color(0xFFE57373); // Soft red-pink
  static const Color success = Color(0xFF81C784); // Green

  // Neutral
  static const Color greyLight = Color(0xFFF5F5F5);
  static const Color greyMedium = Color(0xFF9E9E9E);
  static const Color greyDark = Color(0xFF616161);

  // Gradient for background
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFE0E6), // Light pink
      Color(0xFFFFCCBC), // Light orange
      Color(0xFFFFAB91), // Softer orange
    ],
  );

  // Shadow
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black12,
      blurRadius: 10,
      offset: Offset(0, 4),
    ),
  ];
}