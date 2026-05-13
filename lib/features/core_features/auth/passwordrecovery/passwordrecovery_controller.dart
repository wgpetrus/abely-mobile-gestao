import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/helpers/snackbar_service.dart';

/// Gerencia o estado e fluxo da tela de recuperação de senha
class PasswordRecoveryController extends GetxController {
  final nova_senha_controller = TextEditingController();
  final confirmar_senha_controller = TextEditingController();

  final is_loading = false.obs;
  final pode_redefinir = false.obs;

  @override
  void onClose() {
    nova_senha_controller.dispose();
    confirmar_senha_controller.dispose();
    super.onClose();
  }

  /// Atualiza o estado do botão baseado nos campos preenchidos
  void atualizarEstadoBotao() {
    pode_redefinir.value =
        nova_senha_controller.text.isNotEmpty &&
        confirmar_senha_controller.text.isNotEmpty;
  }

  /// Redefine a senha do usuário
  void redefinirSenha() {
    if (nova_senha_controller.text.isEmpty ||
        confirmar_senha_controller.text.isEmpty)
      return;

    // TODO: implementar validação das senhas
    // TODO: implementar redefinição de senha
    SnackbarService.info('Redefinição de senha está em desenvolvimento');
  }

  /// Volta para tela anterior
  void voltar() {
    Get.back();
  }
}
