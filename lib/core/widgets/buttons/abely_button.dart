import 'package:flutter/material.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Botão customizado do Abely com variações de estilo
class AbelyButton extends StatelessWidget {
  final String texto;
  final VoidCallback? onTap;
  final Widget? icone;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final bool alinhar_texto_esquerda;

  const AbelyButton({
    super.key,
    required this.texto,
    required this.onTap,
    this.icone,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
    this.alinhar_texto_esquerda = false,
  });

  factory AbelyButton.primary({
    required String texto,
    required VoidCallback? onTap,
    IconData? icone,
    bool alinhar_texto_esquerda = false,
    Color? cor_fundo,
  }) {
    return AbelyButton(
      texto: texto,
      onTap: onTap,
      icone: icone != null
          ? Icon(icone, color: AppColors.white, size: AppIconSize.input)
          : null,
      backgroundColor: cor_fundo ?? AppColors.primary,
      textColor: AppColors.white,
      alinhar_texto_esquerda: alinhar_texto_esquerda,
    );
  }

  factory AbelyButton.outline({
    required String texto,
    required VoidCallback? onTap,
    Widget? icone,
    bool alinhar_texto_esquerda = false,
  }) {
    return AbelyButton(
      texto: texto,
      onTap: onTap,
      icone: icone,
      backgroundColor: AppColors.white,
      textColor: AppColors.primary,
      borderColor: AppColors.primary,
      alinhar_texto_esquerda: alinhar_texto_esquerda,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.space16,
          horizontal: AppSpacing.space16,
        ),
        decoration: BoxDecoration(
          color: isDisabled ? AppColors.neutral30 : backgroundColor,
          border: borderColor != null
              ? Border.all(
                  color: isDisabled ? AppColors.neutral40 : borderColor!,
                  width: 1.5,
                )
              : null,
        ),
        child: Row(
          mainAxisAlignment: alinhar_texto_esquerda 
              ? MainAxisAlignment.spaceBetween 
              : MainAxisAlignment.spaceBetween,
          children: [
            Text(
              texto,
              textAlign: TextAlign.left,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: isDisabled ? AppColors.textDisabled : textColor,
              ),
            ),

            if (icone != null)
              SizedBox(
                width: AppIconSize.input,
                height: AppIconSize.input,
                child: icone is Icon
                    ? Icon(
                        (icone as Icon).icon,
                        color: isDisabled
                            ? AppColors.textDisabled
                            : (icone as Icon).color,
                        size: AppIconSize.input,
                      )
                    : icone!,
              )
            else if (!alinhar_texto_esquerda)
              const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
