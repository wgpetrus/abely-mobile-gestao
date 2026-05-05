import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/otp/otp_view.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/passwordrecovery/passwordrecovery_view.dart';

/// Gerencia o estado e fluxo da tela de login
class SignInController extends GetxController {
  final email_controller = TextEditingController();
  final senha_controller = TextEditingController();

  @override
  void onClose() {
    email_controller.dispose();
    senha_controller.dispose();
    super.onClose();
  }

  /// Navega para tela de recuperação de senha
  void esqueceuSenha() {
    Get.to(() => const PasswordRecoveryView());
  }

  /// Navega para contato com especialista
  void falarComEspecialista() {
    // TODO: implementar navegação para contato
  }

  /// Realiza login com e-mail e senha
  void fazerLogin() {
    // TODO: implementar lógica de login
    // Navegação temporária para testes de UI
    Get.to(() => const OtpView());
  }

  /// Realiza login com Google
  void loginGoogle() {
    // TODO: implementar login com Google
    // TODO: após login bem-sucedido, navegar para tela de 2FA (OTP)
    // Get.to(() => const OtpView());
  }

  /// Realiza login com Microsoft
  void loginMicrosoft() {
    // TODO: implementar login com Microsoft
    // TODO: após login bem-sucedido, navegar para tela de 2FA (OTP)
    // Get.to(() => const OtpView());
  }
}
