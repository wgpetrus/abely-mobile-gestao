import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/core/widgets/inputs/abely_textfield.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/pages/pacientes/pacientes_controller.dart';

class PacientesPage extends StatelessWidget {
  const PacientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PacientesController>();

    return Column(
      children: [
        // Área de busca e filtros
        Container(
          color: AppColors.neutralWhite,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              // Campo de busca
              Expanded(
                child: AbelyTextField(
                  placeholder: 'Buscar por nome ou...',
                  controller: controller.busca_controller,
                  is_search: true,
                ),
              ),
              
              const SizedBox(width: AppSpacing.md),
              
              // Botão de ordenação
              GestureDetector(
                onTap: controller.abrirOrdenacao,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.neutralInputBackground,
                    border: Border.all(color: AppColors.neutralDisabled),
                  ),
                  child: const Icon(
                    FluentIcons.text_sort_ascending_24_regular,
                    color: AppColors.neutralMuted,
                    size: 20,
                  ),
                ),
              ),
              
              const SizedBox(width: AppSpacing.md),
              
              // Botão de filtro
              GestureDetector(
                onTap: controller.abrirFiltros,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.neutralInputBackground,
                    border: Border.all(color: AppColors.neutralDisabled),
                  ),
                  child: const Icon(
                    FluentIcons.filter_24_regular,
                    color: AppColors.neutralMuted,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Lista de pacientes
        Expanded(
          child: Obx(() => ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            itemCount: controller.pacientes.length,
            itemBuilder: (context, index) {
              final paciente = controller.pacientes[index];
              return _PacienteCard(
                paciente: paciente,
                ao_clicar: () => controller.abrirDetalhesPaciente(paciente),
                ao_pressionar_menu: () => controller.abrirMenuPaciente(paciente),
              );
            },
          )),
        ),
      ],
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
        return AppColors.neutralMuted;
      case 'SulAmérica':
        return AppColors.secondary;
      case 'Bradesco Saúde':
        return AppColors.error;
      case 'Unimed':
        return AppColors.success;
      default:
        return AppColors.neutralMuted;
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
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.neutralInputBackground,
          border: Border.all(color: AppColors.neutralDisabled),
          borderRadius: BorderRadius.circular(AppRadius.small),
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
                        color: AppColors.neutralWhite,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
            
            const SizedBox(width: AppSpacing.md),
            
            // Informações
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paciente['nome'] ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.neutralLoud,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    paciente['email'] ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.neutralNormal,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getConvenioColor(convenio).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppRadius.small),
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
            
            const SizedBox(width: AppSpacing.sm),
            
            // Menu de ações
            GestureDetector(
              onTap: ao_pressionar_menu,
              child: const Icon(
                FluentIcons.more_vertical_24_regular,
                color: AppColors.neutralMuted,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
