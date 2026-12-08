import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color tealPrimary = Color(0xFF089182);
  static const Color iceTint = Color(0xFFE6F6FA);
  static const Color deepNavy = Color(0xFF0F2530);
  static const Color alertCoral = Color(0xFFE5484D);

  // Clean light surfaces & black/grey typography
  static const Color textBlack = Color(0xFF111111);
  static const Color textBody = Color(0xFF374151);
  static const Color textGrey = Color(0xFF6B7280);
  static const Color textMutedGrey = Color(0xFF9CA3AF);
  static const Color borderGrey = Color(0xFFE5E7EB);

  // Dark surfaces derived calmly from #0F2530
  static const Color darkBg = Color(0xFF0A1921);
  static const Color darkSurface = Color(0xFF132C38);
  static const Color darkUnreadTint = Color(0xFF163A46);
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
}

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.tealPrimary,
      brightness: Brightness.light,
      primary: AppColors.tealPrimary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.iceTint,
      onPrimaryContainer: AppColors.textBlack,
      surface: Colors.white,
      onSurface: AppColors.textBlack,
      error: AppColors.alertCoral,
    );

    return _buildTheme(
      scheme: scheme,
      scaffoldBg: Colors.white,
      appBarFg: AppColors.textBlack,
      cardColor: Colors.white,
      cardBorderColor: AppColors.borderGrey,
      snackBarBg: AppColors.textBlack,
      snackBarActionColor: const Color(0xFF5EEAD4),
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.tealPrimary,
      brightness: Brightness.dark,
      primary: const Color(0xFF2DD4BF),
      onPrimary: AppColors.deepNavy,
      primaryContainer: AppColors.darkUnreadTint,
      onPrimaryContainer: AppColors.iceTint,
      surface: AppColors.darkBg,
      onSurface: const Color(0xFFF1F5F9),
      error: AppColors.alertCoral,
    );

    return _buildTheme(
      scheme: scheme,
      scaffoldBg: AppColors.darkBg,
      appBarFg: const Color(0xFFF1F5F9),
      cardColor: AppColors.darkSurface,
      cardBorderColor: Colors.white.withValues(alpha: 0.08),
      snackBarBg: AppColors.darkSurface,
      snackBarActionColor: const Color(0xFF2DD4BF),
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme scheme,
    required Color scaffoldBg,
    required Color appBarFg,
    required Color? cardColor,
    required Color cardBorderColor,
    required Color snackBarBg,
    required Color snackBarActionColor,
  }) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
    );
    final anekTextTheme = GoogleFonts.anekBanglaTextTheme(baseTheme.textTheme);

    return baseTheme.copyWith(
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: anekTextTheme,
      primaryTextTheme:
          GoogleFonts.anekBanglaTextTheme(baseTheme.primaryTextTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: appBarFg,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.anekBangla(
          color: appBarFg,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: cardBorderColor),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: snackBarBg,
        contentTextStyle: GoogleFonts.anekBangla(color: Colors.white),
        actionTextColor: snackBarActionColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
