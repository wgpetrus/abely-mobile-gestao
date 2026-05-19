import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de pacientes por convênio com barras de progresso
///
/// Exibe lista de convênios com quantidade de pacientes e barra proporcional
class PacientesPorConvenio extends StatelessWidget {
  final List<Map<String, dynamic>> convenios;

  const PacientesPorConvenio({
    super.key,
    required this.convenios,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Text(
            'Pacientes por convênio',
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
            children: convenios
                .map(
                  (convenio) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.space16),
                    child: _ConvenioItem(
                      label: convenio['label'] as String,
                      quantidade: convenio['quantidade'] as int,
                      porcentagem: convenio['porcentagem'] as int,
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

/// Item individual de convênio com barra de progresso
class _ConvenioItem extends StatelessWidget {
  final String label;
  final int quantidade;
  final int porcentagem;

  const _ConvenioItem({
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
