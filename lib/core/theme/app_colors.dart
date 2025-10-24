import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2196F3);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFBBDEFB);
  static const Color onPrimaryContainer = Color(0xFF0D47A1);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF03DAC6);
  static const Color onSecondary = Color(0xFF000000);
  static const Color secondaryContainer = Color(0xFFB2DFDB);
  static const Color onSecondaryContainer = Color(0xFF004D40);
  
  // Tertiary Colors
  static const Color tertiary = Color(0xFFFF9800);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFFFE0B2);
  static const Color onTertiaryContainer = Color(0xFFE65100);
  
  // Error Colors
  static const Color error = Color(0xFFB00020);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);
  
  // Success Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFC8E6C9);
  static const Color onSuccessContainer = Color(0xFF1B5E20);
  
  // Warning Colors
  static const Color warning = Color(0xFFFF9800);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFFE0B2);
  static const Color onWarningContainer = Color(0xFFE65100);
  
  // Info Colors
  static const Color info = Color(0xFF2196F3);
  static const Color onInfo = Color(0xFFFFFFFF);
  static const Color infoContainer = Color(0xFFBBDEFB);
  static const Color onInfoContainer = Color(0xFF0D47A1);
  
  // Surface Colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color surfaceVariant = Color(0xFFF3F3F3);
  static const Color onSurfaceVariant = Color(0xFF49454F);
  static const Color surfaceContainer = Color(0xFFF8F9FA);
  static const Color onSurfaceContainer = Color(0xFF1C1B1F);
  
  // Background Colors
  static const Color background = Color(0xFFFFFBFE);
  static const Color onBackground = Color(0xFF1C1B1F);
  
  // Outline Colors
  static const Color outline = Color(0xFF79747E);
  static const Color outlineVariant = Color(0xFFCAC4D0);
  
  // Shadow Colors
  static const Color shadow = Color(0xFF000000);
  static const Color scrim = Color(0xFF000000);
  
  // Inverse Colors
  static const Color inverseSurface = Color(0xFF313033);
  static const Color onInverseSurface = Color(0xFFF4EFF4);
  static const Color inversePrimary = Color(0xFF90CAF9);
  
  // Surface Tint
  static const Color surfaceTint = Color(0xFF2196F3);
  
  // Custom Business Colors
  static const Color profit = Color(0xFF4CAF50);
  static const Color loss = Color(0xFFF44336);
  static const Color neutral = Color(0xFF9E9E9E);
  
  // Status Colors
  static const Color active = Color(0xFF4CAF50);
  static const Color inactive = Color(0xFF9E9E9E);
  static const Color pending = Color(0xFFFF9800);
  static const Color cancelled = Color(0xFFF44336);
  
  // Priority Colors
  static const Color high = Color(0xFFF44336);
  static const Color medium = Color(0xFFFF9800);
  static const Color low = Color(0xFF4CAF50);
  
  // Category Colors
  static const Color electronics = Color(0xFF2196F3);
  static const Color clothing = Color(0xFFE91E63);
  static const Color food = Color(0xFF4CAF50);
  static const Color books = Color(0xFF9C27B0);
  static const Color home = Color(0xFFFF9800);
  static const Color sports = Color(0xFF00BCD4);
  static const Color beauty = Color(0xFFE91E63);
  static const Color automotive = Color(0xFF607D8B);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF1976D2)],
  );
  
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [success, Color(0xFF388E3C)],
  );
  
  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [warning, Color(0xFFF57C00)],
  );
  
  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [error, Color(0xFFD32F2F)],
  );
  
  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFF90CAF9);
  static const Color darkOnPrimary = Color(0xFF0D47A1);
  static const Color darkPrimaryContainer = Color(0xFF1565C0);
  static const Color darkOnPrimaryContainer = Color(0xFFE3F2FD);
  
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkOnSurface = Color(0xFFE1E1E1);
  static const Color darkSurfaceVariant = Color(0xFF2C2C2C);
  static const Color darkOnSurfaceVariant = Color(0xFFCAC4D0);
  
  static const Color darkBackground = Color(0xFF0F0F0F);
  static const Color darkOnBackground = Color(0xFFE1E1E1);
  
  static const Color darkOutline = Color(0xFF938F99);
  static const Color darkOutlineVariant = Color(0xFF49454F);
}