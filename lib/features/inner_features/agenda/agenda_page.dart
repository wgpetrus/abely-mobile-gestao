import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/weekselector_widget.dart';
import 'package:abely_mobile_gestao/core/widgets/dialogs/atendimentomenu_widget.dart';

/// Tela de Agenda com seletor de semana e lista de atendimentos
class AgendaPage extends StatelessWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AgendaController());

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
              child: Obx(() => WeekSelector(
                    dias: controller.dias_semana,
                    dia_selecionado: controller.dia_selecionado.value,
                    ao_selecionar_dia: controller.selecionarDia,
                    ao_avancar: controller.avancarSemana,
                    ao_voltar: controller.voltarSemana,
                  )),
            ),

            const SizedBox(height: AppSpacing.space16),

            // Container com header e lista de atendimentos
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(
                  color: AppColors.neutral20,
                  width: 1,
                ),
              ),
              child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header com data e contador
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.space16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controller.getDataFormatada(),
                              style: Get.textTheme.headlineSmall?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.space4),
                            Text(
                              controller.getContadorAtendimentos(),
                              style: Get.textTheme.bodyMedium?.copyWith(
                                color: AppColors.textTertiary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Divisor
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.neutral20,
                      ),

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
                        ...controller.atendimentos_do_dia
                            .asMap()
                            .entries
                            .map((entry) {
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
                                controller: controller,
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
                  )),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.adicionarAtendimento,
        backgroundColor: AppColors.primary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.none)),
        ),
        child: const Icon(
          FluentIcons.add_24_filled,
          color: AppColors.white,
          size: AppIconSize.button,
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
  final AgendaController controller;

  const _AtendimentoItem({
    required this.horario,
    required this.paciente_nome,
    required this.profissional,
    required this.tipo,
    required this.status,
    required this.atendimento,
    required this.controller,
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
          Builder(
            builder: (context) => GestureDetector(
              onTap: () {
                AtendimentoMenu.exibir(
                  context,
                  ao_iniciar: () => controller.iniciarAtendimento(atendimento),
                  ao_reagendar: () => controller.reagendar(atendimento),
                  ao_enviar_lembrete: () => controller.enviarLembrete(atendimento),
                  ao_cancelar: () => controller.cancelar(atendimento),
                );
              },
              child: Icon(
                FluentIcons.more_vertical_24_regular,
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
