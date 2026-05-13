import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_datepicker.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_timepicker.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/abely_seletorstatus.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';

/// Dialog completo do formulário de novo agendamento
///
/// Contém todos os campos necessários para criar um agendamento:
/// - Busca de paciente
/// - Busca de profissional
/// - Seleção de data
/// - Seleção de hora
/// - Seleção de status
///
/// Exemplo de uso:
/// ```dart
/// showDialog(
///   context: context,
///   barrierColor: Colors.black.withOpacity(0.4),
///   barrierDismissible: true,
///   builder: (context) => const NovoAgendamentoDialog(),
/// )
/// ```
class NovoAgendamentoDialog extends StatelessWidget {
  const NovoAgendamentoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendaController>();

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(color: AppColors.white),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(AppSpacing.space16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AGENDAMENTO',
                            style: Get.textTheme.labelMedium?.copyWith(
                              color: AppColors.textTertiary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.space4),
                          Text(
                            'Novo agendamento',
                            style: Get.textTheme.headlineSmall?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: controller.fecharDialogNovoAgendamento,
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.space4),
                        child: Icon(
                          CarbonIcons.close,
                          color: AppColors.textPrimary,
                          size: AppIconSize.button,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AbelyDivider.simples(),

              // Formulário
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.space16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Paciente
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

                      // Profissional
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

                      // Data e Hora
                      Row(
                        children: [
                          Expanded(
                            child: Obx(
                              () => AbelyDatePicker(
                                label: 'Data',
                                data_selecionada:
                                    controller.data_selecionada.value,
                                ao_selecionar: controller.atualizarData,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.space12),
                          Expanded(
                            child: Obx(
                              () => AbelyTimePicker(
                                label: 'Hora',
                                hora_selecionada:
                                    controller.hora_selecionada.value,
                                ao_selecionar: controller.atualizarHora,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: AppSpacing.space16),

                      // Status
                      Obx(
                        () => AbelySeletorStatus(
                          label: 'Status',
                          status_selecionado:
                              controller.status_selecionado.value,
                          ao_selecionar: controller.atualizarStatus,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Rodapé com botões
              AbelyDivider.simples(),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: controller.cancelarNovoAgendamento,
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.space16,
                          horizontal: AppSpacing.space16,
                        ),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Cancelar',
                          style: Get.textTheme.titleMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: controller.criarNovoAgendamento,
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.space16,
                          horizontal: AppSpacing.space16,
                        ),
                        alignment: Alignment.centerLeft,
                        color: AppColors.primary,
                        child: Text(
                          'Criar agendamento',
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
        ),
      ),
    );
  }
}
