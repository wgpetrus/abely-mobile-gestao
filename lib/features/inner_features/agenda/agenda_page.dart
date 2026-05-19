import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_dropdown.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_button.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/seletorsemana_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/agendafiltros_widget.dart';
import 'package:abely_mobile_gestao/core/widgets/dialogs/atendimentomenu_widget.dart';

/// Tela de Agenda com seletor de semana e lista de atendimentos
class AgendaPage extends StatelessWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendaController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.space16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Seletor de semana
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
              ),
              child: Obx(
                () => SeletorSemana(
                  dias: controller.dias_semana,
                  dia_selecionado: controller.dia_selecionado.value,
                  ao_selecionar_dia: controller.selecionarDia,
                  ao_avancar: controller.avancarSemana,
                  ao_voltar: controller.voltarSemana,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.space16),

            // Dropdown de profissionais
            Obx(
              () => AbelyDropdown<String>(
                valor_selecionado: controller.profissional_selecionado.value,
                itens: controller.profissionais_disponiveis,
                ao_selecionar: controller.mudarProfissional,
              ),
            ),

            // Widget de filtros (sem espaçamento)
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
              ),
              child: Obx(
                () => AgendaFiltros(
                  contadores_status: controller.getContadoresStatus(),
                  filtro_selecionado: controller.filtro_status_selecionado.value,
                  ao_selecionar_filtro: controller.mudarFiltroStatus,
                ),
              ),
            ),

            // Container com lista de atendimentos
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(color: AppColors.neutral20, width: 1),
              ),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Lista de atendimentos ou estado vazio
                    if (controller.atendimentos_do_dia.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.space24),
                        child: Center(
                          child: Text(
                            'Nenhum atendimento agendado para este dia',
                            textAlign: TextAlign.center,
                            style: Get.textTheme.bodyLarge?.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ),
                      )
                    else
                      ...controller.atendimentos_do_dia.asMap().entries.map((
                        entry,
                      ) {
                        final index = entry.key;
                        final atendimento = entry.value;
                        final mostrar_divisor =
                            index < controller.atendimentos_do_dia.length - 1;

                        return Column(
                          children: [
                            _AtendimentoItem(
                              horario: atendimento['horario'] as String,
                              paciente_nome:
                                  atendimento['paciente_nome'] as String,
                              profissional:
                                  atendimento['profissional'] as String,
                              tipo: atendimento['tipo'] as String,
                              status: atendimento['status'] as String,
                              atendimento: atendimento,
                            ),
                            if (mostrar_divisor) AbelyDivider.simples(),
                          ],
                        );
                      }).toList(),

                    // Botão Imprimir Agenda (após lista)
                    AbelyButton.primary(
                      texto: 'Imprimir agenda',
                      onTap: controller.imprimirAgenda,
                      icone: CarbonIcons.printer,
                      alinhar_texto_esquerda: true,
                      cor_fundo: AppColors.textPrimary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Item individual de atendimento na agenda
///
/// Usado internamente pela AgendaPage
class _AtendimentoItem extends StatelessWidget {
  final String horario;
  final String paciente_nome;
  final String profissional;
  final String tipo;
  final String status;
  final Map<String, dynamic> atendimento;

  const _AtendimentoItem({
    required this.horario,
    required this.paciente_nome,
    required this.profissional,
    required this.tipo,
    required this.status,
    required this.atendimento,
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

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendaController>();

    return Container(
      height: 72,
      child: Row(
        children: [
          // Linha vertical colorida
          Container(
            width: 4,
            height: 72,
            color: _getStatusColor(),
          ),
          const SizedBox(width: AppSpacing.space16),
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
          AtendimentoMenu(
            key: ValueKey('${horario}_$paciente_nome'),
            id_instancia: '${horario}_$paciente_nome',
            tipo: TipoAtendimentoMenu.fromStatus(status) ??
                TipoAtendimentoMenu.confirmado,
            ao_iniciar: () => controller.iniciarAtendimento(atendimento),
            ao_reagendar: () => controller.reagendar(atendimento),
            ao_enviar_lembrete: () => controller.enviarLembrete(atendimento),
            ao_confirmar: () => controller.confirmarAtendimento(atendimento),
            ao_finalizar: () => controller.finalizarAtendimento(atendimento),
            ao_pausar: () => controller.pausarAtendimento(atendimento),
            ao_cancelar: () => controller.cancelar(atendimento),
            ao_remover_da_agenda: () => controller.removerDaAgenda(atendimento),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.space8),
              child: Icon(
                CarbonIcons.overflow_menu_vertical,
                color: AppColors.textTertiary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
