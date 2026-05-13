import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/pacientes_controller.dart';

class PacientesPage extends StatelessWidget {
  const PacientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PacientesController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: Row(
              children: [
                Expanded(
                  child: AbelyTextField(
                    placeholder: 'Buscar por nome ou...',
                    controller: controller.busca_controller,
                    is_search: true,
                  ),
                ),

                const SizedBox(width: AppSpacing.space12),

                GestureDetector(
                  onTap: controller.abrirOrdenacao,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.neutral10,
                      border: Border.all(color: AppColors.neutral30),
                    ),
                    child: const Icon(
                      CarbonIcons.sort_ascending,
                      color: AppColors.textTertiary,
                      size: AppIconSize.input,
                    ),
                  ),
                ),

                const SizedBox(width: AppSpacing.space12),

                GestureDetector(
                  onTap: controller.abrirFiltros,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.neutral10,
                      border: Border.all(color: AppColors.neutral30),
                    ),
                    child: const Icon(
                      CarbonIcons.filter,
                      color: AppColors.textTertiary,
                      size: AppIconSize.input,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space16,
                ),
                itemCount: controller.pacientes.length,
                itemBuilder: (context, index) {
                  final paciente = controller.pacientes[index];
                  return _PacienteCard(
                    paciente: paciente,
                    ao_clicar: () => controller.abrirDetalhesPaciente(paciente),
                    ao_pressionar_menu: () =>
                        controller.abrirMenuPaciente(paciente),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PacienteCard extends StatelessWidget {
  final Map<String, dynamic> paciente;
  final VoidCallback ao_clicar;
  final VoidCallback ao_pressionar_menu;

  const _PacienteCard({
    required this.paciente,
    required this.ao_clicar,
    required this.ao_pressionar_menu,
  });

  Color _getConvenioColor(String convenio) {
    switch (convenio) {
      case 'Particular':
        return AppColors.textTertiary;
      case 'SulAmérica':
        return AppColors.info;
      case 'Bradesco Saúde':
        return AppColors.error;
      case 'Unimed':
        return AppColors.success;
      default:
        return AppColors.textTertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Pega primeiro convênio da lista
    final convenios = paciente['convenios'] as List<dynamic>?;
    final convenio = convenios != null && convenios.isNotEmpty
        ? convenios[0].toString()
        : 'Particular';

    return GestureDetector(
      onTap: ao_clicar,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.space12),
        padding: const EdgeInsets.all(AppSpacing.space16),
        decoration: BoxDecoration(
          color: AppColors.neutral10,
          border: Border.all(color: AppColors.neutral30),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  paciente['iniciais'] ?? '',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(width: AppSpacing.space12),

            // Informações
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paciente['nome'] ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space4),
                  Text(
                    paciente['email'] ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space8,
                      vertical: AppSpacing.space4,
                    ),
                    decoration: BoxDecoration(
                      color: _getConvenioColor(convenio).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      convenio,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: _getConvenioColor(convenio),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: AppSpacing.space8),

            // Menu de ações
            GestureDetector(
              onTap: ao_pressionar_menu,
              child: const Icon(
                CarbonIcons.overflow_menu_vertical,
                color: AppColors.textTertiary,
                size: AppIconSize.input,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
