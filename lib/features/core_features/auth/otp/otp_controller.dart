import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_view.dart';

/// Gerencia o estado e fluxo da tela de OTP (2FA)
class OtpController extends GetxController {
  final otp_controller = TextEditingController();
  
  final is_loading = false.obs;
  final can_resend = true.obs;
  final pode_verificar = false.obs;
  final email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: receber email como parâmetro da navegação
    email.value = 'usuario@exemplo.com';
  }

  @override
  void onClose() {
    otp_controller.dispose();
    super.onClose();
  }

  /// Atualiza o estado do botão baseado no código digitado
  void atualizarEstadoBotao(String value) {
    pode_verificar.value = value.length == 6;
  }

  /// Verifica o código OTP
  void verificarCodigo() {
    if (otp_controller.text.length != 6) return;
    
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
