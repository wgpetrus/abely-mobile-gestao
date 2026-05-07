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
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 4,
        runSpacing: 4,
        children: [
          Text(
            'Criado',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralMuted,
                ),
          ),
          Text(
            criado_em,
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralLoud,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            '—',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralMuted,
                ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Atualizado',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralMuted,
                ),
          ),
          Text(
            atualizado_em,
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralLoud,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            '—',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralMuted,
                ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Por',
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralMuted,
                ),
          ),
          Text(
            editado_por,
            style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.neutralLoud,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}