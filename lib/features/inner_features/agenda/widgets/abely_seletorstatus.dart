import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Seletor de status para agendamentos
///
/// Exibe 4 opções em grid 2x2: Confirmado, Aguardando, Em atendimento, Cancelado
///
/// Exemplo:
/// ```dart
/// AbelySeletorStatus(
///   label: 'Status',
///   status_selecionado: 'Confirmado',
///   ao_selecionar: (status) => controller.atualizarStatus(status),
/// )
/// ```
class AbelySeletorStatus extends StatelessWidget {
  final String? label;
  final String? status_selecionado;
  final ValueChanged<String>? ao_selecionar;

  const AbelySeletorStatus({
    super.key,
    this.label,
    this.status_selecionado,
    this.ao_selecionar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.space8),
        ],

        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatusChip(
                    texto: 'Confirmado',
                    cor: AppColors.success,
                    is_selecionado: status_selecionado == 'Confirmado',
                    ao_pressionar: () => ao_selecionar?.call('Confirmado'),
                  ),
                ),
                const SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: _StatusChip(
                    texto: 'Aguardando',
                    cor: AppColors.warning,
                    is_selecionado: status_selecionado == 'Aguardando',
                    ao_pressionar: () => ao_selecionar?.call('Aguardando'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.space4),

            Row(
              children: [
                Expanded(
                  child: _StatusChip(
                    texto: 'Em atendimento',
                    cor: AppColors.info,
                    is_selecionado: status_selecionado == 'Em atendimento',
                    ao_pressionar: () => ao_selecionar?.call('Em atendimento'),
                  ),
                ),
                const SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: _StatusChip(
                    texto: 'Cancelado',
                    cor: AppColors.error,
                    is_selecionado: status_selecionado == 'Cancelado',
                    ao_pressionar: () => ao_selecionar?.call('Cancelado'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// Chip individual de status
///
/// Usado internamente pelo AbelySeletorStatus
class _StatusChip extends StatelessWidget {
  final String texto;
  final Color cor;
  final bool is_selecionado;
  final VoidCallback? ao_pressionar;

  const _StatusChip({
    required this.texto,
    required this.cor,
    required this.is_selecionado,
    this.ao_pressionar,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ao_pressionar,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space12,
          vertical: AppSpacing.space12,
        ),
        decoration: BoxDecoration(
          color: is_selecionado ? AppColors.purple10 : AppColors.neutral10,
          border: Border.all(
            color: is_selecionado ? AppColors.primary : AppColors.neutral10,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(AppRadius.none),
        ),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: cor, shape: BoxShape.circle),
            ),
            const SizedBox(width: AppSpacing.space8),
            Flexible(
              child: Text(
                texto,
                textAlign: TextAlign.left,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: is_selecionado
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
