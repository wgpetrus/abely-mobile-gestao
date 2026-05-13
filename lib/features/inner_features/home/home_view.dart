import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carbon_icons/carbon_icons.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:abely_mobile_gestao/app_theme.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/widgets/home_appbar.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/dashboard_page.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_page.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/pacientes_page.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/pacientes_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/widgets/novoagendamento_dialog.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  List<Widget> _construir_telas() {
    return const [
      DashboardPage(),
      AgendaPage(),
      PacientesPage(),
      _PlaceholderPage(titulo: 'Profissionais'),
      _PlaceholderPage(titulo: 'Configurações'),
    ];
  }

  List<PersistentBottomNavBarItem> _construir_itens_nav() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(CarbonIcons.dashboard),
        inactiveIcon: const Icon(CarbonIcons.dashboard),
        title: 'Dashboard',
        activeColorPrimary: AppColors.primary,
        activeColorSecondary: AppColors.textPrimary,
        inactiveColorPrimary: AppColors.textTertiary,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CarbonIcons.calendar),
        inactiveIcon: const Icon(CarbonIcons.calendar),
        title: 'Agenda',
        activeColorPrimary: AppColors.primary,
        activeColorSecondary: AppColors.textPrimary,
        inactiveColorPrimary: AppColors.textTertiary,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CarbonIcons.user_multiple),
        inactiveIcon: const Icon(CarbonIcons.user_multiple),
        title: 'Pacientes',
        activeColorPrimary: AppColors.primary,
        activeColorSecondary: AppColors.textPrimary,
        inactiveColorPrimary: AppColors.textTertiary,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CarbonIcons.events),
        inactiveIcon: const Icon(CarbonIcons.events),
        title: 'Profissionais',
        activeColorPrimary: AppColors.primary,
        activeColorSecondary: AppColors.textPrimary,
        inactiveColorPrimary: AppColors.textTertiary,
        onPressed: (context) {
          Get.find<HomeController>().irParaProfissionais();
        },
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(CarbonIcons.settings),
        inactiveIcon: const Icon(CarbonIcons.settings),
        title: 'Config',
        activeColorPrimary: AppColors.primary,
        activeColorSecondary: AppColors.textPrimary,
        inactiveColorPrimary: AppColors.textTertiary,
        onPressed: (context) {
          Get.find<HomeController>().irParaConfiguracoes();
        },
      ),
    ];
  }

  Widget? _construir_fab(BuildContext context, int indice_aba) {
    switch (indice_aba) {
      case 1:
        return Padding(
          padding: const EdgeInsets.only(bottom: 72.0),
          child: FloatingActionButton(
            onPressed: () {
              showDialog(
                context: context,
                barrierColor: Colors.black.withOpacity(0.4),
                barrierDismissible: true,
                builder: (context) => const NovoAgendamentoDialog(),
              );
            },
            backgroundColor: AppColors.primary,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.none)),
            ),
            child: const Icon(
              CarbonIcons.add,
              color: AppColors.white,
              size: AppIconSize.button,
            ),
          ),
        );
      case 2:
        final pacientes_controller = Get.find<PacientesController>();
        return Padding(
          padding: const EdgeInsets.only(bottom: 72.0),
          child: FloatingActionButton(
            onPressed: pacientes_controller.adicionarPaciente,
            backgroundColor: AppColors.primary,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.none)),
            ),
            child: const Icon(
              CarbonIcons.add,
              color: AppColors.white,
              size: AppIconSize.button,
            ),
          ),
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HomeAppBar(
        ao_pressionar_notificacoes: controller.abrirNotificacoes,
        ao_pressionar_clinicas: controller.abrirMenuClinicas,
        ao_pressionar_perfil: controller.abrirPerfil,
      ),
      floatingActionButton: ListenableBuilder(
        listenable: controller.tab_controller,
        builder: (context, _) {
          return _construir_fab(context, controller.tab_controller.index) ?? const SizedBox.shrink();
        },
      ),
      body: PersistentTabView(
        context,
        controller: controller.tab_controller,
        screens: _construir_telas(),
        items: _construir_itens_nav(),
        handleAndroidBackButtonPress: true,
        resizeToAvoidBottomInset: true,
        stateManagement: true,
        hideNavigationBarWhenKeyboardAppears: true,
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 8.0),
        backgroundColor: AppColors.white,
        isVisible: true,
        animationSettings: const NavBarAnimationSettings(
          navBarItemAnimation: ItemAnimationSettings(
            duration: Duration(milliseconds: 0),
            curve: Curves.linear,
          ),
          screenTransitionAnimation: ScreenTransitionAnimationSettings(
            animateTabTransition: false,
            duration: Duration(milliseconds: 0),
            screenTransitionAnimationType: ScreenTransitionAnimationType.fadeIn,
          ),
        ),
        confineToSafeArea: true,
        navBarHeight: 65,
        navBarStyle: NavBarStyle.style3,
        margin: EdgeInsets.zero,
        decoration: NavBarDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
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
        style: Theme.of(
          context,
        ).textTheme.headlineMedium?.copyWith(color: AppColors.textTertiary),
      ),
    );
  }
}
