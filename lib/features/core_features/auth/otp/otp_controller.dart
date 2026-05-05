import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de OTP (2FA)
class OtpController extends GetxController {
  final otp_controller = TextEditingController();
  
  final is_loading = false.obs;
  final can_resend = true.obs;

  @override
  void onClose() {
    otp_controller.dispose();
    super.onClose();
  }

  /// Verifica o código OTP
  void verificarCodigo() {
    // TODO: implementar validação do código OTP
    // Navegação temporária para testes de UI
    Get.offAll(() => const HomeView());
  }

  /// Reenvia o código OTP para o e-mail
  void reenviarCodigo() {
    // TODO: implementar reenvio de código OTP
    // TODO: desabilitar botão por 60 segundos após reenvio
    // TODO: mostrar snackbar de sucesso
  }

  /// Volta para tela de login
  void voltarParaLogin() {
    Get.back();
  }
}
