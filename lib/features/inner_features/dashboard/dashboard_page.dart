import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/periodselector_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/dashboard_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/metriccard_widget.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/widgets/atendimentoschart_widget.dart';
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
            Obx(() => Text(
              'Olá, ${controller.usuario_nome.value} 👋',
              style: Get.textTheme.headlineMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            )),
            
            const SizedBox(height: AppSpacing.space12),
            
            Obx(() => AbelyPeriodSelector(
              periodos: controller.periodos_disponiveis,
              periodo_selecionado: controller.periodo_selecionado.value,
              ao_selecionar: controller.mudarPeriodo,
            )),
            
            const SizedBox(height: AppSpacing.space24),
            
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
              ),
              child: Column(
                children: [
                  Obx(() => MetricCard(
                    label: 'ATENDIMENTOS HOJE',
                    valor: controller.atendimentos_hoje.value.toString(),
                    variacao: controller.atendimentos_variacao.value,
                    comparacao: controller.atendimentos_comparacao.value,
                  )),
                  
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.neutral20,
                  ),
                  
                  Obx(() => MetricCard(
                    label: 'RECEITA DO MÊS',
                    valor: MoneyFormatter.formatarParaExibicao(
                      controller.receita_mes.value,
                      mostrar_simbolo: true,
                      formato_compacto: true,
                    ),
                    variacao: controller.receita_variacao.value,
                    comparacao: controller.receita_comparacao.value,
                  )),
                  
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.neutral20,
                  ),
                  
                  Obx(() => MetricCard(
                    label: 'TAXA DE OCUPAÇÃO',
                    valor: '${controller.taxa_ocupacao.value}%',
                    variacao: controller.taxa_ocupacao_variacao.value,
                    comparacao: controller.taxa_ocupacao_comparacao.value,
                  )),
                  
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.neutral20,
                  ),
                  
                  Obx(() => MetricCard(
                    label: 'NOVOS PACIENTES',
                    valor: controller.novos_pacientes.value.toString(),
                    variacao: controller.novos_pacientes_variacao.value,
                    comparacao: controller.novos_pacientes_comparacao.value,
                  )),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.space24),
            
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(
                  color: AppColors.neutral20,
                  width: 1,
                ),
              ),
              child: Obx(() => AtendimentosChart(
                dados: controller.atendimentos_grafico,
                total_atendimentos: controller.atendimentos_total_periodo.value,
                titulo: controller.titulo_grafico,
                ao_ver_relatorio: controller.verRelatorio,
              )),
            ),
            
            const SizedBox(height: AppSpacing.space16),
            
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(
                  color: AppColors.neutral20,
                  width: 1,
                ),
              ),
              child: Obx(() => AbelyAppointmentList(
                titulo: 'Próximos atendimentos',
                subtitulo: 'Hoje · ${controller.proximos_atendimentos_hoje.value} de ${controller.proximos_atendimentos_total.value}',
                atendimentos: controller.proximos_atendimentos,
                texto_acao: 'Ver agenda',
                ao_pressionar_acao: controller.verAgenda,
                ao_iniciar: controller.iniciarAtendimento,
                ao_reagendar: controller.reagendar,
                ao_enviar_lembrete: controller.enviarLembrete,
                ao_cancelar: controller.cancelar,
              )),
            ),
            
            const SizedBox(height: AppSpacing.space16),
            
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(
                  color: AppColors.neutral20,
                  width: 1,
                ),
              ),
              child: Obx(() => StatusDoDia(
                total_atendimentos: controller.status_do_dia_total.value,
                status_list: controller.status_do_dia_list,
              )),
            ),
            
            const SizedBox(height: AppSpacing.space16),
            
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.none),
                border: Border.all(
                  color: AppColors.neutral20,
                  width: 1,
                ),
              ),
              child: Obx(() => ProfissionaisAtivos(
                profissionais: controller.profissionais_ativos.value,
                ao_ver_todos: controller.verTodosProfissionais,
              )),
            ),
          ],
        ),
      ),
    );
  }
}
