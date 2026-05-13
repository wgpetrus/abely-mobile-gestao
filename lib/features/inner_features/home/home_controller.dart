import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:abely_mobile_gestao/app_routes.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_binding.dart';

/// Gerencia o estado e navegação da tela Home
class HomeController extends GetxController {
  late PersistentTabController tab_controller;

  @override
  void onInit() {
    super.onInit();
    tab_controller = PersistentTabController(initialIndex: 0);
  }

  void irParaProfissionais() {
    SnackbarService.info('Profissionais em desenvolvimento');
  }

  void irParaConfiguracoes() {
    SnackbarService.info('Configurações em desenvolvimento');
  }

  void abrirNotificacoes() {
    SnackbarService.info('Notificações em desenvolvimento');
  }

  void abrirMenuClinicas() {
    SnackbarService.info('Seleção de clínicas em desenvolvimento');
  }

  void abrirPerfil() {
    SnackbarService.info('Perfil em desenvolvimento');
  }

  /// Navega para home registrando binding
  void navegarParaHome() {
    HomeBinding().dependencies();
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  void onClose() {
    tab_controller.dispose();
    super.onClose();
  }
}
