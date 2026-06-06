import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color background = Color(0xFF090D16);
  static const Color surface = Color(0xFF111827);
  static const Color surfaceLight = Color(0xFF1F2937);
  
  static const Color primary = Color(0xFF10B981);       // Emerald Green
  static const Color primaryLight = Color(0xFF34D399);  // Light Emerald
  static const Color secondary = Color(0xFF06B6D4);     // Cyan
  
  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Text Colors
  static const Color textPrimary = Color(0xFFF9FAFB);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);
  
  // Categories Colors
  static const Color catSalary = Color(0xFF10B981);      // Emerald
  static const Color catFreelance = Color(0xFF8B5CF6);   // Violet
  static const Color catInvestment = Color(0xFFF59E0B);  // Amber
  static const Color catSideHustle = Color(0xFFEC4899);  // Pink
  static const Color catOther = Color(0xFF6B7280);       // Gray

  // Gradient definitions
  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient cardGradient = LinearGradient(
    colors: [Color(0xFF111827), Color(0xFF1F2937)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient balanceCardGradient = LinearGradient(
    colors: [Color(0xFF065F46), Color(0xFF064E3B), Color(0xFF022C22)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const Gradient accentGradient = LinearGradient(
    colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Helper to get category color
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'salary':
        return catSalary;
      case 'freelance':
        return catFreelance;
      case 'investment':
        return catInvestment;
      case 'side hustle':
      case 'sidehustle':
        return catSideHustle;
      default:
        return catOther;
    }
  }

  // Helper to get category icon
  static IconData getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'salary':
        return Icons.work_outline_rounded;
      case 'freelance':
        return Icons.computer_rounded;
      case 'investment':
        return Icons.trending_up_rounded;
      case 'side hustle':
      case 'sidehustle':
        return Icons.monetization_on_outlined;
      default:
        return Icons.category_outlined;
    }
  }
}
