import 'package:carbon_icons/carbon_icons.dart';
import 'package:get/get.dart';
import 'package:abely_mobile_gestao/core/widgets/buttons/abely_fabmenu.dart';
import 'package:abely_mobile_gestao/features/inner_features/pacientes/pacientes_controller.dart';

/// Opções do menu FAB da tela de Pacientes.
List<AbelyFabMenuItem> construirPacientesFabOpcoes() {
  final controller = Get.find<PacientesController>();

  return [
    AbelyFabMenuItem(
      rotulo: 'Adicionar paciente',
      icone: CarbonIcons.user_follow,
      ao_pressionar: controller.adicionarPaciente,
    ),
  ];
}
