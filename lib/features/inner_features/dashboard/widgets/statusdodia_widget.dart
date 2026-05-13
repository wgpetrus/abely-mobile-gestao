import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de status do dia com breakdown de atendimentos
///
/// Usado exclusivamente no Dashboard
class StatusDoDia extends StatelessWidget {
  final int total_atendimentos;
  final List<Map<String, dynamic>> status_list;

  const StatusDoDia({
    super.key,
    required this.total_atendimentos,
    required this.status_list,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Status do dia',
                style: Get.textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.space4),
              Text(
                '$total_atendimentos atendimentos',
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),

        Divider(height: 1, thickness: 1, color: AppColors.neutral20),

        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            children: status_list
                .map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.space16),
                    child: _StatusItem(
                      label: status['label'] as String,
                      quantidade: status['quantidade'] as int,
                      porcentagem: status['porcentagem'] as int,
                      cor: status['cor'] as Color,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

/// Item individual de status com barra de progresso
class _StatusItem extends StatelessWidget {
  final String label;
  final int quantidade;
  final int porcentagem;
  final Color cor;

  const _StatusItem({
    required this.label,
    required this.quantidade,
    required this.porcentagem,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: [
                Text(
                  '$quantidade',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.space8),
                Text(
                  '•',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.space8),
                Text(
                  '$porcentagem%',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.space8),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.none),
          child: LinearProgressIndicator(
            value: porcentagem / 100,
            backgroundColor: AppColors.neutral20,
            valueColor: AlwaysStoppedAnimation<Color>(cor),
            minHeight: 5,
          ),
        ),
      ],
    );
  }
}
