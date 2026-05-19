import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/periodselector_widget.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_dropdown.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/dashboard_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/metriccard_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/atendimentoschart_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/distribuicaopacientes_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/procedimentosrealizados_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/pacientesporconvenio_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/distribuicaoetaria_widget.dart';
import 'package:abely_mobile_gestao/core/widgets/lists/abely_appointmentlist.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/statusdodia_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/profissionaisativos_widget.dart';
import 'package:abely_mobile_gestao/core/helpers/money_formatter.dart';

/// Página de Dashboard com métricas e indicadores
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.space16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: AppSpacing.space12),

            Obx(
              () => AbelyPeriodSelector(
                periodos: controller.periodos_disponiveis,
                periodo_selecionado: controller.periodo_selecionado.value,
                ao_selecionar: controller.mudarPeriodo,
              ),
            ),

            Obx(
              () => AbelyDropdown<String>(
                valor_selecionado: controller.profissional_selecionado.value,
                itens: controller.profissionais_disponiveis,
                ao_selecionar: controller.mudarProfissional,
              ),
            ),

            const SizedBox(height: AppSpacing.space24),

            Obx(
              () => controller.exibir_metricas_profissional.value
                  ? _buildMetricasProfissional(controller)
                  : _buildMetricasGerais(controller),
            ),

            const SizedBox(height: AppSpacing.space24),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: AtendimentosChart(
                        dados: controller.atendimentos_grafico,
                        total_atendimentos:
                            controller.atendimentos_total_periodo.value,
                        titulo: controller.titulo_grafico,
                        ao_ver_relatorio: controller.verRelatorio,
                        intervalo_eixo_y: 14.0,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? const SizedBox(height: AppSpacing.space16)
                  : const SizedBox.shrink(),
            ),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: AbelyAppointmentList(
                        titulo: 'Próximos atendimentos',
                        subtitulo:
                            'Hoje · ${controller.proximos_atendimentos_hoje.value} de ${controller.proximos_atendimentos_total.value}',
                        atendimentos: controller.proximos_atendimentos,
                        texto_acao: 'Ver agenda',
                        ao_pressionar_acao: controller.verAgenda,
                        ao_iniciar: controller.iniciarAtendimento,
                        ao_reagendar: controller.reagendar,
                        ao_enviar_lembrete: controller.enviarLembrete,
                        ao_confirmar: controller.confirmarAtendimento,
                        ao_finalizar: controller.finalizarAtendimento,
                        ao_pausar: controller.pausarAtendimento,
                        ao_cancelar: controller.cancelar,
                        ao_remover_da_agenda: controller.removerDaAgenda,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? const SizedBox(height: AppSpacing.space16)
                  : const SizedBox.shrink(),
            ),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: StatusDoDia(
                        total_atendimentos: controller.status_do_dia_total.value,
                        status_list: controller.status_do_dia_list,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? const SizedBox(height: AppSpacing.space16)
                  : const SizedBox.shrink(),
            ),

            Obx(
              () => !controller.exibir_metricas_profissional.value
                  ? Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: ProfissionaisAtivos(
                        profissionais: controller.profissionais_ativos.value,
                        ao_ver_todos: controller.verTodosProfissionais,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  /// Constrói métricas gerais (Todos os profissionais)
  Widget _buildMetricasGerais(DashboardController controller) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.none),
      ),
      child: IntrinsicHeight(
        child: Column(
          children: [
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: MetricCard(
                      label: 'ATENDIMENTOS HOJE',
                      valor: controller.atendimentos_hoje.value.toString(),
                      variacao: controller.atendimentos_variacao.value,
                      comparacao: controller.atendimentos_comparacao.value,
                    ),
                  ),
                  AbelyDivider.vertical(),
                  Expanded(
                    child: MetricCard(
                      label: 'RECEITA DO MÊS',
                      valor: MoneyFormatter.formatarParaExibicao(
                        controller.receita_mes.value,
                        mostrar_simbolo: true,
                        formato_compacto: true,
                      ),
                      variacao: controller.receita_variacao.value,
                      comparacao: controller.receita_comparacao.value,
                    ),
                  ),
                ],
              ),
            ),

            AbelyDivider.simples(),

            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: MetricCard(
                      label: 'TAXA DE OCUPAÇÃO',
                      valor: '${controller.taxa_ocupacao.value}%',
                      variacao: controller.taxa_ocupacao_variacao.value,
                      comparacao: controller.taxa_ocupacao_comparacao.value,
                    ),
                  ),
                  AbelyDivider.vertical(),
                  Expanded(
                    child: MetricCard(
                      label: 'NOVOS PACIENTES',
                      valor: controller.novos_pacientes.value.toString(),
                      variacao: controller.novos_pacientes_variacao.value,
                      comparacao: controller.novos_pacientes_comparacao.value,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Constrói métricas específicas do profissional
  Widget _buildMetricasProfissional(DashboardController controller) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppRadius.none),
          ),
          child: IntrinsicHeight(
            child: Column(
              children: [
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: MetricCard(
                          label: 'AGENDADOS',
                          valor: controller.agendados.value.toString(),
                          variacao: controller.agendados_variacao.value,
                          comparacao: 'vs. período ant.',
                        ),
                      ),
                      AbelyDivider.vertical(),
                      Expanded(
                        child: MetricCard(
                          label: 'CONFIRMADOS',
                          valor: controller.confirmados.value.toString(),
                          variacao: controller.confirmados_variacao.value,
                          comparacao: 'vs. período ant.',
                        ),
                      ),
                    ],
                  ),
                ),

                AbelyDivider.simples(),

                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: MetricCard(
                          label: 'ATENDIDOS',
                          valor: controller.atendidos.value.toString(),
                          variacao: controller.atendidos_variacao.value,
                          comparacao: 'vs. período ant.',
                        ),
                      ),
                      AbelyDivider.vertical(),
                      Expanded(
                        child: MetricCard(
                          label: 'FALTARAM',
                          valor: controller.faltaram.value.toString(),
                          variacao: controller.faltaram_variacao.value,
                          comparacao: 'vs. período ant.',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.space16),
        Obx(
          () => controller.distribuicao_genero.isNotEmpty &&
                  controller.distribuicao_tipo.isNotEmpty
              ? DistribuicaoPacientes(
                  dados_genero: controller.distribuicao_genero,
                  dados_tipo: controller.distribuicao_tipo,
                )
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.procedimentos_realizados.isNotEmpty
              ? Column(
                  children: [
                    const SizedBox(height: AppSpacing.space16),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: ProcedimentosRealizados(
                        procedimentos: controller.procedimentos_realizados,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.pacientes_por_convenio.isNotEmpty
              ? Column(
                  children: [
                    const SizedBox(height: AppSpacing.space16),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: PacientesPorConvenio(
                        convenios: controller.pacientes_por_convenio,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.atendimentos_grafico_profissional.isNotEmpty
              ? Column(
                  children: [
                    const SizedBox(height: AppSpacing.space16),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: AtendimentosChart(
                        dados: controller.atendimentos_grafico_profissional,
                        total_atendimentos: controller.atendimentos_total_profissional.value,
                        titulo: 'Atendimentos no período',
                        mostrar_botao_relatorio: false,
                        intervalo_eixo_y: 2.0,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        Obx(
          () => controller.distribuicao_etaria.isNotEmpty
              ? Column(
                  children: [
                    const SizedBox(height: AppSpacing.space16),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.none),
                        border: Border.all(color: AppColors.neutral20, width: 1),
                      ),
                      child: DistribuicaoEtaria(
                        faixas_etarias: controller.distribuicao_etaria,
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
