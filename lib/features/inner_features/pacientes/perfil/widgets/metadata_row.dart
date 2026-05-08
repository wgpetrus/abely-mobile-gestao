import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Linha de metadados (Criado — Atualizado — Por)
class MetadataRow extends StatelessWidget {
  final String criado_em;
  final String atualizado_em;
  final String editado_por;

  const MetadataRow({
    super.key,
    required this.criado_em,
    required this.atualizado_em,
    required this.editado_por,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: AppSpacing.space12,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.space4,
        runSpacing: AppSpacing.space4,
        children: [
          Text(
            'Criado',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
          Text(
            criado_em,
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(width: AppSpacing.space8),
          Text(
            '—',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
          const SizedBox(width: AppSpacing.space8),
          Text(
            'Atualizado',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
          Text(
            atualizado_em,
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(width: AppSpacing.space8),
          Text(
            '—',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
          const SizedBox(width: AppSpacing.space8),
          Text(
            'Por',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
          Text(
            editado_por,
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}