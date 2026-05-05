import 'package:get/get.dart';
import 'package:abely_mobile_gestao/app_routes.dart';

/// Gerencia o estado inicial e verificação de autenticação
class WrapperController extends GetxController {
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    verificarAutenticacao();
  }

  /// Verifica se usuário está autenticado e navega para tela apropriada
  Future<void> verificarAutenticacao() async {
    isLoading.value = true;

    // Aguarda 2 segundos para exibir splash
    await Future.delayed(const Duration(seconds: 2));

    // TODO: Implementar verificação de autenticação
    // Por enquanto, sempre navega para login
    navegarParaLogin();

    isLoading.value = false;
  }

  /// Navega para tela de login
  void navegarParaLogin() {
    Get.offNamed(AppRoutes.auth);
  }

  /// Navega para home (usuário autenticado)
  void navegarParaHome() {
    Get.offAllNamed(AppRoutes.home);
  }
}
