import 'package:get/get.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/pages/pacientes/pacientes_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => PacientesController());
  }
}
