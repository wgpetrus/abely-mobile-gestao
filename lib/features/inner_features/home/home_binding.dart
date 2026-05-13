import 'package:get/get.dart';
import 'package:abely_mobile_gestao/features/inner_features/home/home_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/dashboard/dashboard_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/agenda/agenda_controller.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/pacientes_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => AgendaController());
    Get.lazyPut(() => PacientesController());
  }
}
