import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Gerencia o estado e fluxo da tela de recuperação de senha
class PasswordRecoveryController extends GetxController {
  final email_controller = TextEditingController();
  
  final is_loading = false.obs;

  @override
  void onClose() {
    email_controller.dispose();
    super.onClose();
  }

  /// Envia e-mail de recuperação de senha
  void enviarEmail() {
    // TODO: implementar validação do e-mail
    // TODO: implementar envio de e-mail de recuperação
    // TODO: mostrar snackbar de sucesso
    // TODO: navegar de volta para login após sucesso
    // Get.back();
  }

  /// Volta para tela de login
  void voltarParaLogin() {
    Get.back();
  }
}
