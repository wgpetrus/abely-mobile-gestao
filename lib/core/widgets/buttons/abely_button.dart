import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Botão customizado do Abely
/// 
/// Botão com variações de estilo (primary, outline)
/// Suporta ícone opcional
/// 
/// Exemplo:
/// ```dart
/// AbelyButton.primary(
///   texto: 'Entrar',
///   onTap: fazerLogin,
///   icone: Icons.arrow_forward,
/// )
/// 
/// AbelyButton.outline(
///   texto: 'Entrar com Google',
///   onTap: loginGoogle,
///   icone: Image.asset('assets/google.png'),
/// )
/// ```
class AbelyButton extends StatelessWidget {
  /// Texto do botão
  final String texto;
  
  /// Callback ao tocar
  final VoidCallback? onTap;
  
  /// Ícone opcional (Widget para suportar Image ou Icon)
  final Widget? icone;
  
  /// Cor de fundo
  final Color backgroundColor;
  
  /// Cor do texto
  final Color textColor;
  
  /// Cor da borda (opcional)
  final Color? borderColor;

  const AbelyButton({
    super.key,
    required this.texto,
    required this.onTap,
    this.icone,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
  });

  /// Botão primário (verde água)
  factory AbelyButton.primary({
    required String texto,
    required VoidCallback? onTap,
    IconData? icone,
  }) {
    return AbelyButton(
      texto: texto,
      onTap: onTap,
      icone: icone != null ? Icon(icone, color: AppColors.neutralWhite) : null,
      backgroundColor: AppColors.primary,
      textColor: AppColors.neutralWhite,
    );
  }

  /// Botão outline (borda verde água)
  factory AbelyButton.outline({
    required String texto,
    required VoidCallback? onTap,
    Widget? icone,
  }) {
    return AbelyButton(
      texto: texto,
      onTap: onTap,
      icone: icone,
      backgroundColor: AppColors.neutralWhite,
      textColor: AppColors.primary,
      borderColor: AppColors.primary,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 1.5)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Texto à esquerda
            Text(
              texto,
              textAlign: TextAlign.left,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: textColor,
                    fontSize: 16,
                  ),
            ),
            
            // Ícone à direita (tanto Icon quanto Widget)
            if (icone != null)
              SizedBox(
                width: 20,
                height: 20,
                child: icone is Icon 
                    ? icone! 
                    : icone!,
              )
            else
              const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
