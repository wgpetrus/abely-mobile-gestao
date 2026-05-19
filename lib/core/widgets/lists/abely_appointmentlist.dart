import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/dialogs/atendimentomenu_widget.dart';

/// Lista de atendimentos com cabeçalho customizável
///
/// Usado em Dashboard e Agenda para exibir lista de atendimentos
///
/// Exemplo:
/// ```dart
/// AbelyAppointmentList(
///   titulo: 'Próximos atendimentos',
///   subtitulo: 'Hoje · 9 de 15',
///   atendimentos: atendimentos,
///   texto_acao: 'Ver agenda',
///   ao_pressionar_acao: () => controller.irParaAgenda(),
///   ao_iniciar: (atendimento) => controller.iniciar(atendimento),
///   ao_reagendar: (atendimento) => controller.reagendar(atendimento),
///   ao_enviar_lembrete: (atendimento) => controller.enviarLembrete(atendimento),
///   ao_cancelar: (atendimento) => controller.cancelar(atendimento),
/// )
/// ```
class AbelyAppointmentList extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final List<Map<String, dynamic>> atendimentos;
  final String? texto_acao;
  final VoidCallback? ao_pressionar_acao;
  final Function(Map<String, dynamic>)? ao_iniciar;
  final Function(Map<String, dynamic>)? ao_reagendar;
  final Function(Map<String, dynamic>)? ao_enviar_lembrete;
  final Function(Map<String, dynamic>)? ao_confirmar;
  final Function(Map<String, dynamic>)? ao_finalizar;
  final Function(Map<String, dynamic>)? ao_pausar;
  final Function(Map<String, dynamic>)? ao_cancelar;
  final Function(Map<String, dynamic>)? ao_remover_da_agenda;

  const AbelyAppointmentList({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.atendimentos,
    this.texto_acao,
    this.ao_pressionar_acao,
    this.ao_iniciar,
    this.ao_reagendar,
    this.ao_enviar_lembrete,
    this.ao_confirmar,
    this.ao_finalizar,
    this.ao_pausar,
    this.ao_cancelar,
    this.ao_remover_da_agenda,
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
                      titulo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.headlineSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      subtitulo,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              if (texto_acao != null && ao_pressionar_acao != null) ...[
                const SizedBox(width: AppSpacing.space12),
                GestureDetector(
                  onTap: ao_pressionar_acao,
                  child: Row(
                    children: [
                      Text(
                        texto_acao!,
                        style: Get.textTheme.labelLarge?.copyWith(
                          color: AppColors.info,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.space4),
                      Icon(
                        CarbonIcons.arrow_right,
                        color: AppColors.info,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),

        Divider(height: 1, thickness: 1, color: AppColors.neutral20),

        ...atendimentos.asMap().entries.map((entry) {
          final index = entry.key;
          final atendimento = entry.value;
          final mostrar_divisor = index < atendimentos.length - 1;

          return Column(
            children: [
              _AbelyAppointmentItem(
                horario: atendimento['horario'] as String,
                paciente_nome: atendimento['paciente_nome'] as String,
                profissional: atendimento['profissional'] as String,
                tipo: atendimento['tipo'] as String,
                status: atendimento['status'] as String,
                atendimento: atendimento,
                ao_iniciar: ao_iniciar,
                ao_reagendar: ao_reagendar,
                ao_enviar_lembrete: ao_enviar_lembrete,
                ao_confirmar: ao_confirmar,
                ao_finalizar: ao_finalizar,
                ao_pausar: ao_pausar,
                ao_cancelar: ao_cancelar,
                ao_remover_da_agenda: ao_remover_da_agenda,
              ),
              if (mostrar_divisor)
                Divider(height: 1, thickness: 1, color: AppColors.neutral20),
            ],
          );
        }).toList(),
      ],
    );
  }
}

/// Item individual de atendimento com informações e menu de ações
///
/// Usado internamente pelo AbelyAppointmentList
class _AbelyAppointmentItem extends StatelessWidget {
  final String horario;
  final String paciente_nome;
  final String profissional;
  final String tipo;
  final String status;
  final Map<String, dynamic> atendimento;
  final Function(Map<String, dynamic>)? ao_iniciar;
  final Function(Map<String, dynamic>)? ao_reagendar;
  final Function(Map<String, dynamic>)? ao_enviar_lembrete;
  final Function(Map<String, dynamic>)? ao_confirmar;
  final Function(Map<String, dynamic>)? ao_finalizar;
  final Function(Map<String, dynamic>)? ao_pausar;
  final Function(Map<String, dynamic>)? ao_cancelar;
  final Function(Map<String, dynamic>)? ao_remover_da_agenda;

  const _AbelyAppointmentItem({
    required this.horario,
    required this.paciente_nome,
    required this.profissional,
    required this.tipo,
    required this.status,
    required this.atendimento,
    this.ao_iniciar,
    this.ao_reagendar,
    this.ao_enviar_lembrete,
    this.ao_confirmar,
    this.ao_finalizar,
    this.ao_pausar,
    this.ao_cancelar,
    this.ao_remover_da_agenda,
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
          AtendimentoMenu(
              key: ValueKey('${horario}_${paciente_nome}_menu'),
              id_instancia: '${horario}_${paciente_nome}_menu',
              tipo: TipoAtendimentoMenu.fromStatus(status) ??
                  TipoAtendimentoMenu.confirmado,
              ao_iniciar: ao_iniciar != null
                  ? () => ao_iniciar!.call(atendimento)
                  : null,
              ao_reagendar: ao_reagendar != null
                  ? () => ao_reagendar!.call(atendimento)
                  : null,
              ao_enviar_lembrete: ao_enviar_lembrete != null
                  ? () => ao_enviar_lembrete!.call(atendimento)
                  : null,
              ao_confirmar: ao_confirmar != null
                  ? () => ao_confirmar!.call(atendimento)
                  : null,
              ao_finalizar: ao_finalizar != null
                  ? () => ao_finalizar!.call(atendimento)
                  : null,
              ao_pausar:
                  ao_pausar != null ? () => ao_pausar!.call(atendimento) : null,
              ao_cancelar:
                  ao_cancelar != null ? () => ao_cancelar!.call(atendimento) : null,
              ao_remover_da_agenda: ao_remover_da_agenda != null
                  ? () => ao_remover_da_agenda!.call(atendimento)
                  : null,
              child: Icon(
                CarbonIcons.overflow_menu_vertical,
                color: AppColors.textTertiary,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}
