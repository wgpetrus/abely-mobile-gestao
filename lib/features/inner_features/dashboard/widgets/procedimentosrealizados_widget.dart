import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de procedimentos realizados com barras de progresso
///
/// Exibe lista de procedimentos com quantidade e barra proporcional
class ProcedimentosRealizados extends StatelessWidget {
  final List<Map<String, dynamic>> procedimentos;

  const ProcedimentosRealizados({
    super.key,
    required this.procedimentos,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Text(
            'Procedimentos realizados',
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
            children: procedimentos
                .map(
                  (procedimento) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.space16),
                    child: _ProcedimentoItem(
                      label: procedimento['label'] as String,
                      quantidade: procedimento['quantidade'] as int,
                      porcentagem: procedimento['porcentagem'] as int,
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

/// Item individual de procedimento com barra de progresso
class _ProcedimentoItem extends StatelessWidget {
  final String label;
  final int quantidade;
  final int porcentagem;

  const _ProcedimentoItem({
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
