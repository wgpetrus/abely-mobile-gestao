import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Botão de ação com ícone e texto
/// 
/// Exemplo:
/// ```dart
/// AbelyActionButton(
///   icone: FluentIcons.call_24_regular,
///   texto: 'Ligar',
///   onTap: fazerLigacao,
/// )
/// ```
class AbelyActionButton extends StatelessWidget {
  final IconData icone;
  final String texto;
  final VoidCallback? onTap;
  final Color cor_fundo;
  final Color cor_icone;
  final Color cor_texto;

  const AbelyActionButton({
    super.key,
    required this.icone,
    required this.texto,
    this.onTap,
    this.cor_fundo = AppColors.purple10,
    this.cor_icone = AppColors.primary,
    this.cor_texto = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space12,
          vertical: AppSpacing.space8,
        ),
        decoration: BoxDecoration(
          color: cor_fundo,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icone,
              color: cor_icone,
              size: AppIconSize.input,
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              texto,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: cor_texto,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
