import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Card de métrica com indicador de variação
/// 
/// Usado exclusivamente no Dashboard
class MetricCard extends StatelessWidget {
  final String label;
  final String valor;
  final double variacao;
  final String comparacao;

  const MetricCard({
    super.key,
    required this.label,
    required this.valor,
    required this.variacao,
    required this.comparacao,
  });

  @override
  Widget build(BuildContext context) {
    final variacao_positiva = variacao >= 0;
    
    return Container(
      padding: const EdgeInsets.all(AppSpacing.space16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Get.textTheme.labelMedium?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.space12),
          Text(
            valor,
            style: Get.textTheme.displaySmall?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.space24),
          Row(
            children: [
              Icon(
                variacao_positiva
                    ? FluentIcons.arrow_up_24_filled
                    : FluentIcons.arrow_down_24_filled,
                color: variacao_positiva
                    ? AppColors.success
                    : AppColors.error,
                size: 12,
              ),
              const SizedBox(width: AppSpacing.space4),
              Text(
                '${variacao.abs()}%',
                style: Get.textTheme.labelMedium?.copyWith(
                  color: variacao_positiva
                      ? AppColors.success
                      : AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: AppSpacing.space4),
              Text(
                comparacao,
                style: Get.textTheme.labelMedium?.copyWith(
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
