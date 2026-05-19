import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de distribuição etária com barras de progresso
///
/// Exibe lista de faixas etárias com quantidade e barra proporcional
class DistribuicaoEtaria extends StatelessWidget {
  final List<Map<String, dynamic>> faixas_etarias;

  const DistribuicaoEtaria({
    super.key,
    required this.faixas_etarias,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Text(
            'Distribuição etária',
            style: Get.textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        Divider(height: 1, thickness: 1, color: AppColors.neutral20),

        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            children: faixas_etarias
                .map(
                  (faixa) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.space16),
                    child: _FaixaEtariaItem(
                      label: faixa['label'] as String,
                      quantidade: faixa['quantidade'] as int,
                      porcentagem: faixa['porcentagem'] as int,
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

/// Item individual de faixa etária com barra de progresso
class _FaixaEtariaItem extends StatelessWidget {
  final String label;
  final int quantidade;
  final int porcentagem;

  const _FaixaEtariaItem({
    required this.label,
    required this.quantidade,
    required this.porcentagem,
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
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              '$quantidade',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.space8),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.none),
          child: LinearProgressIndicator(
            value: porcentagem / 100,
            backgroundColor: AppColors.neutral20,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 5,
          ),
        ),
      ],
    );
  }
}
