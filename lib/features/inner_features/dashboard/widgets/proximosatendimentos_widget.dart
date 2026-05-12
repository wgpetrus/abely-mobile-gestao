import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';

/// Widget de próximos atendimentos
/// 
/// Usado exclusivamente no Dashboard
class ProximosAtendimentos extends StatelessWidget {
  final List<Map<String, dynamic>> atendimentos;
  final int hoje;
  final int total;
  final VoidCallback? ao_ver_agenda;

  const ProximosAtendimentos({
    super.key,
    required this.atendimentos,
    required this.hoje,
    required this.total,
    this.ao_ver_agenda,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Próximos atendimentos',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.headlineSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      'Hoje · $hoje de $total',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.space12),
              GestureDetector(
                onTap: ao_ver_agenda,
                child: Row(
                  children: [
                    Text(
                      'Ver agenda',
                      style: Get.textTheme.labelLarge?.copyWith(
                        color: AppColors.info,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space4),
                    Icon(
                      FluentIcons.arrow_right_24_regular,
                      color: AppColors.info,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        Divider(
          height: 1,
          thickness: 1,
          color: AppColors.neutral20,
        ),
        
        ...atendimentos.asMap().entries.map((entry) {
          final index = entry.key;
          final atendimento = entry.value;
          final mostrar_divisor = index < atendimentos.length - 1;
          
          return Column(
            children: [
              _AtendimentoItem(
                horario: atendimento['horario'] as String,
                paciente_nome: atendimento['paciente_nome'] as String,
                profissional: atendimento['profissional'] as String,
                tipo: atendimento['tipo'] as String,
                status: atendimento['status'] as String,
              ),
              if (mostrar_divisor)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.neutral20,
                ),
            ],
          );
        }).toList(),
      ],
    );
  }
}

class _AtendimentoItem extends StatelessWidget {
  final String horario;
  final String paciente_nome;
  final String profissional;
  final String tipo;
  final String status;

  const _AtendimentoItem({
    required this.horario,
    required this.paciente_nome,
    required this.profissional,
    required this.tipo,
    required this.status,
  });

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'confirmado':
        return AppColors.success;
      case 'em atendimento':
        return AppColors.info;
      case 'aguardando':
        return AppColors.warning;
      case 'cancelado':
        return AppColors.error;
      default:
        return AppColors.textTertiary;
    }
  }

  Color _getStatusBackgroundColor() {
    switch (status.toLowerCase()) {
      case 'confirmado':
        return AppColors.success.withOpacity(0.1);
      case 'em atendimento':
        return AppColors.info.withOpacity(0.1);
      case 'aguardando':
        return AppColors.warning.withOpacity(0.1);
      case 'cancelado':
        return AppColors.error.withOpacity(0.1);
      default:
        return AppColors.neutral10;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space16,
        vertical: AppSpacing.space12,
      ),
      child: Row(
        children: [
          Text(
            horario,
            style: Get.textTheme.titleMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: AppSpacing.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  paciente_nome,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),               
                Text(
                  '$profissional · $tipo',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textTertiary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.space16),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space4,
            ),
            decoration: BoxDecoration(
              color: _getStatusBackgroundColor(),
              borderRadius: BorderRadius.circular(AppRadius.none),
            ),
            child: Text(
              status,
              style: Get.textTheme.labelMedium?.copyWith(
                color: _getStatusColor(),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.space8),
          Icon(
            FluentIcons.more_vertical_24_regular,
            color: AppColors.textTertiary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
