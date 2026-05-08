import 'package:flutter/material.dart';

/// Espaçamentos padronizados do app
/// Grid base de 4px - escala 4, 8, 12, 16, 24, 32, 48, 64
/// Regra: toda dimensão, padding e gap deve ser múltiplo de 4px
class AppSpacing {
  // Escala base (múltiplos de 4px)
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;
}

/// Raios de borda padronizados do app
class AppRadius {
  static const double none = 0.0;
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
  static const double circular = 999.0;
}

/// Tamanhos padronizados de ícones
/// Regra de acessibilidade: ícones decorativos devem ter aria-hidden="true"
/// Botões só de ícone exigem aria-label verbo+substantivo
class AppIconSize {
  /// 16px - Ícones inline (dentro de texto, labels pequenos)
  static const double inline = 16.0;
  
  /// 20px - Ícones em inputs (prefixIcon, suffixIcon)
  static const double input = 20.0;
  
  /// 24px - Ícones em botões (padrão para ações)
  static const double button = 24.0;
  
  /// 32px - Ícones em headers (destaque, navegação principal)
  static const double header = 32.0;
}

/// Sistema de cores baseado no design system oficial
/// Purple como cor primária, Neutros para superfícies e textos, Semânticas para estados
class AppColors {
  // ========== PURPLE (Primário) - Ramp de 10 tons ==========
  static const Color purple10 = Color(0xFFF2EBFF);
  static const Color purple20 = Color(0xFFDCC9FF);
  static const Color purple30 = Color(0xFFB79BFF);
  static const Color purple40 = Color(0xFF8E63FF);
  static const Color purple50 = Color(0xFF6E2BFF); // Primário principal
  static const Color purple60 = Color(0xFF5A1FE0);
  static const Color purple70 = Color(0xFF4B14C7);
  static const Color purple80 = Color(0xFF380E96);
  static const Color purple90 = Color(0xFF260864);
  static const Color purple100 = Color(0xFF160338);

  // ========== NEUTROS - Ramp de 10 tons ==========
  static const Color neutral10 = Color(0xFFF4F4F7);
  static const Color neutral20 = Color(0xFFE6E6EC);
  static const Color neutral30 = Color(0xFFC9C9D2);
  static const Color neutral40 = Color(0xFFACACB8);
  static const Color neutral50 = Color(0xFF8E8E9B);
  static const Color neutral60 = Color(0xFF70707E);
  static const Color neutral70 = Color(0xFF565662);
  static const Color neutral80 = Color(0xFF3D3D47);
  static const Color neutral90 = Color(0xFF26262C);
  static const Color neutral100 = Color(0xFF0B0B0F);

  // ========== SEMÂNTICAS ==========
  static const Color error = Color(0xFFDA1E28);
  static const Color warning = Color(0xFFF1C21B);
  static const Color success = Color(0xFF24A148);
  static const Color info = Color(0xFF0F62FE);

  // ========== ATALHOS PARA USO COMUM ==========
  // Cor primária principal
  static const Color primary = purple50;
  
  // Superfícies
  static const Color white = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = neutral10;
  
  // Textos
  static const Color textPrimary = neutral100;
  static const Color textSecondary = neutral80;
  static const Color textTertiary = neutral60;
  static const Color textDisabled = neutral40;
}

/// Tema principal do app baseado no design system oficial
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'IBMPlexSans',
      
      // Cores principais
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.info,
        error: AppColors.error,
        surface: AppColors.surface,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onError: AppColors.white,
        onSurface: AppColors.textPrimary,
      ),
      
      scaffoldBackgroundColor: AppColors.background,
      
      // Tipografia baseada no design system
      // Display: 48/56 Bold - Headers de marca
      // H1: 32/40 Bold - Páginas e seções
      // H2: 24/32 Semibold - Subseções
      // H3: 18/26 Semibold - Cards e grupos
      // Body: 14/22 Regular - Conteúdo padrão
      // Caption: 12/18 Regular - Metadados e legendas
      textTheme: const TextTheme(
        // Display - Headers de marca
        displayLarge: TextStyle(
          fontSize: 48,
          height: 56 / 48,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        displayMedium: TextStyle(
          fontSize: 40,
          height: 48 / 40,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        displaySmall: TextStyle(
          fontSize: 36,
          height: 44 / 36,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        
        // H1 - Páginas e seções
        headlineLarge: TextStyle(
          fontSize: 32,
          height: 40 / 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        
        // H2 - Subseções
        headlineMedium: TextStyle(
          fontSize: 24,
          height: 32 / 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        
        // H3 - Cards e grupos
        headlineSmall: TextStyle(
          fontSize: 18,
          height: 26 / 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        
        // Títulos auxiliares
        titleLarge: TextStyle(
          fontSize: 16,
          height: 24 / 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 14,
          height: 20 / 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleSmall: TextStyle(
          fontSize: 12,
          height: 16 / 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        
        // Body - Conteúdo padrão
        bodyLarge: TextStyle(
          fontSize: 16,
          height: 24 / 16,
          fontWeight: FontWeight.normal,
          color: AppColors.textSecondary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 22 / 14,
          fontWeight: FontWeight.normal,
          color: AppColors.textSecondary,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          height: 18 / 12,
          fontWeight: FontWeight.normal,
          color: AppColors.textTertiary,
        ),
        
        // Caption - Metadados e legendas
        labelLarge: TextStyle(
          fontSize: 14,
          height: 20 / 14,
          fontWeight: FontWeight.normal,
          color: AppColors.textSecondary,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          height: 18 / 12,
          fontWeight: FontWeight.normal,
          color: AppColors.textTertiary,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          height: 14 / 10,
          fontWeight: FontWeight.normal,
          color: AppColors.textTertiary,
        ),
      ),
      
      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      
      // Cards
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      
      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.neutral30),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.neutral30),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.all(AppSpacing.space12),
      ),
      
      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space16,
            vertical: AppSpacing.space12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space16,
            vertical: AppSpacing.space12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space12,
            vertical: AppSpacing.space8,
          ),
        ),
      ),
    );
  }
}