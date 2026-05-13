import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_routes.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_binding.dart';

/// Gerencia o estado e navegação da tela Home
class HomeController extends GetxController {
  final indice_atual = 0.obs; // Inicia em Pacientes (índice 2)

  void irParaDashboard() {
    indice_atual.value = 0;
  }

  void irParaAgenda() {
    indice_atual.value = 1;
  }

  void irParaPacientes() {
    indice_atual.value = 2;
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
}
