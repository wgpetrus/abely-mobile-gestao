import 'package:get/get.dart';
import 'package:abely_mobile_gestao/features/core_features/auth/signin/signin_view.dart';

/// Gerencia o estado e fluxo da tela Home
class HomeController extends GetxController {
  /// Realiza logout do usuário
  void fazerLogout() {
    // TODO: implementar lógica de logout
    // TODO: limpar dados de autenticação
    // Navegação temporária para testes de UI
    Get.offAll(() => const SignInView());
  }
}
