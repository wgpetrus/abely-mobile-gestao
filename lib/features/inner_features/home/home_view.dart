import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_binding.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/widgets/home_appbar.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/pages/pacientes/pacientes_page.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/pages/pacientes/pacientes_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Registra binding
    HomeBinding().dependencies();
    
    final controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: AppColors.neutralWhite,
      appBar: HomeAppBar(
        ao_pressionar_notificacoes: controller.abrirNotificacoes,
        ao_pressionar_clinicas: controller.abrirMenuClinicas,
        ao_pressionar_perfil: controller.abrirPerfil,
      ),
      body: Obx(() => IndexedStack(
        index: controller.indice_atual.value,
        children: const [
          _PlaceholderPage(titulo: 'Dashboard'),
          _PlaceholderPage(titulo: 'Agenda'),
          PacientesPage(),
          _PlaceholderPage(titulo: 'Profissionais'),
          _PlaceholderPage(titulo: 'Configurações'),
        ],
      )),
      bottomNavigationBar: Obx(() => Container(
        decoration: BoxDecoration(
          color: AppColors.neutralWhite,
          boxShadow: [
            BoxShadow(
              color: AppColors.neutralLoud.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _BottomNavItem(
                  icone: FluentIcons.grid_24_regular,
                  icone_ativo: FluentIcons.grid_24_filled,
                  label: 'Dashboard',
                  ativo: controller.indice_atual.value == 0,
                  ao_pressionar: controller.irParaDashboard,
                ),
                _BottomNavItem(
                  icone: FluentIcons.calendar_24_regular,
                  icone_ativo: FluentIcons.calendar_24_filled,
                  label: 'Agenda',
                  ativo: controller.indice_atual.value == 1,
                  ao_pressionar: controller.irParaAgenda,
                ),
                _BottomNavItem(
                  icone: FluentIcons.people_24_regular,
                  icone_ativo: FluentIcons.people_24_filled,
                  label: 'Pacientes',
                  ativo: controller.indice_atual.value == 2,
                  ao_pressionar: controller.irParaPacientes,
                ),
                _BottomNavItem(
                  icone: FluentIcons.doctor_24_regular,
                  icone_ativo: FluentIcons.doctor_24_filled,
                  label: 'Profissionais',
                  ativo: controller.indice_atual.value == 3,
                  ao_pressionar: controller.irParaProfissionais,
                ),
                _BottomNavItem(
                  icone: FluentIcons.settings_24_regular,
                  icone_ativo: FluentIcons.settings_24_filled,
                  label: 'Configurações',
                  ativo: controller.indice_atual.value == 4,
                  ao_pressionar: controller.irParaConfiguracoes,
                ),
              ],
            ),
          ),
        ),
      )),
      floatingActionButton: Obx(() => controller.indice_atual.value == 2
          ? FloatingActionButton(
              onPressed: () => Get.find<PacientesController>().adicionarPaciente(),
              backgroundColor: AppColors.primary,
              shape: const CircleBorder(),
              child: const Icon(
                FluentIcons.add_24_filled,
                color: AppColors.neutralWhite,
              ),
            )
          : const SizedBox.shrink()),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icone;
  final IconData icone_ativo;
  final String label;
  final bool ativo;
  final VoidCallback ao_pressionar;

  const _BottomNavItem({
    required this.icone,
    required this.icone_ativo,
    required this.label,
    required this.ativo,
    required this.ao_pressionar,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: ao_pressionar,
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.xs,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                ativo ? icone_ativo : icone,
                color: ativo ? AppColors.primary : AppColors.neutralMuted,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: ativo ? AppColors.primary : AppColors.neutralMuted,
                      fontWeight: ativo ? FontWeight.w600 : FontWeight.w400,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String titulo;

  const _PlaceholderPage({required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        titulo,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.neutralMuted,
            ),
      ),
    );
  }
}
