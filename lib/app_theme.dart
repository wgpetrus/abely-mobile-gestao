import 'package:flutter/material.dart';

/// Espaçamentos padronizados (escala 12/6/3).
class AppSpacing {
  static const double xs = 3.0;
  static const double sm = 6.0;
  static const double md = 12.0;
  static const double lg = 24.0;
  static const double xl = 36.0;
  static const double xxl = 48.0;
}

/// Border radius padronizados.
class AppRadius {
  static const double small = 4.0;
  static const double medium = 8.0;
  static const double large = 16.0;
  static const double circular = 999.0;
}

/// Paleta de cores do Figma.
class AppColors {
  // ========== PRIMARY (Roxo) ==========
  static const Color primary50 = Color(0xFFF3E5FF);
  static const Color primary100 = Color(0xFFDDB3FF);
  static const Color primary200 = Color(0xFFC780FF);
  static const Color primary300 = Color(0xFFB14DFF);
  static const Color primary = Color(0xFF9B1AFF);
  static const Color primary400 = Color(0xFF7900EB); // 500 - MAIN
  static const Color primary600 = Color(0xFF6B00D1);
  static const Color primary700 = Color(0xFF5A00B0);
  static const Color primary800 = Color(0xFF49008F);
  static const Color primary900 = Color(0xFF2E0059);

  // ========== INFO (Azul) ==========
  static const Color secondary50 = Color(0xFFE6F0F2);
  static const Color secondary100 = Color(0xFFB3D4DB);
  static const Color secondary200 = Color(0xFF80B8C4);
  static const Color secondary300 = Color(0xFF4D9CAD);
  static const Color secondary400 = Color(0xFF1A8096);
  static const Color secondary = Color(0xFF086375); // 500 - MAIN
  static const Color secondary600 = Color(0xFF064F5E);
  static const Color secondary700 = Color(0xFF053B46);
  static const Color secondary800 = Color(0xFF03272F);
  static const Color secondary900 = Color(0xFF021317);

  // ========== ERROR (Vermelho) ==========
  static const Color error50 = Color(0xFFFDE6E7);
  static const Color error100 = Color(0xFFF9B3B4);
  static const Color error200 = Color(0xFFF58082);
  static const Color error300 = Color(0xFFF14D4F);
  static const Color error400 = Color(0xFFED0C0F);
  static const Color error = Color(0xFFED0C0F); // 500 - MAIN
  static const Color error600 = Color(0xFFBE0A0C);
  static const Color error700 = Color(0xFF8E0709);
  static const Color error800 = Color(0xFF5F0506);
  static const Color error900 = Color(0xFF2F0203);

  // ========== WARNING (Amarelo) ==========
  static const Color warning50 = Color(0xFFFFF5E6);
  static const Color warning100 = Color(0xFFFEE3B3);
  static const Color warning200 = Color(0xFFFED180);
  static const Color warning300 = Color(0xFFFDBF4D);
  static const Color warning400 = Color(0xFFFDB022);
  static const Color warning = Color(0xFFFDB022); // 500 - MAIN
  static const Color warning600 = Color(0xFFCA8D1B);
  static const Color warning700 = Color(0xFF986A14);
  static const Color warning800 = Color(0xFF65470E);
  static const Color warning900 = Color(0xFF332307);

  // ========== SUCCESS (Verde) ==========
  static const Color success50 = Color(0xFFE9F9F1);
  static const Color success100 = Color(0xFFBFEFD6);
  static const Color success200 = Color(0xFF95E5BB);
  static const Color success300 = Color(0xFF6BDBA0);
  static const Color success400 = Color(0xFF32D583);
  static const Color success = Color(0xFF32D583); // 500 - MAIN
  static const Color success600 = Color(0xFF28AA69);
  static const Color success700 = Color(0xFF1E804F);
  static const Color success800 = Color(0xFF145535);
  static const Color success900 = Color(0xFF0A2B1A);

  // ========== NEUTRAL/TEXT ==========
  static const Color neutralWhite = Color(0xFFFFFFFF);
  static const Color neutralLoud = Color(0xFF0D0D0D); // texto principal
  static const Color neutralNormal = Color(0xFF4A4A4A); // texto secundário
  static const Color neutralMuted = Color(0xFF717171); // texto terciário
  static const Color neutralSubdued = Color(0xFFA0A0A0); // texto desabilitado
  static const Color neutralDisabled = Color(0xFFD4D4D4); // texto muito desabilitado
  static const Color neutralInputBackground = Color(0xFFF5F5F5); // fundo de inputs

  // ========== BACKGROUND ==========
  static const Color background = Color(0xFFEEF7F5); // fundo padrão claro
  static const Color surface = Color(0xFFFFFFFF); // superfícies (cards, etc)
  
  // ========== PURPLE (Botões e links) ==========
  static const Color purple = Color(0xFF6B46C1); // roxo principal
  static const Color purpleLight = Color(0xFF9F7AEA); // roxo claro para links
}

/// Tema claro do aplicativo.
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'IBMPlexSans',
      
      // Cores principais
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        error: AppColors.error,
        surface: AppColors.surface,
        onPrimary: AppColors.neutralWhite,
        onSecondary: AppColors.neutralWhite,
        onError: AppColors.neutralWhite,
        onSurface: AppColors.neutralLoud,
      ),
      
      scaffoldBackgroundColor: AppColors.background,
      
      // Tipografia
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.neutralLoud,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.neutralLoud,
        ),
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.neutralLoud,
        ),
        headlineLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.neutralLoud,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.neutralLoud,
        ),
        headlineSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.neutralLoud,
        ),
        titleLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.neutralLoud,
        ),
        titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.neutralLoud,
        ),
        titleSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.neutralLoud,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: AppColors.neutralNormal,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.neutralNormal,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: AppColors.neutralMuted,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.neutralLoud,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.neutralNormal,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppColors.neutralMuted,
        ),
      ),
      
      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.neutralLoud,
        elevation: 0,
        centerTitle: true,
      ),
      
      // Cards
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large),
        ),
      ),
      
      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: const BorderSide(color: AppColors.neutralDisabled),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: const BorderSide(color: AppColors.neutralDisabled),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.all(AppSpacing.md),
      ),
      
      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.neutralWhite,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
        ),
      ),
    );
  }
}