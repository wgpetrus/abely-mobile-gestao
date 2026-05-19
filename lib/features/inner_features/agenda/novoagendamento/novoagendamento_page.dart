import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/scaffold/abely_appbar.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_datepicker.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_dropdown.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_timepicker.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textarea.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_toggle.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/novoagendamento/novoagendamento_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/adicionarbloqueio_dialog.dart';

/// Subpágina de criação de novo agendamento na agenda
class NovoAgendamentoPage extends StatefulWidget {
  const NovoAgendamentoPage({super.key});

  @override
  State<NovoAgendamentoPage> createState() => _NovoAgendamentoPageState();
}

class _NovoAgendamentoPageState extends State<NovoAgendamentoPage> {
  late final NovoAgendamentoController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(NovoAgendamentoController());
  }

  @override
  void dispose() {
    if (Get.isRegistered<NovoAgendamentoController>()) {
      Get.delete<NovoAgendamentoController>();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final agenda_controller = Get.find<AgendaController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AbelyAppBar(
        titulo: 'Novo agendamento',
        mostrar_voltar: true,
        ao_voltar: controller.cancelar,
        acoes: [
          GestureDetector(
            onTap: () {
              agenda_controller.prepararFormularioBloqueio();
              showDialog(
                context: context,
                barrierColor: AppColors.neutral100.withValues(alpha: 0.4),
                barrierDismissible: true,
                builder: (context) => const AdicionarBloqueioDialog(),
              );
            },
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.space4),
              child: Icon(
                CarbonIcons.time,
                color: AppColors.textPrimary,
                size: AppIconSize.button,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.space16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Paciente',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  AbelyTextField(
                    placeholder: 'Buscar paciente...',
                    controller: controller.paciente_controller,
                    is_search: true,
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  Text(
                    'Profissional',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  AbelyTextField(
                    placeholder: 'Buscar profissional...',
                    controller: controller.profissional_controller,
                    is_search: true,
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  Obx(
                    () => AbelyDropdown<String>(
                      label: 'Procedimento',
                      valor_selecionado: controller.procedimento_selecionado.value,
                      itens: controller.procedimentos_disponiveis,
                      ao_selecionar: controller.selecionarProcedimento,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  Obx(
                    () => AbelyDropdown<String>(
                      label: 'Convênio',
                      valor_selecionado: controller.convenio_selecionado.value,
                      itens: controller.convenios_disponiveis,
                      ao_selecionar: controller.selecionarConvenio,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => AbelyDatePicker(
                            label: 'Data',
                            data_selecionada: controller.data_selecionada.value,
                            ao_selecionar: controller.atualizarData,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.space12),
                      Expanded(
                        child: Obx(
                          () => AbelyTimePicker(
                            label: 'Hora',
                            hora_selecionada: controller.hora_selecionada.value,
                            ao_selecionar: controller.atualizarHora,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  AbelyTextArea(
                    label: 'Observações',
                    placeholder: 'Adicionar observações...',
                    controller: controller.observacoes_controller,
                    min_linhas: 4,
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  Obx(
                    () => AbelyToggle(
                      texto: 'Enviar notificação',
                      valor: controller.enviar_notificacao.value,
                      ao_alterar: controller.alterarEnviarNotificacao,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: controller.cancelar,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.space16,
                      horizontal: AppSpacing.space16,
                    ),
                    alignment: Alignment.centerLeft,
                    color: AppColors.textPrimary,
                    child: Text(
                      'Cancelar',
                      style: Get.textTheme.titleMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: controller.salvar,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.space16,
                      horizontal: AppSpacing.space16,
                    ),
                    alignment: Alignment.centerLeft,
                    color: AppColors.primary,
                    child: Text(
                      'Salvar',
                      style: Get.textTheme.titleMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
