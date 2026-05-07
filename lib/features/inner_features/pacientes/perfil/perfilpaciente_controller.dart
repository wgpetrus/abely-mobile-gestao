import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado da tela de perfil do paciente
class PerfilPacienteController extends GetxController {
  final indice_aba = 0.obs;

  /// Muda a aba selecionada
  void mudarAba(int indice) {
    indice_aba.value = indice;
  }

  /// Faz ligação para o paciente
  void fazerLigacao() {
    // TODO: implementar lógica de ligação
    SnackbarService.info('Fazer ligação em desenvolvimento');
  }

  /// Envia e-mail para o paciente
  void enviarEmail() {
    // TODO: implementar lógica de e-mail
    SnackbarService.info('Enviar E-mail em desenvolvimento');
  }

  /// Salva alterações do perfil
  void salvar() {
    // TODO: implementar lógica de salvamento
    SnackbarService.info('Salvar em desenvolvimento');
  }

  /// Cancela edição e volta
  void cancelar() {
    Get.back();
  }
}
