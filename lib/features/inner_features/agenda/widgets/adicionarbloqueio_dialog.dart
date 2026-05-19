import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_datepicker.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_timepicker.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_dropdown.dart';
import 'package:abely_mobile_gestao/core/widgets/abely_divider.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';

/// Dialog do formulário de adicionar bloqueio na agenda.
///
/// Campos:
/// - Profissional
/// - Data
/// - Início e fim
/// - Motivo
///
/// Exemplo de uso:
/// ```dart
/// controller.prepararFormularioBloqueio();
/// showDialog(
///   context: context,
///   barrierColor: AppColors.neutral100.withValues(alpha: 0.4),
///   barrierDismissible: true,
///   builder: (context) => const AdicionarBloqueioDialog(),
/// )
/// ```
class AdicionarBloqueioDialog extends StatelessWidget {
  const AdicionarBloqueioDialog({super.key});

  static const _cor_fundo_input = AppColors.neutral10;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendaController>();

    return Dialog(
      backgroundColor: AppColors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
      child: Material(
        color: AppColors.white,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(color: AppColors.white),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.space16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AGENDA',
                            style: Get.textTheme.labelMedium?.copyWith(
                              color: AppColors.textTertiary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.space4),
                          Text(
                            'Adicionar bloqueio',
                            style: Get.textTheme.headlineSmall?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: controller.fecharDialogBloqueio,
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
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.space16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => AbelyDropdown<String>(
                          label: 'Profissional',
                          cor_fundo: _cor_fundo_input,
                          valor_selecionado:
                              controller.profissional_bloqueio_selecionado.value,
                          itens: controller.profissionais_disponiveis,
                          ao_selecionar: controller.mudarProfissionalBloqueio,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.space16),
                      Obx(
                        () => AbelyDatePicker(
                          label: 'Data',
                          cor_fundo: _cor_fundo_input,
                          data_selecionada: controller.data_bloqueio.value,
                          ao_selecionar: controller.atualizarDataBloqueio,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.space16),
                      Row(
                        children: [
                          Expanded(
                            child: Obx(
                              () => AbelyTimePicker(
                                label: 'Início',
                                cor_fundo: _cor_fundo_input,
                                mostrar_icone: false,
                                hora_selecionada:
                                    controller.hora_inicio_bloqueio.value,
                                ao_selecionar:
                                    controller.atualizarHoraInicioBloqueio,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.space12),
                          Expanded(
                            child: Obx(
                              () => AbelyTimePicker(
                                label: 'Fim',
                                cor_fundo: _cor_fundo_input,
                                mostrar_icone: false,
                                hora_selecionada:
                                    controller.hora_fim_bloqueio.value,
                                ao_selecionar: controller.atualizarHoraFimBloqueio,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.space16),
                      AbelyTextField(
                        label: 'Motivo',
                        cor_fundo: _cor_fundo_input,
                        placeholder: 'Ex: Reunião, Almoço...',
                        controller: controller.motivo_bloqueio_controller,
                      ),
                    ],
                  ),
                ),
              ),
              AbelyDivider.simples(),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: controller.cancelarBloqueio,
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
                      onTap: controller.salvarBloqueio,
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
        ),
      ),
    );
  }
}
