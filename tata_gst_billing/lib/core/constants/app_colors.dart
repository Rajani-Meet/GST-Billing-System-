import 'package:flutter/material.dart';

class AppColors {
  // Light Theme
  static const Color primary = Color(0xFF1A237E);     // Deep Indigo
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFE8EAF6);
  static const Color secondary = Color(0xFFFFB300);   // Amber
  static const Color onSecondary = Color(0xFF000000);
  static const Color background = Color(0xFFF5F5F5);  // Off-white
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);

  // Dark Theme
  static const Color darkPrimary = Color(0xFF7986CB);   // Lighter indigo
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkPrimaryContainer = Color(0xFF1A237E);

  // GST Slab Color Coding
  static const Color gst5 = Color(0xFF43A047);   // Green
  static const Color gst12 = Color(0xFF1976D2);  // Blue
  static const Color gst18 = Color(0xFFFB8C00);  // Orange
  static const Color gst28 = Color(0xFFE53935);  // Red
  
  static Color getGstColor(double rate) {
    if (rate == 5.0) return gst5;
    if (rate == 12.0) return gst12;
    if (rate == 18.0) return gst18;
    if (rate == 28.0) return gst28;
    return primary;
  }
}
