import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado e navegação da tela Home
class HomeController extends GetxController {
  final indice_atual = 2.obs; // Inicia em Pacientes (índice 2)

  void irParaDashboard() {
    SnackbarService.info('Dashboard em desenvolvimento');
  }

  void irParaAgenda() {
    SnackbarService.info('Agenda em desenvolvimento');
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
}
