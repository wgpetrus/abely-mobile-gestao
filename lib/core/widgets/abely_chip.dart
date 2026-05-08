import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Chip para exibir tags ou convênios
/// 
/// Exemplo:
/// ```dart
/// AbelyChip(
///   texto: 'Unimed',
///   cor_fundo: AppColors.purple10,
///   cor_texto: AppColors.primary,
/// )
/// ```
class AbelyChip extends StatelessWidget {
  final String texto;
  final Color cor_fundo;
  final Color cor_texto;

  const AbelyChip({
    super.key,
    required this.texto,
    this.cor_fundo = AppColors.neutral10,
    this.cor_texto = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      decoration: BoxDecoration(
        color: cor_fundo,
        borderRadius: BorderRadius.circular(AppRadius.circular),
      ),
      child: Text(
        texto,
        style: Get.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w500,
          color: cor_texto,
        ),
      ),
    );
  }
}
